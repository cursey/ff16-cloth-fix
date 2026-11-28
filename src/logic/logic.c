/*
 * ff16fix_logic.dll: hot-reloadable cloth fix logic.
 *
 * Bonamik's timestep estimator (0x1408b6674) smooths the frame time, snaps the
 * frame rate to the nearest of {20, 30, 40, 50, 60} fps and slowly ramps the
 * solver's reference timestep (solver+0x2afc) toward 1/bucket. The integrator
 * then steps by (authoredFps/baseFps) * referenceDt per frame, regardless of
 * how much real time passed. Above 60 fps (and between buckets) cloth runs at
 * the wrong speed: at 120 fps every frame advances 1/60 s of cloth time.
 *
 * Fix: before the original runs, set the reference timestep to the smoothed
 * real frame time (with a much lower floor than the game's 1/120) and reset
 * the bucket stability counter so the original's ramp never overrides it.
 *
 * ff16fix.ini (next to the DLLs; edits trigger a reload):
 *   [cloth]
 *   enabled=1        ; 0 = observe only
 *   min_dt=0.002     ; smallest frame time used (500 fps)
 *   max_dt=0.05      ; largest frame time used (20 fps), the game's largest bucket
 *   time_scale=1     ; debug: scales the cloth timestep (0.25 = slow motion)
 *   param_fps=0      ; 0 = game blends its per-fps parameter sets; N = force the N fps blend
 *   fixed_hz=30      ; 0 = simulate every frame; N = simulate in fixed 1/N steps (30 = authored rate)
 *   max_steps=4      ; most fixed steps per frame
 *   interpolate=1    ; with fixed_hz: blend the output pose between the last two steps
 *   log_interval=5   ; seconds between stats lines, 0 = off
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>

#include "../ff16fix.h"

/* Bonamik solver field offsets (solver = sim + 0x7a0). */
#define BNM_OFS_BUCKET_FRAMES 0x2af4 /* uint32: frames the fps bucket has been stable */
#define BNM_OFS_SMOOTHED_DT 0x2af8   /* float: smoothed frame time */
#define BNM_OFS_REFERENCE_DT 0x2afc  /* float: reference timestep fed to the integrator */
#define BNM_OFS_BUCKET_TARGET_DT 0x2b08 /* float: 1 / bucket fps the game ramps toward */
#define BNM_OFS_SMOOTH_ALPHA 0x8fc   /* float: smoothing factor (clamped to [0.1, 1]) */
#define BNM_OFS_PARAM_DT 0x3400      /* float: 1 / fps used to blend the per-fps parameter sets */
#define BNM_OFS_PARAM_RATE 0x3404    /* uint32: measured fps, rounded up to 5, min 10 */
#define BNM_OFS_PARAM_FRAMES 0x3408  /* uint32: calls the measured fps has been stable */
#define BNM_OFS_PARAMS 0x17e4        /* float[29]: live per-fps multipliers (blend of the authored sets) */
#define BNM_OFS_PARAM_SETS 0x33b8    /* {uint32 fps; float *params}[count], authored per character */
#define BNM_OFS_PARAM_SET_COUNT 0x33c0

/* 0x1408b7b90: re-blends +0x17e4 from the authored sets using fps = 1 / +0x3400 */
#define BNM_VA_APPLY_PARAM_RATE 0x1408b7b90ull
typedef void (*BNM_ApplyParamRateFunc)(uint8_t *solver);

typedef struct FIX_ClothConfig
{
    bool enabled;
    float min_dt;
    float max_dt;
    float time_scale; /* debug: multiplies the cloth timestep (0.25 = obvious slow motion) */
    float param_fps;  /* 0 = game picks the per-fps parameter blend; else force this fps */
    float fixed_hz;   /* 0 = simulate every frame; else simulate at this fixed rate */
    int max_steps;    /* cap on fixed steps per frame (spiral-of-death guard) */
    bool interpolate; /* blend the output pose between the last two fixed steps */
    int log_interval;
} FIX_ClothConfig;

typedef struct FIX_ClothStats
{
    volatile LONG calls;
    float last_dt;
    float last_game_ref;
    float last_fixed_ref;
    float last_step;
    float last_norm;
    float last_game_smoothed;
} FIX_ClothStats;

static const FIX_HostAPI *fix_host;
static FIX_BnmUpdateTimestepFunc fix_original;
static BNM_ApplyParamRateFunc fix_apply_param_rate;
static FIX_BnmSolveFunc fix_original_solve;

/* Per-solver time accumulator for fixed-rate stepping. Open addressing keyed by
   solver pointer; each solver is only ever updated by one thread at a time. */
#define FIX_ACCUM_SLOTS 4096

/* Output pose of one particle, as read by the bone writer 0x1408c9780. */
typedef struct FIX_ParticlePose
{
    float rot[4]; /* +0x200 quaternion */
    float pos[4]; /* +0x210 model-space position */
} FIX_ParticlePose;

typedef struct FIX_Accum
{
    uint8_t *volatile solver;
    float time;
    uint32_t pose_count;    /* particles captured; 0 = no snapshot yet */
    uint32_t pose_captures; /* 1 = only cur valid, 2 = prev and cur valid */
    FIX_ParticlePose *buffer;
    FIX_ParticlePose *prev;
    FIX_ParticlePose *cur;
    uint8_t *moving; /* per particle: output changed between steps, i.e. animation-driven */
} FIX_Accum;

static FIX_Accum fix_accum[FIX_ACCUM_SLOTS];

/* Interpolation coverage, for the tracked solver only */
static volatile LONG fix_interp_total, fix_interp_applied, fix_interp_no_output, fix_interp_kinematic,
    fix_interp_not_ready;
/* On frames between steps: did the game's fresh output match the last step's snapshot? [k382 != 0][changed] */
static volatile LONG fix_between[2][2];

static FIX_Accum *FIX_GetAccum(uint8_t *solver)
{
    uintptr_t h = ((uintptr_t)solver >> 4) * 0x9E3779B97F4A7C15ull;
    unsigned i, n;
    for (n = 0, i = (unsigned)(h >> 52) & (FIX_ACCUM_SLOTS - 1); n < FIX_ACCUM_SLOTS;
         ++n, i = (i + 1) & (FIX_ACCUM_SLOTS - 1)) {
        uint8_t *cur = fix_accum[i].solver;
        if (cur == solver) {
            return &fix_accum[i];
        }
        if (cur == NULL) {
            if (InterlockedCompareExchangePointer((PVOID volatile *)&fix_accum[i].solver, solver, NULL) == NULL) {
                fix_accum[i].time = 0.0f;
                fix_accum[i].pose_count = 0;
                fix_accum[i].pose_captures = 0;
                return &fix_accum[i];
            }
            if (fix_accum[i].solver == solver) {
                return &fix_accum[i];
            }
        }
    }
    return NULL; /* table full: fall back to per-frame stepping */
}
static FIX_ClothConfig fix_config;
static FIX_ClothStats fix_stats;
static volatile LONG64 fix_next_log_ms;

/* Wall-clock check on one solver: over each real second, how many calls, how
   much input dt and how much cloth step time accumulate. Unfixed at 240 fps the
   step sum is ~4x the dt sum times 1.5; fixed it should be ~1.5x. */
typedef struct FIX_TrackWindow
{
    uint8_t *volatile solver;
    volatile LONG64 last_seen_ms;
    LONG64 window_start_ms;
    long calls;
    double sum_dt;
    double sum_step;
    long entry_calls;     /* solver-entry calls (frames) for the tracked solver */
    double entry_sum_dt;  /* frame dt the game passed to the solver entry */
} FIX_TrackWindow;

static FIX_TrackWindow fix_track;

static void FIX_Track(uint8_t *solver, float dt, float step)
{
    LONG64 now = (LONG64)GetTickCount64();
    uint8_t *cur = fix_track.solver;

    if (cur != solver) {
        /* adopt this solver if none is tracked, or the tracked one went quiet (destroyed/culled) */
        if ((cur == NULL || now - fix_track.last_seen_ms > 2000) &&
            InterlockedCompareExchangePointer((PVOID volatile *)&fix_track.solver, solver, cur) == cur) {
            fix_track.window_start_ms = now;
            fix_track.calls = 0;
            fix_track.sum_dt = 0.0;
            fix_track.sum_step = 0.0;
            fix_track.last_seen_ms = now;
        }
        return;
    }
    fix_track.last_seen_ms = now;
    fix_track.calls++;
    fix_track.sum_dt += dt;
    fix_track.sum_step += step;
    if (now - fix_track.window_start_ms >= 1000) {
        double secs = (now - fix_track.window_start_ms) / 1000.0;
        if (fix_config.log_interval > 0) {
            const float *prm = (const float *)(solver + BNM_OFS_PARAMS);
            fix_host->Log("cloth: track %p %s wall=%.3fs calls/s=%.1f sum(dt)/s=%.3f sum(step)/s=%.3f step/dt=%.3f "
                          "paramFps=%.1f rate=%u stable=%u p0=%.3f p2=%.3f p12=%.3f p17=%.3f p20=%.3f frames/s=%.1f frameDt/s=%.3f "
                          "interp total=%ld applied=%ld noOutput=%ld animDriven=%ld notReady=%ld "
                          "between k0 same/changed=%ld/%ld k1 same/changed=%ld/%ld",
                          (void *)solver, fix_config.enabled ? "fix" : "observe", secs, fix_track.calls / secs,
                          fix_track.sum_dt / secs, fix_track.sum_step / secs,
                          fix_track.sum_dt > 0 ? fix_track.sum_step / fix_track.sum_dt : 0.0,
                          1.0f / *(float *)(solver + BNM_OFS_PARAM_DT), *(uint32_t *)(solver + BNM_OFS_PARAM_RATE),
                          *(uint32_t *)(solver + BNM_OFS_PARAM_FRAMES), prm[0], prm[2], prm[12], prm[17], prm[20],
                          fix_track.entry_calls / secs, fix_track.entry_sum_dt / secs,
                          InterlockedExchange(&fix_interp_total, 0), InterlockedExchange(&fix_interp_applied, 0),
                          InterlockedExchange(&fix_interp_no_output, 0), InterlockedExchange(&fix_interp_kinematic, 0),
                          InterlockedExchange(&fix_interp_not_ready, 0), InterlockedExchange(&fix_between[0][0], 0),
                          InterlockedExchange(&fix_between[0][1], 0), InterlockedExchange(&fix_between[1][0], 0),
                          InterlockedExchange(&fix_between[1][1], 0));
        }
        fix_track.window_start_ms = now;
        fix_track.calls = 0;
        fix_track.sum_dt = 0.0;
        fix_track.sum_step = 0.0;
        fix_track.entry_calls = 0;
        fix_track.entry_sum_dt = 0.0;
    }
}

static float FIX_ReadIniFloat(const char *key, float def)
{
    char buf[64];
    char defbuf[64];
    snprintf(defbuf, sizeof(defbuf), "%g", def);
    GetPrivateProfileStringA("cloth", key, defbuf, buf, sizeof(buf), fix_host->ini_path);
    return (float)atof(buf);
}

static void FIX_LoadConfig(void)
{
    fix_config.enabled = GetPrivateProfileIntA("cloth", "enabled", 1, fix_host->ini_path) != 0;
    fix_config.min_dt = FIX_ReadIniFloat("min_dt", 0.002f);
    fix_config.max_dt = FIX_ReadIniFloat("max_dt", 0.05f);
    fix_config.time_scale = FIX_ReadIniFloat("time_scale", 1.0f);
    fix_config.param_fps = FIX_ReadIniFloat("param_fps", 0.0f);
    fix_config.fixed_hz = FIX_ReadIniFloat("fixed_hz", 30.0f);
    fix_config.max_steps = GetPrivateProfileIntA("cloth", "max_steps", 4, fix_host->ini_path);
    fix_config.interpolate = GetPrivateProfileIntA("cloth", "interpolate", 1, fix_host->ini_path) != 0;
    if (fix_config.max_steps < 1) {
        fix_config.max_steps = 1;
    }
    fix_config.log_interval = GetPrivateProfileIntA("cloth", "log_interval", 5, fix_host->ini_path);
    if (fix_config.time_scale <= 0.0f) {
        fix_config.time_scale = 1.0f;
    }
    if (fix_config.min_dt <= 0.0f) {
        fix_config.min_dt = 0.002f;
    }
    if (fix_config.max_dt < fix_config.min_dt) {
        fix_config.max_dt = fix_config.min_dt;
    }
}

static float FIX_Clamp(float v, float lo, float hi)
{
    return v < lo ? lo : (v > hi ? hi : v);
}

static void FIX_MaybeLog(void)
{
    LONG64 now, due;
    if (fix_config.log_interval <= 0) {
        return;
    }
    now = (LONG64)GetTickCount64();
    due = fix_next_log_ms;
    if (now < due || InterlockedCompareExchange64(&fix_next_log_ms, now + fix_config.log_interval * 1000, due) != due) {
        return;
    }
    fix_host->Log("cloth: %s calls=%ld dt=%.5f (%.1f fps) gameRef=%.5f (%.1f fps) fixedRef=%.5f step=%.5f norm=%.4f",
                  fix_config.enabled ? "fix" : "observe", InterlockedExchange(&fix_stats.calls, 0),
                  fix_stats.last_dt, fix_stats.last_dt > 0 ? 1.0f / fix_stats.last_dt : 0.0f,
                  fix_stats.last_game_ref, fix_stats.last_game_ref > 0 ? 1.0f / fix_stats.last_game_ref : 0.0f,
                  fix_stats.last_fixed_ref, fix_stats.last_step, fix_stats.last_norm);
}

static void FIX_BnmUpdateTimestep(uint8_t *solver, float *dt, float *step_out, float *frame_norm_out,
                                  float *scaled_dt_out)
{
    float *smoothed = (float *)(solver + BNM_OFS_SMOOTHED_DT);
    float *reference = (float *)(solver + BNM_OFS_REFERENCE_DT);
    uint32_t *bucket_frames = (uint32_t *)(solver + BNM_OFS_BUCKET_FRAMES);
    float raw = *dt;
    float fixed_ref = 0.0f;

    if (fix_config.enabled) {
        /* Same exponential smoothing as the game, minus the 1/120 floor and fps buckets. */
        float alpha = FIX_Clamp(*(float *)(solver + BNM_OFS_SMOOTH_ALPHA), 0.0f, 1.0f);
        float prev = *smoothed;
        if (alpha < 0.1f) {
            alpha = 0.1f;
        }
        if (!(prev > 0.0f) || prev > 1.0f) {
            prev = raw;
        }
        fixed_ref = prev + alpha * (FIX_Clamp(raw, fix_config.min_dt, fix_config.max_dt) - prev);
        *reference = fixed_ref * fix_config.time_scale;
        *bucket_frames = 0; /* keeps the original from ramping the reference toward its bucket */
    }
    if (fix_config.param_fps > 0.0f) {
        /* Stop the game's own per-fps parameter update (same trick as the bucket counter) */
        *(uint32_t *)(solver + BNM_OFS_PARAM_FRAMES) = 0;
    }

    fix_original(solver, dt, step_out, frame_norm_out, scaled_dt_out);

    if (fix_config.param_fps > 0.0f) {
        float want = 1.0f / fix_config.param_fps;
        float *param_dt = (float *)(solver + BNM_OFS_PARAM_DT);
        if (*param_dt != want && *(uint32_t *)(solver + BNM_OFS_PARAM_SET_COUNT) != 0) {
            *param_dt = want;
            fix_apply_param_rate(solver);
        }
    }

    fix_stats.last_game_smoothed = *smoothed;
    if (fix_config.enabled) {
        *smoothed = fixed_ref; /* carry our unclamped smoothing into the next frame */
    }
    fix_stats.last_dt = raw;
    /* With the fix on, the game's own choice is its bucket target; otherwise the live reference. */
    fix_stats.last_game_ref = fix_config.enabled ? *(float *)(solver + BNM_OFS_BUCKET_TARGET_DT) : *reference;
    fix_stats.last_fixed_ref = fixed_ref;
    fix_stats.last_step = *step_out;
    fix_stats.last_norm = *frame_norm_out;
    InterlockedIncrement(&fix_stats.calls);
    FIX_Track(solver, raw, *step_out);
    FIX_MaybeLog();
}

/* Particle records (stride 0x3a0) at [solver+0x2b38], count [solver+0x2b40]. */
#define BNM_OFS_PARTICLES 0x2b38
#define BNM_OFS_PARTICLE_COUNT 0x2b40
#define BNM_PARTICLE_STRIDE 0x3a0
#define BNM_PART_OUT_ROT 0x200
#define BNM_PART_OUT_POS 0x210
#define BNM_PART_KINEMATIC 0x382 /* 0 = driven by animation (pre-step 0x1408c93f8 writes its pose) */
#define BNM_PART_OUTPUT 0x386    /* 1 = solver wrote a simulated pose for the bone writer this call */

static bool FIX_EnsurePoseBuffers(FIX_Accum *acc, uint32_t count)
{
    if (acc->pose_count == count && acc->buffer) {
        return true;
    }
    if (acc->buffer) {
        HeapFree(GetProcessHeap(), 0, acc->buffer);
    }
    acc->buffer = (FIX_ParticlePose *)HeapAlloc(GetProcessHeap(), HEAP_ZERO_MEMORY,
                                                 (sizeof(FIX_ParticlePose) * 2 + 1) * count);
    acc->prev = acc->buffer;
    acc->cur = acc->buffer ? acc->buffer + count : NULL;
    acc->moving = acc->buffer ? (uint8_t *)(acc->buffer + 2 * count) : NULL;
    acc->pose_count = acc->buffer ? count : 0;
    acc->pose_captures = 0;
    return acc->buffer != NULL;
}

static void FIX_CapturePose(FIX_Accum *acc, uint8_t *solver)
{
    uint8_t *parts = *(uint8_t **)(solver + BNM_OFS_PARTICLES);
    uint32_t count = *(uint32_t *)(solver + BNM_OFS_PARTICLE_COUNT);
    FIX_ParticlePose *swap;
    uint32_t i;

    if (!parts || count == 0 || count > 65536 || !FIX_EnsurePoseBuffers(acc, count)) {
        return;
    }
    swap = acc->prev;
    acc->prev = acc->cur;
    acc->cur = swap;
    for (i = 0; i < count; ++i) {
        const uint8_t *p = parts + (size_t)i * BNM_PARTICLE_STRIDE;
        memcpy(acc->cur[i].rot, p + BNM_PART_OUT_ROT, sizeof(float) * 4);
        memcpy(acc->cur[i].pos, p + BNM_PART_OUT_POS, sizeof(float) * 4);
    }
    if (acc->pose_captures < 2) {
        acc->pose_captures++;
    }
}

/* Overwrite the simulated particles' output with prev..cur blended by alpha.
   A particle counts as simulated when its output stays frozen between steps;
   animation-driven particles change every frame and are left alone. */
static void FIX_ApplyInterpolatedPose(FIX_Accum *acc, uint8_t *solver, float alpha, bool stepped)
{
    uint8_t *parts = *(uint8_t **)(solver + BNM_OFS_PARTICLES);
    uint32_t count = *(uint32_t *)(solver + BNM_OFS_PARTICLE_COUNT);
    uint32_t i;

    bool tracked = solver == fix_track.solver;

    if (!parts || acc->pose_captures < 2 || count != acc->pose_count) {
        if (tracked) {
            fix_interp_not_ready++;
        }
        return;
    }
    for (i = 0; i < count; ++i) {
        uint8_t *p = parts + (size_t)i * BNM_PARTICLE_STRIDE;
        const FIX_ParticlePose *a = &acc->prev[i];
        const FIX_ParticlePose *b = &acc->cur[i];
        float *rot = (float *)(p + BNM_PART_OUT_ROT);
        float *pos = (float *)(p + BNM_PART_OUT_POS);
        float sign, len, q[4];
        int k;

        if (!p[BNM_PART_OUTPUT]) {
            continue;
        }
        if (!stepped) {
            /* between steps the game re-outputs the last solved pose; anything else is animation */
            bool changed = memcmp(pos, b->pos, 12) != 0 || memcmp(rot, b->rot, 16) != 0;
            acc->moving[i] = changed;
            if (tracked) {
                fix_between[p[BNM_PART_KINEMATIC] ? 1 : 0][changed ? 1 : 0]++;
            }
        }
        if (tracked) {
            fix_interp_total++;
            if (!p[BNM_PART_OUTPUT]) {
                fix_interp_no_output++;
            } else if (acc->moving[i]) {
                fix_interp_kinematic++;
            } else {
                fix_interp_applied++;
            }
        }
        if (acc->moving[i]) {
            continue; /* animation-driven */
        }
        for (k = 0; k < 3; ++k) {
            pos[k] = a->pos[k] + (b->pos[k] - a->pos[k]) * alpha;
        }
        /* nlerp along the short arc */
        sign = (a->rot[0] * b->rot[0] + a->rot[1] * b->rot[1] + a->rot[2] * b->rot[2] + a->rot[3] * b->rot[3]) < 0.0f
                   ? -1.0f
                   : 1.0f;
        for (k = 0; k < 4; ++k) {
            q[k] = a->rot[k] + (sign * b->rot[k] - a->rot[k]) * alpha;
        }
        len = sqrtf(q[0] * q[0] + q[1] * q[1] + q[2] * q[2] + q[3] * q[3]);
        if (len > 1e-6f) {
            for (k = 0; k < 4; ++k) {
                rot[k] = q[k] / len;
            }
        }
    }
}

/* Solver entry: with fixed_hz set, simulate in whole fixed steps and pass dt = 0
   on frames between steps (the solver then only re-outputs its current pose).
   With interpolate on, the output pose is blended between the last two steps. */
static void FIX_BnmSolve(uint8_t *solver, float dt, uint8_t flag)
{
    FIX_Accum *acc;
    float step;
    int n, i;

    if (solver == fix_track.solver) {
        fix_track.entry_calls++;
        fix_track.entry_sum_dt += dt;
    }
    if (!fix_config.enabled || fix_config.fixed_hz <= 0.0f || !(dt > 1e-8f) ||
        (acc = FIX_GetAccum(solver)) == NULL) {
        fix_original_solve(solver, dt, flag);
        return;
    }
    step = 1.0f / fix_config.fixed_hz;
    acc->time += dt;
    n = (int)(acc->time / step);
    if (n > fix_config.max_steps) {
        n = fix_config.max_steps;
        acc->time = 0.0f; /* drop the backlog after a hitch */
    } else {
        acc->time -= n * step;
    }
    if (n == 0) {
        fix_original_solve(solver, 0.0f, flag);
    } else {
        for (i = 0; i < n; ++i) {
            fix_original_solve(solver, step, flag);
            if (fix_config.interpolate) {
                FIX_CapturePose(acc, solver);
            }
        }
    }
    if (fix_config.interpolate) {
        FIX_ApplyInterpolatedPose(acc, solver, FIX_Clamp(acc->time / step, 0.0f, 1.0f), n > 0);
    }
}

static void FIX_FreeAccum(void)
{
    int i;
    for (i = 0; i < FIX_ACCUM_SLOTS; ++i) {
        if (fix_accum[i].buffer) {
            HeapFree(GetProcessHeap(), 0, fix_accum[i].buffer);
        }
    }
    memset(fix_accum, 0, sizeof(fix_accum));
}

static bool FIX_Load(const FIX_HostAPI *host)
{
    fix_host = host;
    fix_original = (FIX_BnmUpdateTimestepFunc)host->GetOriginal(FIX_HOOK_BNM_UPDATE_TIMESTEP);
    if (!fix_original) {
        return false;
    }
    fix_original_solve = (FIX_BnmSolveFunc)host->GetOriginal(FIX_HOOK_BNM_SOLVE);
    if (!fix_original_solve) {
        return false;
    }
    FIX_FreeAccum();
    fix_apply_param_rate = (BNM_ApplyParamRateFunc)(host->image_base + (BNM_VA_APPLY_PARAM_RATE - 0x140000000ull));
    FIX_LoadConfig();
    memset(&fix_stats, 0, sizeof(fix_stats));
    memset(&fix_track, 0, sizeof(fix_track));
    fix_next_log_ms = 0;
    host->Log("cloth: logic loaded, enabled=%d min_dt=%g max_dt=%g time_scale=%g param_fps=%g fixed_hz=%g "
              "max_steps=%d log_interval=%d",
              fix_config.enabled, fix_config.min_dt, fix_config.max_dt, fix_config.time_scale, fix_config.param_fps,
              fix_config.fixed_hz, fix_config.max_steps, fix_config.log_interval);
    return true;
}

static void FIX_Unload(void)
{
    if (fix_host) {
        fix_host->Log("cloth: logic unloaded");
    }
    FIX_FreeAccum();
    fix_host = NULL;
    fix_original = NULL;
}

static const FIX_Module fix_module = {
    FIX_API_VERSION,
    FIX_Load,
    FIX_Unload,
    FIX_BnmUpdateTimestep,
    FIX_BnmSolve,
};

__declspec(dllexport) const FIX_Module *FIX_GetModule(void)
{
    return &fix_module;
}
