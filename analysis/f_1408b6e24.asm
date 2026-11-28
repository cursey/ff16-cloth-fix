  ; CALL XREF from fcn.1408c34ac @ 0x1408c358b(x)
/ 1513: fcn.1408b6e24 (int8_t arg_c0h);
| `- args(sp[0x48..0x48]) vars(9:sp[0x10..0x58])
| 0x1408b6e24      mov rax, rsp
| 0x1408b6e27      mov qword [rax + 8], rbx
| 0x1408b6e2b      mov qword [rax + 0x10], rsi
| 0x1408b6e2f      mov byte [rax + 0x18], r8b
| 0x1408b6e33      push rdi
| 0x1408b6e34      push r12
| 0x1408b6e36      push r13
| 0x1408b6e38      push r14
| 0x1408b6e3a      push r15
| 0x1408b6e3c      sub rsp, 0x80
| 0x1408b6e43      vmovaps xmmword [rax - 0x38], xmm6
| 0x1408b6e48      mov rbx, rcx
| 0x1408b6e4b      vmovaps xmmword [rax - 0x48], xmm7
| 0x1408b6e50      vmovaps xmmword [rax - 0x58], xmm8
| 0x1408b6e55      vmovss xmm8, dword [global.0x14164e26c]             ; 0x1408b6e5c
| 0x1408b6e5d      vcmpltss xmm0, xmm8, xmm1
| 0x1408b6e62      vmovaps xmmword [rax - 0x68], xmm9
| 0x1408b6e67      vblendvps xmm7, xmm1, xmm8, xmm0
| 0x1408b6e6d      vmovaps xmmword [rax - 0x78], xmm10
| 0x1408b6e72      call fcn.1408b8e94
| 0x1408b6e77      vmovss xmm0, dword [global.0x14164dc64]             ; 0x1408b6e7e
| 0x1408b6e7f      vcomiss xmm0, xmm7
| 0x1408b6e83      seta cl
| 0x1408b6e86      xor r9d, r9d
| 0x1408b6e89      cmp qword [rbx + 0x3378], r9
| 0x1408b6e90      je 0x1408b6e9d
| // true: 0x1408b6e9d  false: 0x1408b6e92
| 0x1408b6e92      vdivss xmm7, xmm8, dword [rbx + 0x2b00]
| 0x1408b6e9a      mov cl, r9b
| // true: 0x1408b6e9d
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b6e90(x)
| 0x1408b6e9d      mov al, byte [rbx + 0x2b1e]
| 0x1408b6ea3      mov edi, 0x3a0                                      ; 928
| 0x1408b6ea8      mov r8d, 1
| 0x1408b6eae      vxorps xmm10, xmm10, xmm10
| 0x1408b6eb3      test cl, cl
| 0x1408b6eb5      jne 0x1408b72f8
| // true: 0x1408b72f8  false: 0x1408b6ebb
| 0x1408b6ebb      mov dword [var_20h], r8d
| 0x1408b6ec0      mov edi, r8d
| 0x1408b6ec3      mov dword [var_28h], r9d
| 0x1408b6ec8      mov r13b, r9b
| 0x1408b6ecb      mov byte [var_2ch], r9b
| 0x1408b6ed0      mov sil, r9b
| 0x1408b6ed3      mov r12b, r9b
| 0x1408b6ed6      mov r14b, r9b
| 0x1408b6ed9      vmovss dword [var_24h], xmm7
| 0x1408b6edf      test al, al
| 0x1408b6ee1      je 0x1408b6f8f
| // true: 0x1408b6f8f  false: 0x1408b6ee7
| 0x1408b6ee7      mov rcx, rbx
| 0x1408b6eea      call fcn.1408b3224
| 0x1408b6eef      mov dl, byte [rbx + 0x2b20]
| 0x1408b6ef5      mov rcx, rbx
| 0x1408b6ef8      call fcn.1408bad58
| 0x1408b6efd      mov rcx, rbx
| 0x1408b6f00      call fcn.1408b81a0
| 0x1408b6f05      and byte [rbx + 0x33b2], 0xfe                       ; [0xfe:1]=255 ; 254
| 0x1408b6f0c      xor r9d, r9d
| 0x1408b6f0f      mov word [rbx + 0x33b0], r9w
| 0x1408b6f17      mov r8d, edi
| 0x1408b6f1a      mov word [rbx + 0x2b1e], 0x100                      ; [0x100:2]=0xffff ; 256
| 0x1408b6f23      mov byte [rbx + 0x2b20], r9b
| 0x1408b6f2a      cmp byte [rbx + 0x2b1d], r9b
| 0x1408b6f31      je 0x1408b6f60
| // true: 0x1408b6f60  false: 0x1408b6f33
| 0x1408b6f33      lea rdx, [var_20h]
| 0x1408b6f38      mov rcx, rbx
| 0x1408b6f3b      call fcn.1408b7410
| 0x1408b6f40      mov r14b, byte [var_2bh]
| 0x1408b6f45      mov r12b, byte [var_2ah]
| 0x1408b6f4a      mov sil, byte [var_29h]
| 0x1408b6f4f      mov r13b, byte [var_28h]
| 0x1408b6f54      vmovss xmm7, dword [var_24h]                        ; 0x1408b6f59
| 0x1408b6f5a      mov edi, dword [var_20h]
| 0x1408b6f5e      jmp 0x1408b6f86
| // true: 0x1408b6f86
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b6f31(x)
| 0x1408b6f60      mov rax, qword [rbx + 0x2b30]
| 0x1408b6f67      mov edi, r9d
| 0x1408b6f6a      mov dword [var_20h], r9d
| 0x1408b6f6f      cmp byte [rax], r9b
| 0x1408b6f72      je 0x1408b6f8f
| // true: 0x1408b6f8f  false: 0x1408b6f74
| 0x1408b6f74      cmp byte [rax + 1], r9b
| 0x1408b6f78      je 0x1408b6f8f
| // true: 0x1408b6f8f  false: 0x1408b6f7a
| 0x1408b6f7a      vmovaps xmm1, xmm7
| 0x1408b6f7e      mov rcx, rbx
| 0x1408b6f81      call fcn.1408b6498
| // true: 0x1408b6f86
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b6f5e(x)
| 0x1408b6f86      mov r8d, 1
| 0x1408b6f8c      xor r9d, r9d
| // true: 0x1408b6f8f
| ; CODE XREFS from fcn.1408b6e24 @ 0x1408b6ee1(x), 0x1408b6f72(x), 0x1408b6f78(x)
| 0x1408b6f8f      mov rcx, qword [rbx + 0x3470]
| 0x1408b6f96      mov eax, dword [rbx + 0x3478]
| 0x1408b6f9c      lea rdx, [rax + rax*4]
| 0x1408b6fa0      shl rdx, 4
| 0x1408b6fa4      add rdx, rcx
| 0x1408b6fa7      cmp rcx, rdx
| 0x1408b6faa      je 0x1408b6fd4
| // true: 0x1408b6fd4  false: 0x1408b6fac
| 0x1408b6fac      vxorps xmm0, xmm7, xmmword [global.0x14164f8c0]
| 0x1408b6fb4      mov eax, edi
| 0x1408b6fb6      vxorps xmm1, xmm1, xmm1
| 0x1408b6fba      vcvtsi2ss xmm1, xmm1, rax
| 0x1408b6fbf      vmulss xmm2, xmm1, xmm0
| // true: 0x1408b6fc3
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b6fd2(x)
| 0x1408b6fc3      vaddss xmm0, xmm2, dword [rcx]
| 0x1408b6fc7      vmovss dword [rcx], xmm0
| 0x1408b6fcb      add rcx, 0x50                                       ; 80
| 0x1408b6fcf      cmp rcx, rdx
| 0x1408b6fd2      jne 0x1408b6fc3
| // true: 0x1408b6fc3  false: 0x1408b6fd4
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b6faa(x)
| 0x1408b6fd4      mov r15d, r9d
| 0x1408b6fd7      test edi, edi
| 0x1408b6fd9      je 0x1408b719b
| // true: 0x1408b719b  false: 0x1408b6fdf
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7195(x)
| 0x1408b6fdf      vmovaps xmm6, xmm7
| 0x1408b6fe3      cmp byte [rbx + 0x2b1f], r9b
| 0x1408b6fea      je 0x1408b6ff3
| // true: 0x1408b6ff3  false: 0x1408b6fec
| 0x1408b6fec      mov byte [rbx + 0x903], r8b
| // true: 0x1408b6ff3
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b6fea(x)
| 0x1408b6ff3      test r13b, r13b
| 0x1408b6ff6      je 0x1408b7052
| // true: 0x1408b7052  false: 0x1408b6ff8
| 0x1408b6ff8      mov rax, qword [rbx + 0x3340]
| 0x1408b6fff      mov ecx, r15d
| 0x1408b7002      vmovss xmm6, dword [rax + rcx*4]                    ; 0x1408b7006
| 0x1408b7007      vcomiss xmm6, xmm7
| 0x1408b700b      jbe 0x1408b7052
| // true: 0x1408b7052  false: 0x1408b700d
| 0x1408b700d      mov eax, dword [rbx + 0x2b40]
| 0x1408b7013      mov sil, r8b
| 0x1408b7016      mov rcx, qword [rbx + 0x2b38]
| 0x1408b701d      imul rdx, rax, 0x3a0                                ; 928
| 0x1408b7024      vdivss xmm0, xmm6, xmm7
| 0x1408b7028      add rdx, rcx
| 0x1408b702b      mov byte [var_29h], r8b
| 0x1408b7030      vdivss xmm1, xmm8, xmm0
| 0x1408b7034      jmp 0x1408b704d
| // true: 0x1408b704d
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7050(x)
| 0x1408b7036      vmulss xmm0, xmm1, dword [rcx + 0x2e4]
| 0x1408b703e      vmovss dword [rcx + 0x2e4], xmm0
| 0x1408b7046      add rcx, 0x3a0                                      ; 928
| // true: 0x1408b704d
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7034(x)
| 0x1408b704d      cmp rcx, rdx
| 0x1408b7050      jne 0x1408b7036
| // true: 0x1408b7036  false: 0x1408b7052
| ; CODE XREFS from fcn.1408b6e24 @ 0x1408b6ff6(x), 0x1408b700b(x)
| 0x1408b7052      test r12b, r12b
| 0x1408b7055      je 0x1408b70af
| // true: 0x1408b70af  false: 0x1408b7057
| 0x1408b7057      lea eax, [rdi - 1]
| 0x1408b705a      cmp r15d, eax
| 0x1408b705d      jne 0x1408b70af
| // true: 0x1408b70af  false: 0x1408b705f
| 0x1408b705f      mov rcx, qword [rbx + 0x3378]
| 0x1408b7066      mov rdx, rbx
| 0x1408b7069      call fcn.1408befb4
| 0x1408b706e      xor r9d, r9d
| 0x1408b7071      lea r8d, [r9 + 1]
| 0x1408b7075      cmp byte [var_2ch], r9b
| 0x1408b707a      je 0x1408b708a
| // true: 0x1408b708a  false: 0x1408b707c
| 0x1408b707c      mov rax, qword [rbx + 0x3378]
| 0x1408b7083      mov byte [rax + 0x13c0], r8b
| // true: 0x1408b708a
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b707a(x)
| 0x1408b708a      mov rcx, qword [rbx + 0x3380]
| 0x1408b7091      mov qword [rbx + 0x3378], r9
| 0x1408b7098      test rcx, rcx
| 0x1408b709b      je 0x1408b70af
| // true: 0x1408b70af  false: 0x1408b709d
| 0x1408b709d      mov rdx, rbx
| 0x1408b70a0      mov byte [rcx + 0x13b0], r8b
| 0x1408b70a7      call fcn.1408befb4
| 0x1408b70ac      xor r9d, r9d
| // true: 0x1408b70af
| ; CODE XREFS from fcn.1408b6e24 @ 0x1408b7055(x), 0x1408b705d(x), 0x1408b709b(x)
| 0x1408b70af      vucomiss xmm6, xmm10
| 0x1408b70b4      jp 0x1408b70bc
| // true: 0x1408b70bc  false: 0x1408b70b6
| 0x1408b70b6      je 0x1408b7189
| // true: 0x1408b7189  false: 0x1408b70bc
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b70b4(x)
| 0x1408b70bc      mov edx, dword [rbx + 0x3458]
| 0x1408b70c2      mov rcx, qword [rbx + 0x3450]
| 0x1408b70c9      shl rdx, 4
| 0x1408b70cd      add rdx, rcx
| 0x1408b70d0      jmp 0x1408b70e2
| // true: 0x1408b70e2
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b70e5(x)
| 0x1408b70d2      mov rax, qword [rcx + 8]
| 0x1408b70d6      add rcx, 0x10                                       ; reloc.WS2_32.dll_recv
| 0x1408b70da      vaddss xmm0, xmm6, dword [rax]
| 0x1408b70de      vmovss dword [rax], xmm0
| // true: 0x1408b70e2
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b70d0(x)
| 0x1408b70e2      cmp rcx, rdx
| 0x1408b70e5      jne 0x1408b70d2
| // true: 0x1408b70d2  false: 0x1408b70e7
| 0x1408b70e7      mov r8b, byte [arg_c0h]
| 0x1408b70ef      lea r9, [var_20h]
| 0x1408b70f4      vmovaps xmm1, xmm6
| 0x1408b70f8      mov rcx, rbx
| 0x1408b70fb      call fcn.1408b69ac
| 0x1408b7100      xor r9d, r9d
| 0x1408b7103      movzx r14d, r14b
| 0x1408b7107      cmp byte [rbx + 0x2b1f], r9b
| 0x1408b710e      mov byte [rbx + 0x2b1f], r9b
| 0x1408b7115      lea r8d, [r9 + 1]
| 0x1408b7119      cmovne r14d, r8d
| 0x1408b711d      mov byte [var_2bh], r14b
| 0x1408b7122      test sil, sil
| 0x1408b7125      je 0x1408b7180
| // true: 0x1408b7180  false: 0x1408b7127
| 0x1408b7127      mov eax, dword [rbx + 0x2b40]
| 0x1408b712d      mov sil, r9b
| 0x1408b7130      mov rcx, qword [rbx + 0x2b38]
| 0x1408b7137      imul rdx, rax, 0x3a0                                ; 928
| 0x1408b713e      mov byte [var_29h], r9b
| 0x1408b7143      add rdx, rcx
| 0x1408b7146      jmp 0x1408b717b
| // true: 0x1408b717b
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b717e(x)
| 0x1408b7148      vminss xmm0, xmm8, dword [rbx + 0x3368]
| 0x1408b7150      vmaxss xmm1, xmm0, xmm10
| 0x1408b7155      vsubss xmm2, xmm8, xmm1
| 0x1408b7159      vbroadcastss xmm2, xmm2
| 0x1408b715e      vmulps xmm0, xmm2, xmmword [rcx + 0x70]
| 0x1408b7163      vmovups xmmword [rcx + 0x70], xmm0
| 0x1408b7168      mov eax, dword [rcx + 0x2fc]
| 0x1408b716e      mov dword [rcx + 0x2e4], eax
| 0x1408b7174      add rcx, 0x3a0                                      ; 928
| // true: 0x1408b717b
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7146(x)
| 0x1408b717b      cmp rcx, rdx
| 0x1408b717e      jne 0x1408b7148
| // true: 0x1408b7148  false: 0x1408b7180
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7125(x)
| 0x1408b7180      mov byte [rbx + 0x903], r9b
| 0x1408b7187      jmp 0x1408b718f
| // true: 0x1408b718f
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b70b6(x)
| 0x1408b7189      mov r8d, 1
| // true: 0x1408b718f
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7187(x)
| 0x1408b718f      add r15d, r8d
| 0x1408b7192      cmp r15d, edi
| 0x1408b7195      jb 0x1408b6fdf
| // true: 0x1408b6fdf  false: 0x1408b719b
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b6fd9(x)
| 0x1408b719b      mov edi, 0x3a0                                      ; 928
| // true: 0x1408b71a0
| ; CODE XREFS from fcn.1408b6e24 @ 0x1408b72fa(x), 0x1408b730e(x)
| 0x1408b71a0      mov rcx, qword [rbx + 0x2b38]
| 0x1408b71a7      mov eax, dword [rbx + 0x2b40]
| 0x1408b71ad      imul rdx, rax, 0x3a0                                ; 928
| 0x1408b71b4      add rdx, rcx
| 0x1408b71b7      cmp rcx, rdx
| 0x1408b71ba      je 0x1408b7230
| // true: 0x1408b7230  false: 0x1408b71bc
| 0x1408b71bc      mov r8d, 1
| // true: 0x1408b71c2
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7228(x)
| 0x1408b71c2      cmp byte [rcx + 0x383], r9b
| 0x1408b71c9      jne 0x1408b7222
| // true: 0x1408b7222  false: 0x1408b71cb
| 0x1408b71cb      mov eax, dword [rcx + 0x318]
| 0x1408b71d1      cmp dword [rbx + rax*4 + 0x9d0], 2
| 0x1408b71d9      jl 0x1408b7222
| // true: 0x1408b7222  false: 0x1408b71db
| 0x1408b71db      cmp byte [rcx + 0x382], r9b
| 0x1408b71e2      je 0x1408b7202
| // true: 0x1408b7202  false: 0x1408b71e4
| 0x1408b71e4      mov rax, qword [rcx + 0x238]
| 0x1408b71eb      test rax, rax
| 0x1408b71ee      je 0x1408b7222
| // true: 0x1408b7222  false: 0x1408b71f0
| 0x1408b71f0      cmp byte [rax + 0x382], r9b
| 0x1408b71f7      jne 0x1408b7222
| // true: 0x1408b7222  false: 0x1408b71f9
| 0x1408b71f9      cmp byte [rax + 0x380], r9b
| 0x1408b7200      je 0x1408b7222
| // true: 0x1408b7222  false: 0x1408b7202
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b71e2(x)
| 0x1408b7202      vmovups xmm0, xmmword [rcx]                         ; 0x1408b7205
| 0x1408b7206      vmovdqu xmmword [rcx + 0x210], xmm0
| 0x1408b720e      vmovups xmm1, xmmword [rcx + 0x20]                  ; 0x1408b7212
| 0x1408b7213      vmovdqu xmmword [rcx + 0x200], xmm1
| 0x1408b721b      mov byte [rcx + 0x386], r8b
| // true: 0x1408b7222
| ; CODE XREFS from fcn.1408b6e24 @ 0x1408b71c9(x), 0x1408b71d9(x), 0x1408b71ee(x), 0x1408b71f7(x), 0x1408b7200(x)
| 0x1408b7222      add rcx, rdi
| 0x1408b7225      cmp rcx, rdx
| 0x1408b7228      jne 0x1408b71c2
| // true: 0x1408b71c2  false: 0x1408b722a
| 0x1408b722a      mov eax, dword [rbx + 0x2b40]
| // true: 0x1408b7230
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b71ba(x)
| 0x1408b7230      mov ecx, eax
| 0x1408b7232      mov rax, qword [rbx + 0x2b38]
| 0x1408b7239      imul rdx, rcx, 0x3a0                                ; 928
| 0x1408b7240      add rdx, rax
| 0x1408b7243      cmp rax, rdx
| 0x1408b7246      je 0x1408b7269
| // true: 0x1408b7269  false: 0x1408b7248
| 0x1408b7248      lea rcx, [rax + 0x30]
| // true: 0x1408b724c
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7261(x)
| 0x1408b724c      vmovups xmm0, xmmword [rcx + 0x1d0]                 ; 0x1408b7253
| 0x1408b7254      vmovdqu xmmword [rcx], xmm0
| 0x1408b7258      add rcx, rdi
| 0x1408b725b      add rax, rdi
| 0x1408b725e      cmp rax, rdx
| 0x1408b7261      jne 0x1408b724c
| // true: 0x1408b724c  false: 0x1408b7263
| 0x1408b7263      mov ecx, dword [rbx + 0x2b40]
| // true: 0x1408b7269
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b7246(x)
| 0x1408b7269      mov rdx, qword [rbx + 0x2b38]
| 0x1408b7270      mov eax, ecx
| 0x1408b7272      imul r8, rax, 0x3a0                                 ; 928
| 0x1408b7279      add r8, rdx
| 0x1408b727c      cmp rdx, r8
| 0x1408b727f      je 0x1408b73b3
| // true: 0x1408b73b3  false: 0x1408b7285
| 0x1408b7285      vmovss xmm7, dword [global.0x14164dcd0]             ; 0x1408b728c
| 0x1408b728d      vmovss xmm9, dword [global.0x14164eb94]             ; 0x1408b7294
| 0x1408b7295      lea rcx, [rdx + 0x210]
| // true: 0x1408b729c
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b73ad(x)
| 0x1408b729c      mov eax, dword [global.0x14175fba4]                 ; [0x14175fba4:4]=-1
| 0x1408b72a2      cmp dword [rcx + 0x16c], eax
| 0x1408b72a8      jne 0x1408b73a4
| // true: 0x1408b73a4  false: 0x1408b72ae
| 0x1408b72ae      mov eax, dword [rcx + 0x108]
| 0x1408b72b4      vsubss xmm0, xmm8, dword [rbx + rax*4 + 0x2950]
| 0x1408b72bd      vmulss xmm1, xmm0, dword [rbx + 0x2ad0]
| 0x1408b72c5      vcomiss xmm1, dword [global.0x14164e25c]
| 0x1408b72cd      ja 0x1408b73a4
| // true: 0x1408b73a4  false: 0x1408b72d3
| 0x1408b72d3      vcomiss xmm7, xmm1
| 0x1408b72d7      jbe 0x1408b7313
| // true: 0x1408b7313  false: 0x1408b72d9
| 0x1408b72d9      vmovups ymm0, ymmword [rcx - 0xd0]                  ; 0x1408b72e0
| 0x1408b72e1      vmovups xmm1, xmmword [rcx - 0xb0]                  ; 0x1408b72e8
| 0x1408b72e9      vmovups ymmword [rcx - 0x10], ymm0
| 0x1408b72ee      vmovups xmmword [rcx + 0x10], xmm1
| 0x1408b72f3      jmp 0x1408b73a4
| // true: 0x1408b73a4
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b6eb5(x)
| 0x1408b72f8      test al, al
| 0x1408b72fa      je 0x1408b71a0
| // true: 0x1408b71a0  false: 0x1408b7300
| 0x1408b7300      mov dl, r8b
| 0x1408b7303      mov rcx, rbx
| 0x1408b7306      call fcn.1408bad58
| 0x1408b730b      xor r9d, r9d
| 0x1408b730e      jmp 0x1408b71a0
| // true: 0x1408b71a0
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b72d7(x)
| 0x1408b7313      vmovups xmm2, xmmword [rcx - 0xd0]                  ; 0x1408b731a
| 0x1408b731b      vmulps xmm0, xmm2, xmmword [rcx - 0x10]
| 0x1408b7320      vsubss xmm3, xmm8, xmm1
| 0x1408b7324      vhaddps xmm1, xmm0, xmm0
| 0x1408b7328      vhaddps xmm0, xmm1, xmm1
| 0x1408b732c      vcmpless xmm1, xmm10, xmm0
| 0x1408b7331      vsubss xmm0, xmm8, xmm3
| 0x1408b7335      vmovaps xmm6, xmm3
| 0x1408b7339      vbroadcastss xmm6, xmm3
| 0x1408b733e      vmulps xmm5, xmm2, xmm6
| 0x1408b7342      vblendvps xmm2, xmm9, xmm8, xmm1
| 0x1408b7348      vmulss xmm1, xmm2, xmm0
| 0x1408b734c      vbroadcastss xmm1, xmm1
| 0x1408b7351      vfmadd231ps xmm5, xmm1, xmmword [rcx - 0x10]
| 0x1408b7357      vmulps xmm0, xmm5, xmm5
| 0x1408b735b      vhaddps xmm1, xmm0, xmm0
| 0x1408b735f      vhaddps xmm0, xmm1, xmm1
| 0x1408b7363      vsqrtps xmm1, xmm0
| 0x1408b7367      vdivps xmm2, xmm5, xmm1
| 0x1408b736b      vmovups xmmword [rcx - 0x10], xmm2
| 0x1408b7370      vmovups xmm3, xmmword [rcx]                         ; 0x1408b7373
| 0x1408b7374      vmovups xmm0, xmmword [rcx - 0xc0]                  ; 0x1408b737b
| 0x1408b737c      vsubps xmm1, xmm0, xmm3
| 0x1408b7380      vfmadd231ps xmm3, xmm1, xmm6
| 0x1408b7385      vmovups xmmword [rcx], xmm3
| 0x1408b7389      vmovups xmm2, xmmword [rcx + 0x10]                  ; 0x1408b738d
| 0x1408b738e      vmovups xmm0, xmmword [rcx - 0xb0]                  ; 0x1408b7395
| 0x1408b7396      vsubps xmm1, xmm0, xmm2
| 0x1408b739a      vfmadd231ps xmm2, xmm1, xmm6
| 0x1408b739f      vmovups xmmword [rcx + 0x10], xmm2
| // true: 0x1408b73a4
| ; CODE XREFS from fcn.1408b6e24 @ 0x1408b72a8(x), 0x1408b72cd(x), 0x1408b72f3(x)
| 0x1408b73a4      add rdx, rdi
| 0x1408b73a7      add rcx, rdi
| 0x1408b73aa      cmp rdx, r8
| 0x1408b73ad      jne 0x1408b729c
| // true: 0x1408b729c  false: 0x1408b73b3
| ; CODE XREF from fcn.1408b6e24 @ 0x1408b727f(x)
| 0x1408b73b3      mov qword [rbx + 0x3370], r9
| 0x1408b73ba      mov qword [rbx + 0x3378], r9
| 0x1408b73c1      mov qword [rbx + 0x3380], r9
| 0x1408b73c8      mov qword [rbx + 0x3388], r9
| 0x1408b73cf      vzeroupper
| 0x1408b73d2      vmovaps xmm6, xmmword [rsp + 0x70]
| 0x1408b73d8      lea r11, [var_80h]
| 0x1408b73e0      mov rbx, qword [r11 + 0x30]
| 0x1408b73e4      mov rsi, qword [r11 + 0x38]
| 0x1408b73e8      vmovaps xmm8, xmmword [r11 - 0x30]
| 0x1408b73ee      vmovaps xmm9, xmmword [r11 - 0x40]
| 0x1408b73f4      vmovaps xmm10, xmmword [r11 - 0x50]
| 0x1408b73fa      vmovaps xmm7, xmmword [rsp + 0x60]
| 0x1408b7400      mov rsp, r11
| 0x1408b7403      pop r15
| 0x1408b7405      pop r14
| 0x1408b7407      pop r13
| 0x1408b7409      pop r12
| 0x1408b740b      pop rdi
\ 0x1408b740c      ret

