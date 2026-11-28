/*
 * ff16fix_inject.exe: load or eject ff16fix_host.dll in a running ffxvi.exe.
 *
 * usage: ff16fix_inject [--eject] [--pid N]
 * The host DLL is taken from the same directory as this executable.
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <tlhelp32.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define INJ_GAME_EXE L"ffxvi.exe"
#define INJ_HOST_DLL L"ff16fix_host.dll"

static DWORD INJ_FindGame(void)
{
    HANDLE snap = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    PROCESSENTRY32W pe;
    DWORD pid = 0;
    pe.dwSize = sizeof(pe);
    if (Process32FirstW(snap, &pe)) {
        do {
            if (_wcsicmp(pe.szExeFile, INJ_GAME_EXE) == 0) {
                pid = pe.th32ProcessID;
                break;
            }
        } while (Process32NextW(snap, &pe));
    }
    CloseHandle(snap);
    return pid;
}

static HMODULE INJ_FindRemoteModule(DWORD pid, const wchar_t *name, wchar_t *path_out, size_t path_len)
{
    HANDLE snap = CreateToolhelp32Snapshot(TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32, pid);
    MODULEENTRY32W me;
    HMODULE found = NULL;
    me.dwSize = sizeof(me);
    if (snap == INVALID_HANDLE_VALUE) {
        return NULL;
    }
    if (Module32FirstW(snap, &me)) {
        do {
            if (_wcsicmp(me.szModule, name) == 0) {
                found = me.hModule;
                if (path_out) {
                    wcsncpy(path_out, me.szExePath, path_len);
                }
                break;
            }
        } while (Module32NextW(snap, &me));
    }
    CloseHandle(snap);
    return found;
}

static DWORD INJ_RunRemote(HANDLE proc, LPTHREAD_START_ROUTINE fn, void *arg)
{
    DWORD code = (DWORD)-1;
    HANDLE th = CreateRemoteThread(proc, NULL, 0, fn, arg, 0, NULL);
    if (!th) {
        fprintf(stderr, "CreateRemoteThread failed: %lu\n", GetLastError());
        return code;
    }
    WaitForSingleObject(th, INFINITE);
    GetExitCodeThread(th, &code);
    CloseHandle(th);
    return code;
}

static int INJ_Inject(HANDLE proc, DWORD pid, const wchar_t *dll_path)
{
    SIZE_T bytes = (wcslen(dll_path) + 1) * sizeof(wchar_t);
    void *remote;
    LPTHREAD_START_ROUTINE load_library =
        (LPTHREAD_START_ROUTINE)(void *)GetProcAddress(GetModuleHandleW(L"kernel32.dll"), "LoadLibraryW");

    if (INJ_FindRemoteModule(pid, INJ_HOST_DLL, NULL, 0)) {
        printf("already injected; edit or rebuild ff16fix_logic.dll / ff16fix.ini to reload\n");
        return 0;
    }
    if (GetFileAttributesW(dll_path) == INVALID_FILE_ATTRIBUTES) {
        fwprintf(stderr, L"missing %ls\n", dll_path);
        return 1;
    }
    remote = VirtualAllocEx(proc, NULL, bytes, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE);
    if (!remote || !WriteProcessMemory(proc, remote, dll_path, bytes, NULL)) {
        fprintf(stderr, "failed to write DLL path: %lu\n", GetLastError());
        return 1;
    }
    INJ_RunRemote(proc, load_library, remote);
    VirtualFreeEx(proc, remote, 0, MEM_RELEASE);
    if (!INJ_FindRemoteModule(pid, INJ_HOST_DLL, NULL, 0)) {
        fprintf(stderr, "LoadLibrary in the game failed\n");
        return 1;
    }
    printf("injected %ls into pid %lu\n", dll_path, pid);
    return 0;
}

static int INJ_Eject(HANDLE proc, DWORD pid)
{
    wchar_t remote_path[MAX_PATH];
    HMODULE remote = INJ_FindRemoteModule(pid, INJ_HOST_DLL, remote_path, MAX_PATH);
    HMODULE local;
    FARPROC local_shutdown;
    LPTHREAD_START_ROUTINE remote_shutdown;
    LPTHREAD_START_ROUTINE free_library =
        (LPTHREAD_START_ROUTINE)(void *)GetProcAddress(GetModuleHandleW(L"kernel32.dll"), "FreeLibrary");

    if (!remote) {
        printf("not injected\n");
        return 0;
    }
    /* Find FIX_HostShutdown's offset by loading the same DLL here without running DllMain. */
    local = LoadLibraryExW(remote_path, NULL, DONT_RESOLVE_DLL_REFERENCES);
    local_shutdown = local ? GetProcAddress(local, "FIX_HostShutdown") : NULL;
    if (!local_shutdown) {
        fprintf(stderr, "cannot resolve FIX_HostShutdown\n");
        return 1;
    }
    remote_shutdown = (LPTHREAD_START_ROUTINE)((BYTE *)remote + ((BYTE *)local_shutdown - (BYTE *)local));
    FreeLibrary(local);

    INJ_RunRemote(proc, remote_shutdown, NULL);
    INJ_RunRemote(proc, free_library, remote);
    printf("ejected from pid %lu\n", pid);
    return 0;
}

int wmain(int argc, wchar_t **argv)
{
    bool eject = false;
    DWORD pid = 0;
    wchar_t dll_path[MAX_PATH];
    wchar_t *slash;
    HANDLE proc;
    int i, rc;

    for (i = 1; i < argc; ++i) {
        if (wcscmp(argv[i], L"--eject") == 0) {
            eject = true;
        } else if (wcscmp(argv[i], L"--pid") == 0 && i + 1 < argc) {
            pid = (DWORD)wcstoul(argv[++i], NULL, 10);
        }
    }
    if (!pid) {
        pid = INJ_FindGame();
    }
    if (!pid) {
        fprintf(stderr, "ffxvi.exe is not running\n");
        return 1;
    }

    GetModuleFileNameW(NULL, dll_path, MAX_PATH);
    slash = wcsrchr(dll_path, L'\\');
    if (slash) {
        slash[1] = 0;
    }
    wcsncat(dll_path, INJ_HOST_DLL, MAX_PATH - wcslen(dll_path) - 1);

    proc = OpenProcess(PROCESS_CREATE_THREAD | PROCESS_QUERY_INFORMATION | PROCESS_VM_OPERATION |
                           PROCESS_VM_WRITE | PROCESS_VM_READ,
                       FALSE, pid);
    if (!proc) {
        fprintf(stderr, "OpenProcess(%lu) failed: %lu\n", pid, GetLastError());
        return 1;
    }
    rc = eject ? INJ_Eject(proc, pid) : INJ_Inject(proc, pid, dll_path);
    CloseHandle(proc);
    return rc;
}
