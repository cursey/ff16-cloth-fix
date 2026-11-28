/*
 * ff16fix_host.dll: injected into ffxvi.exe. Installs the code patches, then
 * watches ff16fix_logic.dll and ff16fix.ini (next to this DLL) and hot-reloads
 * the logic module whenever either changes.
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <tlhelp32.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>

#include "../ff16fix.h"

#define HOST_IMAGE_BASE_STATIC 0x140000000ull
#define HOST_MAX_STOLEN 32
#define HOST_POLL_MS 250

typedef struct HOST_Hook
{
    const char *name;
    uint64_t static_va;
    uint8_t expected[HOST_MAX_STOLEN]; /* prologue bytes we overwrite; must be position independent */
    size_t stolen;
    void *detour;

    uint8_t *target;
    uint8_t *trampoline;
    uint8_t saved[HOST_MAX_STOLEN];
    bool installed;
} HOST_Hook;

static void Host_BnmUpdateTimestepDetour(uint8_t *solver, float *dt, float *step_out,
                                         float *frame_norm_out, float *scaled_dt_out);
static void Host_BnmSolveDetour(uint8_t *solver, float dt, uint8_t flag);

static HOST_Hook host_hooks[FIX_HOOK_COUNT] = {
    { "Bnm::UpdateTimestep", 0x1408b6674ull,
      /* mov rax,rsp; mov [rax+8],rbx; mov [rax+10h],rbp; mov [rax+18h],rsi */
      { 0x48, 0x8b, 0xc4, 0x48, 0x89, 0x58, 0x08, 0x48, 0x89, 0x68, 0x10, 0x48, 0x89, 0x70, 0x18 }, 15,
      (void *)Host_BnmUpdateTimestepDetour, NULL, NULL, { 0 }, false },
    { "Bnm::Solve", 0x1408b6e24ull,
      /* mov rax,rsp; mov [rax+8],rbx; mov [rax+10h],rsi; mov [rax+18h],r8b */
      { 0x48, 0x8b, 0xc4, 0x48, 0x89, 0x58, 0x08, 0x48, 0x89, 0x70, 0x10, 0x44, 0x88, 0x40, 0x18 }, 15,
      (void *)Host_BnmSolveDetour, NULL, NULL, { 0 }, false },
};

static HMODULE host_self;
static uintptr_t host_image_base;
static char host_dir[MAX_PATH];
static char host_logic_path[MAX_PATH];
static char host_ini_path[MAX_PATH];
static char host_log_path[MAX_PATH];

static CRITICAL_SECTION host_log_lock;
static FILE *host_log_file;

static SRWLOCK host_module_lock = SRWLOCK_INIT;
static HMODULE host_logic_dll;
static const FIX_Module *host_module;
static char host_loaded_copy[MAX_PATH];

static volatile LONG host_in_flight;
static volatile LONG host_quit;
static HANDLE host_thread;

/* ------------------------------------------------------------------------ */
/* Logging */

static void Host_Log(const char *fmt, ...)
{
    va_list ap;
    SYSTEMTIME t;
    EnterCriticalSection(&host_log_lock);
    if (!host_log_file) {
        host_log_file = fopen(host_log_path, "a");
    }
    if (host_log_file) {
        GetLocalTime(&t);
        fprintf(host_log_file, "[%02d:%02d:%02d.%03d] ", t.wHour, t.wMinute, t.wSecond, t.wMilliseconds);
        va_start(ap, fmt);
        vfprintf(host_log_file, fmt, ap);
        va_end(ap);
        fputc('\n', host_log_file);
        fflush(host_log_file);
    }
    LeaveCriticalSection(&host_log_lock);
}

/* ------------------------------------------------------------------------ */
/* Patching */

static void *Host_GetOriginal(FIX_HookID id)
{
    if ((unsigned)id >= FIX_HOOK_COUNT || !host_hooks[id].installed) {
        return NULL;
    }
    return host_hooks[id].trampoline;
}

static void Host_WriteAbsJump(uint8_t *at, const void *to)
{
    /* jmp qword ptr [rip+0]; dq to */
    at[0] = 0xff;
    at[1] = 0x25;
    at[2] = at[3] = at[4] = at[5] = 0;
    memcpy(at + 6, &to, sizeof(to));
}

/* Suspend every other thread in the process. Returns false (and resumes) if
   any thread's RIP is inside one of the ranges we are about to rewrite. */
static int Host_SuspendOthers(HANDLE *threads, int max_threads, bool *rip_conflict)
{
    DWORD self_pid = GetCurrentProcessId();
    DWORD self_tid = GetCurrentThreadId();
    HANDLE snap = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0);
    THREADENTRY32 te;
    int count = 0;
    int i;

    *rip_conflict = false;
    te.dwSize = sizeof(te);
    if (snap == INVALID_HANDLE_VALUE) {
        return 0;
    }
    if (Thread32First(snap, &te)) {
        do {
            HANDLE th;
            CONTEXT ctx;
            if (te.th32OwnerProcessID != self_pid || te.th32ThreadID == self_tid || count >= max_threads) {
                continue;
            }
            th = OpenThread(THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT, FALSE, te.th32ThreadID);
            if (!th) {
                continue;
            }
            if (SuspendThread(th) == (DWORD)-1) {
                CloseHandle(th);
                continue;
            }
            threads[count++] = th;
            ctx.ContextFlags = CONTEXT_CONTROL;
            if (GetThreadContext(th, &ctx)) {
                for (i = 0; i < FIX_HOOK_COUNT; ++i) {
                    uintptr_t lo = (uintptr_t)host_hooks[i].target;
                    if (ctx.Rip >= lo && ctx.Rip < lo + host_hooks[i].stolen) {
                        *rip_conflict = true;
                    }
                }
            }
        } while (Thread32Next(snap, &te));
    }
    CloseHandle(snap);
    return count;
}

static void Host_ResumeAll(HANDLE *threads, int count)
{
    int i;
    for (i = 0; i < count; ++i) {
        ResumeThread(threads[i]);
        CloseHandle(threads[i]);
    }
}

static bool Host_PatchAll(bool install)
{
    static HANDLE threads[4096];
    int attempt;

    for (attempt = 0; attempt < 50; ++attempt) {
        bool conflict;
        int count = Host_SuspendOthers(threads, (int)(sizeof(threads) / sizeof(threads[0])), &conflict);
        int i;
        if (conflict) {
            Host_ResumeAll(threads, count);
            Sleep(1);
            continue;
        }
        for (i = 0; i < FIX_HOOK_COUNT; ++i) {
            HOST_Hook *h = &host_hooks[i];
            DWORD old;
            if (!h->target || h->installed == install) {
                continue;
            }
            VirtualProtect(h->target, h->stolen, PAGE_EXECUTE_READWRITE, &old);
            if (install) {
                memset(h->target, 0xcc, h->stolen);
                Host_WriteAbsJump(h->target, h->detour);
            } else {
                memcpy(h->target, h->saved, h->stolen);
            }
            VirtualProtect(h->target, h->stolen, old, &old);
            FlushInstructionCache(GetCurrentProcess(), h->target, h->stolen);
            h->installed = install;
        }
        Host_ResumeAll(threads, count);
        /* Log only after resuming: a suspended thread may hold the CRT heap/file locks. */
        for (i = 0; i < FIX_HOOK_COUNT; ++i) {
            if (host_hooks[i].target) {
                Host_Log("%s %s at %p", install ? "patched" : "restored", host_hooks[i].name,
                         (void *)host_hooks[i].target);
            }
        }
        return true;
    }
    Host_Log("could not find a safe moment to %s patches", install ? "install" : "remove");
    return false;
}

static bool Host_PrepareHooks(void)
{
    int i;
    for (i = 0; i < FIX_HOOK_COUNT; ++i) {
        HOST_Hook *h = &host_hooks[i];
        h->target = (uint8_t *)(host_image_base + (h->static_va - HOST_IMAGE_BASE_STATIC));
        if (memcmp(h->target, h->expected, h->stolen) != 0) {
            Host_Log("%s: prologue at %p does not match; wrong game version? not patching", h->name,
                     (void *)h->target);
            h->target = NULL;
            return false;
        }
        memcpy(h->saved, h->target, h->stolen);
        h->trampoline = (uint8_t *)VirtualAlloc(NULL, 64, MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE);
        if (!h->trampoline) {
            h->target = NULL;
            return false;
        }
        memcpy(h->trampoline, h->saved, h->stolen);
        Host_WriteAbsJump(h->trampoline + h->stolen, h->target + h->stolen);
    }
    return true;
}

/* ------------------------------------------------------------------------ */
/* Detours: forward into the logic module under a shared lock */

static void Host_BnmUpdateTimestepDetour(uint8_t *solver, float *dt, float *step_out, float *frame_norm_out,
                                         float *scaled_dt_out)
{
    FIX_BnmUpdateTimestepFunc fn;
    InterlockedIncrement(&host_in_flight);
    AcquireSRWLockShared(&host_module_lock);
    fn = host_module ? host_module->BnmUpdateTimestep : NULL;
    if (!fn) {
        fn = (FIX_BnmUpdateTimestepFunc)host_hooks[FIX_HOOK_BNM_UPDATE_TIMESTEP].trampoline;
    }
    fn(solver, dt, step_out, frame_norm_out, scaled_dt_out);
    ReleaseSRWLockShared(&host_module_lock);
    InterlockedDecrement(&host_in_flight);
}

static void Host_BnmSolveDetour(uint8_t *solver, float dt, uint8_t flag)
{
    FIX_BnmSolveFunc fn;
    InterlockedIncrement(&host_in_flight);
    AcquireSRWLockShared(&host_module_lock);
    fn = host_module ? host_module->BnmSolve : NULL;
    if (!fn) {
        fn = (FIX_BnmSolveFunc)host_hooks[FIX_HOOK_BNM_SOLVE].trampoline;
    }
    fn(solver, dt, flag);
    ReleaseSRWLockShared(&host_module_lock);
    InterlockedDecrement(&host_in_flight);
}

/* ------------------------------------------------------------------------ */
/* Hot reload */

static const FIX_HostAPI host_api = {
    FIX_API_VERSION, 0, host_ini_path, Host_Log, Host_GetOriginal,
};
static FIX_HostAPI host_api_live;

static void Host_UnloadLogic(void)
{
    if (host_module && host_module->Unload) {
        host_module->Unload();
    }
    host_module = NULL;
    if (host_logic_dll) {
        FreeLibrary(host_logic_dll);
        host_logic_dll = NULL;
        DeleteFileA(host_loaded_copy);
    }
}

static void Host_ReloadLogic(void)
{
    static unsigned generation;
    FIX_GetModuleFunc get_module;
    const FIX_Module *mod;
    HMODULE dll;

    AcquireSRWLockExclusive(&host_module_lock);
    Host_UnloadLogic();

    /* Load a copy so the build can overwrite the original while we run. */
    snprintf(host_loaded_copy, sizeof(host_loaded_copy), "%s\\ff16fix_logic.loaded.%u.%lu.dll", host_dir,
             ++generation, GetCurrentProcessId());
    {
        int tries;
        BOOL copied = FALSE;
        for (tries = 0; tries < 20 && !copied; ++tries) { /* the linker may still hold the file */
            copied = CopyFileA(host_logic_path, host_loaded_copy, FALSE);
            if (!copied) {
                Sleep(100);
            }
        }
    }
    if (GetFileAttributesA(host_loaded_copy) == INVALID_FILE_ATTRIBUTES) {
        Host_Log("logic: cannot copy %s (%lu)", host_logic_path, GetLastError());
        ReleaseSRWLockExclusive(&host_module_lock);
        return;
    }
    dll = LoadLibraryA(host_loaded_copy);
    if (!dll) {
        Host_Log("logic: LoadLibrary failed (%lu)", GetLastError());
        DeleteFileA(host_loaded_copy);
        ReleaseSRWLockExclusive(&host_module_lock);
        return;
    }
    get_module = (FIX_GetModuleFunc)(void *)GetProcAddress(dll, FIX_GET_MODULE_NAME);
    mod = get_module ? get_module() : NULL;
    if (!mod || mod->version != FIX_API_VERSION) {
        Host_Log("logic: missing %s or API version mismatch", FIX_GET_MODULE_NAME);
        FreeLibrary(dll);
        DeleteFileA(host_loaded_copy);
        ReleaseSRWLockExclusive(&host_module_lock);
        return;
    }
    host_logic_dll = dll;
    if (mod->Load && !mod->Load(&host_api_live)) {
        Host_Log("logic: Load() returned false; running unpatched behaviour");
        Host_UnloadLogic();
    } else {
        host_module = mod;
        Host_Log("logic: loaded generation %u", generation);
    }
    ReleaseSRWLockExclusive(&host_module_lock);
}

static bool Host_GetWriteTime(const char *path, FILETIME *out)
{
    WIN32_FILE_ATTRIBUTE_DATA a;
    if (!GetFileAttributesExA(path, GetFileExInfoStandard, &a)) {
        memset(out, 0, sizeof(*out));
        return false;
    }
    *out = a.ftLastWriteTime;
    return true;
}

static DWORD WINAPI Host_Thread(LPVOID unused)
{
    FILETIME dll_time, ini_time, t;
    (void)unused;

    host_image_base = (uintptr_t)GetModuleHandleA(NULL);
    host_api_live = host_api;
    host_api_live.image_base = host_image_base;
    Host_Log("host: attached, ffxvi.exe base %p", (void *)host_image_base);

    if (!Host_PrepareHooks() || !Host_PatchAll(true)) {
        Host_Log("host: not active");
        return 0;
    }

    Host_GetWriteTime(host_logic_path, &dll_time);
    Host_GetWriteTime(host_ini_path, &ini_time);
    Host_ReloadLogic();

    while (!host_quit) {
        bool changed = false;
        Sleep(HOST_POLL_MS);
        if (Host_GetWriteTime(host_logic_path, &t) && CompareFileTime(&t, &dll_time) != 0) {
            dll_time = t;
            changed = true;
            Sleep(300); /* let the linker finish writing */
        }
        Host_GetWriteTime(host_ini_path, &t);
        if (CompareFileTime(&t, &ini_time) != 0) {
            ini_time = t;
            changed = true;
        }
        if (changed) {
            Host_Log("host: change detected, reloading logic");
            Host_ReloadLogic();
        }
    }

    /* Ejecting: restore game code, wait for detours to drain, then unload. */
    Host_PatchAll(false);
    while (host_in_flight) {
        Sleep(1);
    }
    Sleep(100);
    AcquireSRWLockExclusive(&host_module_lock);
    Host_UnloadLogic();
    ReleaseSRWLockExclusive(&host_module_lock);
    Host_Log("host: detached");
    return 0;
}

/* Called by the injector through CreateRemoteThread to eject cleanly. */
__declspec(dllexport) DWORD WINAPI FIX_HostShutdown(LPVOID unused)
{
    (void)unused;
    InterlockedExchange(&host_quit, 1);
    if (host_thread) {
        WaitForSingleObject(host_thread, INFINITE);
    }
    return 0;
}

BOOL WINAPI DllMain(HINSTANCE inst, DWORD reason, LPVOID reserved)
{
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH) {
        char *slash;
        host_self = inst;
        DisableThreadLibraryCalls(inst);
        InitializeCriticalSection(&host_log_lock);
        GetModuleFileNameA(inst, host_dir, sizeof(host_dir));
        slash = strrchr(host_dir, '\\');
        if (slash) {
            *slash = 0;
        }
        snprintf(host_logic_path, sizeof(host_logic_path), "%s\\ff16fix_logic.dll", host_dir);
        snprintf(host_ini_path, sizeof(host_ini_path), "%s\\ff16fix.ini", host_dir);
        snprintf(host_log_path, sizeof(host_log_path), "%s\\ff16fix.log", host_dir);
        host_thread = CreateThread(NULL, 0, Host_Thread, NULL, 0, NULL);
    }
    return TRUE;
}
