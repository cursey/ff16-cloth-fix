/*
 * ff16fix.h: interface between the stable host DLL (ff16fix_host.dll) and the
 * hot-reloadable logic DLL (ff16fix_logic.dll).
 *
 * The host owns the code patches in ffxvi.exe and never unloads while the game
 * runs. Each patched game function jumps into a host detour, which forwards to
 * the logic module under a shared lock, or calls the original if no module is
 * loaded. When the logic DLL (or the ini) changes on disk, the host takes the
 * lock exclusively, unloads the old copy and loads a fresh copy.
 */
#ifndef FF16FIX_H
#define FF16FIX_H

#include <stdbool.h>
#include <stdint.h>

#define FIX_API_VERSION 2

/* Hooked game functions. Static addresses are for ffxvi.exe 1.03 (PE time 2025-02-14). */
typedef enum FIX_HookID
{
    /* Bonamik solver: per-substep frame-rate estimator, static VA 0x1408b6674.
       void (solver *s, float *dt, float *stepOut, float *frameNormOut, float *scaledDtOut) */
    FIX_HOOK_BNM_UPDATE_TIMESTEP = 0,
    /* Bonamik solver entry, static VA 0x1408b6e24, called once per sim update from 0x1408c358b.
       void (solver *s, float dt, uint8_t flag); dt < 1e-8 skips simulation but still outputs the pose. */
    FIX_HOOK_BNM_SOLVE,
    FIX_HOOK_COUNT
} FIX_HookID;

typedef void (*FIX_BnmUpdateTimestepFunc)(uint8_t *solver, float *dt, float *step_out,
                                          float *frame_norm_out, float *scaled_dt_out);

typedef void (*FIX_BnmSolveFunc)(uint8_t *solver, float dt, uint8_t flag);

typedef struct FIX_HostAPI
{
    int version;
    uintptr_t image_base;           /* runtime base of ffxvi.exe */
    const char *ini_path;           /* full path of ff16fix.ini (may not exist) */
    void (*Log)(const char *fmt, ...);
    void *(*GetOriginal)(FIX_HookID id); /* trampoline that runs the unpatched function */
} FIX_HostAPI;

typedef struct FIX_Module
{
    int version;
    bool (*Load)(const FIX_HostAPI *host);
    void (*Unload)(void);
    /* One entry per FIX_HookID; NULL means "call the original". */
    FIX_BnmUpdateTimestepFunc BnmUpdateTimestep;
    FIX_BnmSolveFunc BnmSolve;
} FIX_Module;

/* Exported by the logic DLL. */
typedef const FIX_Module *(*FIX_GetModuleFunc)(void);
#define FIX_GET_MODULE_NAME "FIX_GetModule"

#endif /* FF16FIX_H */
