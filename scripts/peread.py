"""Read values from ffxvi.exe at virtual addresses. usage: peread.py f|d|q VA [VA...]"""
import struct, sys
EXE = r"E:\SteamLibrary\steamapps\common\FINAL FANTASY XVI\ffxvi.exe"
data = open(EXE, "rb").read()
pe = struct.unpack_from("<I", data, 0x3C)[0]
nsec = struct.unpack_from("<H", data, pe + 6)[0]
optsz = struct.unpack_from("<H", data, pe + 20)[0]
secs = []
for i in range(nsec):
    o = pe + 24 + optsz + i * 40
    vsz, va, rsz, raw = struct.unpack_from("<IIII", data, o + 8)
    secs.append((va, max(vsz, rsz), raw, rsz))
def off(v):
    rva = v - 0x140000000
    for va, sz, raw, rsz in secs:
        if va <= rva < va + sz:
            return raw + rva - va if rva - va < rsz else None
def read(fmt, v):
    o = off(v)
    return None if o is None else struct.unpack_from(fmt, data, o)[0]
if __name__ == "__main__":
    kind = sys.argv[1]
    fmt = {"f": "<f", "d": "<d", "q": "<Q", "i": "<i"}[kind]
    for a in sys.argv[2:]:
        v = int(a.rstrip("]"), 16)
        print(hex(v), read(fmt, v))
