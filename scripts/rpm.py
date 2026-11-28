"""Read memory of a running process. Library + CLI: rpm.py <pid> <hexaddr> <fmt> [count]"""
import ctypes, struct, sys
k32 = ctypes.WinDLL("kernel32", use_last_error=True)
k32.OpenProcess.restype = ctypes.c_void_p
k32.ReadProcessMemory.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.POINTER(ctypes.c_size_t)]
class Proc:
    def __init__(self, pid):
        self.h = k32.OpenProcess(0x0410, False, pid)
        if not self.h: raise OSError(ctypes.get_last_error())
    def read(self, addr, n):
        buf = ctypes.create_string_buffer(n); got = ctypes.c_size_t()
        if not k32.ReadProcessMemory(self.h, ctypes.c_void_p(addr), buf, n, ctypes.byref(got)): return None
        return buf.raw[:got.value]
    def unpack(self, fmt, addr):
        b = self.read(addr, struct.calcsize(fmt)); return None if b is None else struct.unpack(fmt, b)
if __name__ == "__main__":
    p = Proc(int(sys.argv[1])); a = int(sys.argv[2], 16); fmt = sys.argv[3]; n = int(sys.argv[4]) if len(sys.argv) > 4 else 1
    print(p.unpack("<" + fmt * n, a))
