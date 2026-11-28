/*
 * bnmscan: read-only scan of a running ffxvi.exe for Bonamik solver objects.
 *
 * A solver object `s` (sim + 0x7a0) satisfies, after fcn 0x1408b6674 has run:
 *   int   s+0x2af0  fps bucket index in [0, 4]
 *   float s+0x2b08  == 1 / {20,30,40,50,60}[index]   (target reference dt)
 *   float s+0x2af8  smoothed dt in [1/120, 0.1]
 *
 * usage: bnmscan <pid> [repeat] [interval_ms]
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define BNM_MAX_HITS 256

typedef struct {
    ULONG_PTR addr;
} BNM_Hit;

static const float bnm_fps_table[5] = { 20.0f, 30.0f, 40.0f, 50.0f, 60.0f };

static int BNM_IsSolver(const BYTE *p)
{
    int idx;
    float target, smoothed, ref;
    memcpy(&idx, p + 0x2af0, 4);
    if (idx < 0 || idx > 4) {
        return 0;
    }
    memcpy(&target, p + 0x2b08, 4);
    if (target != 1.0f / bnm_fps_table[idx]) {
        return 0;
    }
    memcpy(&smoothed, p + 0x2af8, 4);
    if (!(smoothed >= 0.0083f && smoothed <= 0.1001f)) {
        return 0;
    }
    memcpy(&ref, p + 0x2afc, 4);
    if (!(ref > 0.001f && ref < 0.2f)) {
        return 0;
    }
    return 1;
}

static void BNM_Dump(HANDLE proc, ULONG_PTR s)
{
    BYTE buf[0x40];
    float f[16];
    int idx, mode;
    ReadProcessMemory(proc, (LPCVOID)(s + 0x2af0), buf, sizeof(buf), NULL);
    memcpy(&idx, buf, 4);
    memcpy(f, buf, sizeof(f));
    if (!ReadProcessMemory(proc, (LPCVOID)(s + 0x3c34 - 0x7a0), &mode, 4, NULL)) {
        mode = -1;
    }
    printf("s=%p bucket=%d frames=%u smoothDt=%.5f (%.1f fps) refDt=%.5f (%.1f fps) "
           "overrideFps=%.2f fps2b04=%.2f targetDt=%.5f authFps=%.2f baseFps=%.2f mode=%d\n",
           (void *)s, idx, *(unsigned *)&buf[4], f[2], 1.0f / f[2], f[3], 1.0f / f[3], f[4], f[5], f[6], f[7],
           f[8], mode);
}

int main(int argc, char **argv)
{
    DWORD pid;
    int repeat, interval, r;
    HANDLE proc;
    BNM_Hit hits[BNM_MAX_HITS];
    int hit_count = 0;
    ULONG_PTR addr = 0;
    MEMORY_BASIC_INFORMATION mbi;
    BYTE *buf = NULL;
    SIZE_T buf_size = 0;

    if (argc < 2) {
        fprintf(stderr, "usage: bnmscan <pid> [repeat] [interval_ms]\n");
        return 1;
    }
    pid = (DWORD)strtoul(argv[1], NULL, 10);
    repeat = argc > 2 ? atoi(argv[2]) : 2;
    interval = argc > 3 ? atoi(argv[3]) : 1000;

    proc = OpenProcess(PROCESS_VM_READ | PROCESS_QUERY_INFORMATION, FALSE, pid);
    if (!proc) {
        fprintf(stderr, "OpenProcess failed: %lu\n", GetLastError());
        return 1;
    }

    while (VirtualQueryEx(proc, (LPCVOID)addr, &mbi, sizeof(mbi)) == sizeof(mbi)) {
        ULONG_PTR base = (ULONG_PTR)mbi.BaseAddress;
        SIZE_T size = mbi.RegionSize;
        if (mbi.State == MEM_COMMIT && mbi.Type == MEM_PRIVATE && mbi.Protect == PAGE_READWRITE &&
            size >= 0x3000) {
            SIZE_T got = 0, off;
            if (size > buf_size) {
                free(buf);
                buf = (BYTE *)malloc(size);
                buf_size = size;
            }
            if (buf && ReadProcessMemory(proc, (LPCVOID)base, buf, size, &got) && got == size) {
                /* objects are at least 16-byte aligned */
                for (off = 0; off + 0x2b40 <= size; off += 16) {
                    if (BNM_IsSolver(buf + off) && hit_count < BNM_MAX_HITS) {
                        hits[hit_count++].addr = base + off;
                    }
                }
            }
        }
        addr = base + size;
        if (addr < base) {
            break;
        }
    }
    printf("# %d candidate solver objects\n", hit_count);

    for (r = 0; r < repeat; ++r) {
        int i;
        printf("# pass %d (tick %llu)\n", r, (unsigned long long)GetTickCount64());
        for (i = 0; i < hit_count; ++i) {
            BNM_Dump(proc, hits[i].addr);
        }
        if (r + 1 < repeat) {
            Sleep((DWORD)interval);
        }
    }
    return 0;
}
