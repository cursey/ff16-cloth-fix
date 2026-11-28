/*
 * sampler: tiny no-admin sampling profiler for a running process.
 * Suspends each thread periodically, reads RIP, buckets hits into the
 * containing function (via the module's .pdata), prints the top functions.
 *
 * usage: sampler <pid> <seconds> [hz] [module_base_hex] > out.txt
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <tlhelp32.h>
#include <timeapi.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct {
    DWORD begin, end, unwind;
} RuntimeFunction;

typedef struct {
    DWORD rva;
    DWORD hits;
} FuncHit;

static RuntimeFunction *g_funcs;
static DWORD g_func_count;
static FuncHit *g_hits;

static int cmp_hits(const void *a, const void *b)
{
    const FuncHit *x = (const FuncHit *)a;
    const FuncHit *y = (const FuncHit *)b;
    return (int)y->hits - (int)x->hits;
}

static long find_func(DWORD rva)
{
    long lo = 0, hi = (long)g_func_count - 1;
    while (lo <= hi) {
        long mid = (lo + hi) / 2;
        if (rva < g_funcs[mid].begin) {
            hi = mid - 1;
        } else if (rva >= g_funcs[mid].end) {
            lo = mid + 1;
        } else {
            return mid;
        }
    }
    return -1;
}

/* Resolve chained unwind info (UNW_FLAG_CHAININFO) to the primary function. */
static long primary_func(HANDLE proc, ULONG_PTR base, long idx)
{
    int guard = 0;
    while (idx >= 0 && guard++ < 8) {
        BYTE hdr[4];
        DWORD unwind = g_funcs[idx].unwind & ~1u;
        if (!ReadProcessMemory(proc, (LPCVOID)(base + unwind), hdr, sizeof(hdr), NULL)) {
            break;
        }
        if (((hdr[0] >> 3) & 0x4) == 0) {
            break; /* not chained */
        }
        {
            DWORD count = hdr[2];
            DWORD off = unwind + 4 + ((count + 1) & ~1u) * 2;
            RuntimeFunction parent;
            if (!ReadProcessMemory(proc, (LPCVOID)(base + off), &parent, sizeof(parent), NULL)) {
                break;
            }
            idx = find_func(parent.begin);
        }
    }
    return idx;
}

int main(int argc, char **argv)
{
    DWORD pid, seconds, hz;
    HANDLE proc;
    ULONG_PTR base = 0x140000000ull;
    IMAGE_DOS_HEADER dos;
    IMAGE_NT_HEADERS64 nt;
    IMAGE_DATA_DIRECTORY pdata;
    DWORD i, total = 0, outside = 0;
    DWORD64 end_tick;

    if (argc < 3) {
        fprintf(stderr, "usage: sampler <pid> <seconds> [hz] [base]\n");
        return 1;
    }
    pid = (DWORD)strtoul(argv[1], NULL, 10);
    seconds = (DWORD)strtoul(argv[2], NULL, 10);
    hz = argc > 3 ? (DWORD)strtoul(argv[3], NULL, 10) : 1000;
    if (argc > 4) {
        base = (ULONG_PTR)_strtoui64(argv[4], NULL, 16);
    }

    proc = OpenProcess(PROCESS_VM_READ | PROCESS_QUERY_INFORMATION, FALSE, pid);
    if (!proc) {
        fprintf(stderr, "OpenProcess failed: %lu\n", GetLastError());
        return 1;
    }
    ReadProcessMemory(proc, (LPCVOID)base, &dos, sizeof(dos), NULL);
    ReadProcessMemory(proc, (LPCVOID)(base + dos.e_lfanew), &nt, sizeof(nt), NULL);
    pdata = nt.OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_EXCEPTION];
    g_func_count = pdata.Size / sizeof(RuntimeFunction);
    g_funcs = (RuntimeFunction *)malloc(pdata.Size);
    g_hits = (FuncHit *)calloc(g_func_count, sizeof(FuncHit));
    if (!ReadProcessMemory(proc, (LPCVOID)(base + pdata.VirtualAddress), g_funcs, pdata.Size, NULL)) {
        fprintf(stderr, "failed to read .pdata\n");
        return 1;
    }
    for (i = 0; i < g_func_count; ++i) {
        g_hits[i].rva = g_funcs[i].begin;
    }
    fprintf(stderr, "%lu functions, sampling %lus at %luHz\n", g_func_count, seconds, hz);

    timeBeginPeriod(1);
    end_tick = GetTickCount64() + (DWORD64)seconds * 1000;
    while (GetTickCount64() < end_tick) {
        HANDLE snap = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0);
        THREADENTRY32 te;
        te.dwSize = sizeof(te);
        if (Thread32First(snap, &te)) {
            do {
                HANDLE th;
                CONTEXT ctx;
                if (te.th32OwnerProcessID != pid) {
                    continue;
                }
                th = OpenThread(THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT, FALSE, te.th32ThreadID);
                if (!th) {
                    continue;
                }
                if (SuspendThread(th) != (DWORD)-1) {
                    ctx.ContextFlags = CONTEXT_CONTROL;
                    if (GetThreadContext(th, &ctx)) {
                        ULONG_PTR rip = (ULONG_PTR)ctx.Rip;
                        if (rip >= base && rip < base + nt.OptionalHeader.SizeOfImage) {
                            long idx = find_func((DWORD)(rip - base));
                            idx = primary_func(proc, base, idx);
                            if (idx >= 0) {
                                g_hits[idx].hits++;
                                total++;
                            }
                        } else {
                            outside++;
                        }
                    }
                    ResumeThread(th);
                }
                CloseHandle(th);
            } while (Thread32Next(snap, &te));
        }
        CloseHandle(snap);
        Sleep(1000 / hz ? 1000 / hz : 1);
    }

    qsort(g_hits, g_func_count, sizeof(FuncHit), cmp_hits);
    printf("# in-module samples %lu, outside %lu\n", total, outside);
    for (i = 0; i < g_func_count && i < 300; ++i) {
        if (!g_hits[i].hits) {
            break;
        }
        printf("0x%llx %lu %.2f%%\n", (unsigned long long)(base + g_hits[i].rva), g_hits[i].hits,
               100.0 * g_hits[i].hits / (total ? total : 1));
    }
    return 0;
}
