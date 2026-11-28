[s[999;999H[6n[u  ; CALL XREF from fcn.140850da4 @ 0x140850e4b(x)
  ; CALL XREF from fcn.14086a558 @ 0x14086a76a(x)
/ 459: fcn.1408d20a0 (int64_t arg_20h, int64_t arg_20h_2, int64_t arg_30h, int64_t arg_40h, int64_t arg_50h);
| `- args(sp[0x20..0x58]) vars(6:sp[0x8..0xa0])
| 0x1408d20a0      mov qword [arg_20h], rbx
| 0x1408d20a5      push rbp
| 0x1408d20a6      push rsi
| 0x1408d20a7      push rdi
| 0x1408d20a8      sub rsp, 0x80
| 0x1408d20af      vmovaps xmmword [rsp + 0x70], xmm6
| 0x1408d20b5      mov rax, qword [global.0x14170f048]                 ; [0x14170f048:8]=0x2b992ddfa232 ; "2\xa2\xdf-\x99+"
| 0x1408d20bc      xor rax, rsp
| 0x1408d20bf      mov qword [var_60h], rax
| 0x1408d20c4      xor ebp, ebp
| 0x1408d20c6      mov rdi, r8
| 0x1408d20c9      mov rsi, rdx
| 0x1408d20cc      mov rbx, rcx
| 0x1408d20cf      cmp byte [rcx + 0x38], bpl
| 0x1408d20d3      je 0x1408d2245
| // true: 0x1408d2245  false: 0x1408d20d9
| 0x1408d20d9      mov rcx, qword [rcx + 0x30]
| 0x1408d20dd      test rcx, rcx
| 0x1408d20e0      je 0x1408d21fe
| // true: 0x1408d21fe  false: 0x1408d20e6
| 0x1408d20e6      vmovss xmm6, dword [rbx + 0x40]                     ; 0x1408d20ea
| 0x1408d20eb      vxorps xmm2, xmm2, xmm2
| 0x1408d20ef      vcomiss xmm6, xmm2
| 0x1408d20f3      jbe 0x1408d2137
| // true: 0x1408d2137  false: 0x1408d20f5
| 0x1408d20f5      cmp byte [rbx + 0x90], bpl
| 0x1408d20fc      je 0x1408d211a
| // true: 0x1408d211a  false: 0x1408d20fe
| 0x1408d20fe      cmp byte [rcx + 0x32be], bpl
| 0x1408d2105      jne 0x1408d211a
| // true: 0x1408d211a  false: 0x1408d2107
| 0x1408d2107      vmovss xmm1, dword [rbx + 0x1160]                   ; 0x1408d210e
| 0x1408d210f      vcmpltss xmm0, xmm2, xmm1
| 0x1408d2114      vblendvps xmm6, xmm6, xmm1, xmm0
| // true: 0x1408d211a
| ; CODE XREFS from fcn.1408d20a0 @ 0x1408d20fc(x), 0x1408d2105(x)
| 0x1408d211a      vcomiss xmm6, xmm2
| 0x1408d211e      jbe 0x1408d2137
| // true: 0x1408d2137  false: 0x1408d2120
| 0x1408d2120      cmp byte [rcx + 0x32be], bpl
| 0x1408d2127      je 0x1408d2131
| // true: 0x1408d2131  false: 0x1408d2129
| 0x1408d2129      mov dword [rbx + 0x1164], ebp
| 0x1408d212f      jmp 0x1408d2137
| // true: 0x1408d2137
| ; CODE XREF from fcn.1408d20a0 @ 0x1408d2127(x)
| 0x1408d2131      inc dword [rbx + 0x1164]
| // true: 0x1408d2137
| ; CODE XREFS from fcn.1408d20a0 @ 0x1408d20f3(x), 0x1408d211e(x), 0x1408d212f(x)
| 0x1408d2137      cmp byte [rbx + 0xf0], bpl
| 0x1408d213e      je 0x1408d2190
| // true: 0x1408d2190  false: 0x1408d2140
| 0x1408d2140      cmp byte [rcx + 0x32be], bpl
| 0x1408d2147      jne 0x1408d2190
| // true: 0x1408d2190  false: 0x1408d2149
| 0x1408d2149      vmovups xmm0, xmmword [0x141719f50]                 ; 0x1408d2150
| 0x1408d2151      vmovups xmm1, xmmword [rbx + 0xd0]                  ; 0x1408d2158
| 0x1408d2159      lea rdx, [rbx + 0xe0]
| 0x1408d2160      lea rcx, [arg_50h]
| 0x1408d2165      vmovups xmmword [arg_40h], xmm0
| 0x1408d216b      vmovups xmmword [arg_20h_2], xmm1
| 0x1408d2171      call fcn.14088b6e4
| 0x1408d2176      mov rcx, qword [rbx + 0x30]
| 0x1408d217a      lea rdx, [arg_20h_2]
| 0x1408d217f      vmovups xmm0, xmmword [rax]                         ; 0x1408d2182
| 0x1408d2183      vmovups xmmword [arg_30h], xmm0
| 0x1408d2189      call fcn.1408c28a0
| 0x1408d218e      jmp 0x1408d2197
| // true: 0x1408d2197
| ; CODE XREFS from fcn.1408d20a0 @ 0x1408d213e(x), 0x1408d2147(x)
| 0x1408d2190      mov byte [rcx + 0x670], bpl
| // true: 0x1408d2197
| ; CODE XREF from fcn.1408d20a0 @ 0x1408d218e(x)
| 0x1408d2197      mov rdx, rsi
| 0x1408d219a      mov rcx, rbx
| 0x1408d219d      call fcn.1408d3600
| 0x1408d21a2      mov rcx, qword [rbx + 0x30]
| 0x1408d21a6      cmp byte [rcx + 0x3c30], bpl
| 0x1408d21ad      je 0x1408d21fe
| // true: 0x1408d21fe  false: 0x1408d21af
| 0x1408d21af      cmp byte [global.0x14175fbb1], bpl                  ; [0x14175fbb1:1]=1
| 0x1408d21b6      je 0x1408d21fe
| // true: 0x1408d21fe  false: 0x1408d21b8
| 0x1408d21b8      mov edx, dword [rcx + 0x3c34]
| 0x1408d21be      test edx, edx
| 0x1408d21c0      je 0x1408d21f2
| // true: 0x1408d21f2  false: 0x1408d21c2
| 0x1408d21c2      sub edx, 1
| 0x1408d21c5      je 0x1408d21f2
| // true: 0x1408d21f2  false: 0x1408d21c7
| 0x1408d21c7      sub edx, 1
| 0x1408d21ca      je 0x1408d21f2
| // true: 0x1408d21f2  false: 0x1408d21cc
| 0x1408d21cc      sub edx, 1
| 0x1408d21cf      je 0x1408d21e4
| // true: 0x1408d21e4  false: 0x1408d21d1
| 0x1408d21d1      cmp edx, 1                                          ; reloc.WS2_32.dll_accept
| 0x1408d21d4      jne 0x1408d21fe
| // true: 0x1408d21fe  false: 0x1408d21d6
| 0x1408d21d6      mov r8, rdi
| 0x1408d21d9      vmovaps xmm1, xmm6
| 0x1408d21dd      call fcn.1408c38f8
| 0x1408d21e2      jmp 0x1408d21fe
| // true: 0x1408d21fe
| ; CODE XREF from fcn.1408d20a0 @ 0x1408d21cf(x)
| 0x1408d21e4      mov r8, rdi
| 0x1408d21e7      vmovaps xmm1, xmm6
| 0x1408d21eb      call fcn.1408c3634
| 0x1408d21f0      jmp 0x1408d21fe
| // true: 0x1408d21fe
| ; CODE XREFS from fcn.1408d20a0 @ 0x1408d21c0(x), 0x1408d21c5(x), 0x1408d21ca(x)
| 0x1408d21f2      mov r8, rdi
| 0x1408d21f5      vmovaps xmm1, xmm6
| 0x1408d21f9      call fcn.1408c34ac
| // true: 0x1408d21fe
| ; XREFS: CODE 0x1408d20e0  CODE 0x1408d21ad  CODE 0x1408d21b6  
| ; XREFS: CODE 0x1408d21d4  CODE 0x1408d21e2  CODE 0x1408d21f0  
| 0x1408d21fe      mov rcx, qword [rbx + 0x1168]
| 0x1408d2205      test rcx, rcx
| 0x1408d2208      je 0x1408d2217
| // true: 0x1408d2217  false: 0x1408d220a
| 0x1408d220a      mov rax, qword [rcx]
| 0x1408d220d      call qword [rax + 0x20]                             ; 32
| 0x1408d2210      mov qword [rbx + 0x1168], rbp
| // true: 0x1408d2217
| ; CODE XREF from fcn.1408d20a0 @ 0x1408d2208(x)
| 0x1408d2217      mov rax, qword [rbx + 0x30]
| 0x1408d221b      test rax, rax
| 0x1408d221e      je 0x1408d223c
| // true: 0x1408d223c  false: 0x1408d2220
| 0x1408d2220      mov qword [rax + 0x3b10], rbp
| 0x1408d2227      mov qword [rax + 0x3b18], rbp
| 0x1408d222e      mov qword [rax + 0x3b20], rbp
| 0x1408d2235      mov qword [rax + 0x3b28], rbp
| // true: 0x1408d223c
| ; CODE XREF from fcn.1408d20a0 @ 0x1408d221e(x)
| 0x1408d223c      mov eax, dword [rbx + 0x40]
| 0x1408d223f      mov dword [rbx + 0x1160], eax
| // true: 0x1408d2245
| ; CODE XREF from fcn.1408d20a0 @ 0x1408d20d3(x)
| 0x1408d2245      mov rcx, qword [var_60h]
| 0x1408d224a      xor rcx, rsp
| 0x1408d224d      call fcn.140c4ca80
| 0x1408d2252      mov rbx, qword [arg_20h]
| 0x1408d225a      vmovaps xmm6, xmmword [rsp + 0x70]
| 0x1408d2260      add rsp, 0x80
| 0x1408d2267      pop rdi
| 0x1408d2268      pop rsi
| 0x1408d2269      pop rbp
\ 0x1408d226a      ret

