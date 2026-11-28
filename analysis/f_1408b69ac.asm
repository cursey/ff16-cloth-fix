  ; CALL XREF from fcn.1408b6e24 @ 0x1408b70fb(x)
/ 1144: fcn.1408b69ac (int16_t arg_9ch, int64_t arg_a0h);
| `- args(sp[0x9c..0xa0]) vars(18:sp[0x38..0x1f8])
| 0x1408b69ac      mov rax, rsp
| 0x1408b69af      mov qword [rax + 0x18], rbx
| 0x1408b69b3      push rbp
| 0x1408b69b4      push rsi
| 0x1408b69b5      push rdi
| 0x1408b69b6      push r12
| 0x1408b69b8      push r13
| 0x1408b69ba      push r14
| 0x1408b69bc      push r15
| 0x1408b69be      lea rbp, [rax - 0x118]
| 0x1408b69c5      sub rsp, 0x1e0
| 0x1408b69cc      vmovaps xmmword [rax - 0x48], xmm6
| 0x1408b69d1      vmovaps xmmword [rax - 0x58], xmm7
| 0x1408b69d6      vmovaps xmmword [rax - 0x68], xmm8
| 0x1408b69db      mov rax, qword [global.0x14170f048]                 ; [0x14170f048:8]=0x2b992ddfa232 ; "2\xa2\xdf-\x99+"
| 0x1408b69e2      xor rax, rsp
| 0x1408b69e5      mov qword [arg_a0h], rax
| 0x1408b69ec      mov rdi, r9
| 0x1408b69ef      lea rax, [var_4ch]
| 0x1408b69f4      mov r12b, r8b
| 0x1408b69f7      mov qword [var_20h], rax
| 0x1408b69fc      lea r9, [var_50h]
| 0x1408b6a01      mov rbx, rcx
| 0x1408b6a04      lea r8, [var_48h]
| 0x1408b6a09      lea rdx, [var_40h]
| 0x1408b6a0e      vmovss dword [var_40h], xmm1
| 0x1408b6a14      call fcn.1408b6674
| 0x1408b6a19      mov rax, qword [rbx + 0x2b30]
| 0x1408b6a20      xor r13d, r13d
| 0x1408b6a23      cmp byte [rax], r13b
| 0x1408b6a26      je 0x1408b6c23
| // true: 0x1408b6c23  false: 0x1408b6a2c
| 0x1408b6a2c      vmovss xmm0, dword [rbx + 0x2ad8]                   ; 0x1408b6a33
| 0x1408b6a34      vmovss xmm6, dword [var_40h_2]                      ; 0x1408b6a39
| 0x1408b6a3a      vcomiss xmm6, xmm0
| 0x1408b6a3e      lea esi, [r13 + 1]
| 0x1408b6a42      jbe 0x1408b6a60
| // true: 0x1408b6a60  false: 0x1408b6a44
| 0x1408b6a44      vmovss xmm1, dword [rbx + 0x2ad4]                   ; 0x1408b6a4b
| 0x1408b6a4c      mov byte [rbx + 0x2b22], r13b
| 0x1408b6a53      vxorps xmm7, xmm7, xmm7
| 0x1408b6a57      vxorps xmm0, xmm0, xmm0
| 0x1408b6a5b      jmp 0x1408b6afe
| // true: 0x1408b6afe
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6a42(x)
| 0x1408b6a60      mov rcx, rax
| 0x1408b6a63      vmovaps xmm5, xmm0
| 0x1408b6a67      cmp byte [rbx + 0x2b22], r13b
| 0x1408b6a6e      je 0x1408b6ab1
| // true: 0x1408b6ab1  false: 0x1408b6a70
| 0x1408b6a70      vmovss xmm1, dword [global.0x14164dcd0]             ; 0x1408b6a77
| 0x1408b6a78      vcomiss xmm1, dword [rbx + 0x2ad0]
| 0x1408b6a80      jbe 0x1408b6ab1
| // true: 0x1408b6ab1  false: 0x1408b6a82
| 0x1408b6a82      vmovss xmm0, dword [rbx + 0x2ad4]                   ; 0x1408b6a89
| 0x1408b6a8a      vcomiss xmm0, xmm1
| 0x1408b6a8e      jb 0x1408b6ab1
| // true: 0x1408b6ab1  false: 0x1408b6a90
| 0x1408b6a90      mov dl, sil
| 0x1408b6a93      mov rcx, rbx
| 0x1408b6a96      call fcn.1408bad58
| 0x1408b6a9b      vmovss xmm5, dword [rbx + 0x2ad8]                   ; 0x1408b6aa2
| 0x1408b6aa3      mov rcx, qword [rbx + 0x2b30]
| 0x1408b6aaa      mov byte [rbx + 0x2b22], r13b
| // true: 0x1408b6ab1
| ; CODE XREFS from fcn.1408b69ac @ 0x1408b6a6e(x), 0x1408b6a80(x), 0x1408b6a8e(x)
| 0x1408b6ab1      vxorps xmm7, xmm7, xmm7
| 0x1408b6ab5      vucomiss xmm5, xmm7
| 0x1408b6ab9      mov rax, rcx
| 0x1408b6abc      jp 0x1408b6aca
| // true: 0x1408b6aca  false: 0x1408b6abe
| 0x1408b6abe      jne 0x1408b6aca
| // true: 0x1408b6aca  false: 0x1408b6ac0
| 0x1408b6ac0      vmovss xmm1, dword [rbx + 0x2ad0]                   ; 0x1408b6ac7
| 0x1408b6ac8      jmp 0x1408b6aea
| // true: 0x1408b6aea
| ; CODE XREFS from fcn.1408b69ac @ 0x1408b6abc(x), 0x1408b6abe(x)
| 0x1408b6aca      vmovss xmm4, dword [rbx + 0x2ad0]                   ; 0x1408b6ad1
| 0x1408b6ad2      vmovss xmm0, dword [rbx + 0x2ad4]                   ; 0x1408b6ad9
| 0x1408b6ada      vsubss xmm1, xmm0, xmm4
| 0x1408b6ade      vmulss xmm2, xmm1, xmm6
| 0x1408b6ae2      vdivss xmm3, xmm2, xmm5
| 0x1408b6ae6      vaddss xmm1, xmm3, xmm4
| // true: 0x1408b6aea
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6ac8(x)
| 0x1408b6aea      vmovss xmm0, dword [global.0x14164e26c]             ; 0x1408b6af1
| 0x1408b6af2      vminss xmm1, xmm0, xmm1
| 0x1408b6af6      vmaxss xmm1, xmm1, xmm7
| 0x1408b6afa      vsubss xmm0, xmm5, xmm6
| // true: 0x1408b6afe
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6a5b(x)
| 0x1408b6afe      vmovss dword [rbx + 0x2ad8], xmm0
| 0x1408b6b06      vmovss dword [rbx + 0x2ad0], xmm1
| 0x1408b6b0e      cmp byte [rax + 1], r13b
| 0x1408b6b12      je 0x1408b6c23
| // true: 0x1408b6c23  false: 0x1408b6b18
| 0x1408b6b18      vmovaps xmm1, xmm6
| 0x1408b6b1c      mov rcx, rbx
| 0x1408b6b1f      call fcn.1408b6498
| 0x1408b6b24      call fcn.1408bab1c
| 0x1408b6b29      mov rcx, rbx
| 0x1408b6b2c      call fcn.1408b81a0
| 0x1408b6b31      cmp byte [rbx + 0x2b21], r13b
| 0x1408b6b38      je 0x1408b6b42
| // true: 0x1408b6b42  false: 0x1408b6b3a
| 0x1408b6b3a      mov rcx, rbx
| 0x1408b6b3d      call fcn.1408b7dd4
| // true: 0x1408b6b42
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6b38(x)
| 0x1408b6b42      cmp byte [rbx + 0x900], r13b
| 0x1408b6b49      je 0x1408b6c23
| // true: 0x1408b6c23  false: 0x1408b6b4f
| 0x1408b6b4f      vmovss xmm8, dword [var_48h_2]                      ; 0x1408b6b54
| 0x1408b6b55      vmovss xmm2, dword [var_4ch_2]                      ; 0x1408b6b5a
| 0x1408b6b5b      vmovaps xmm3, xmm6
| 0x1408b6b5f      vmovss xmm6, dword [var_50h_2]                      ; 0x1408b6b64
| 0x1408b6b65      vmovaps xmm1, xmm6
| 0x1408b6b69      mov qword [var_28h], rdi
| 0x1408b6b6e      mov rcx, rbx
| 0x1408b6b71      vmovss dword [var_20h_2], xmm8
| 0x1408b6b77      call fcn.1408b8fa8
| 0x1408b6b7c      mov dil, byte [rbx + 0x2b28]
| 0x1408b6b83      mov r15d, dword [rbx + 0x8ec]
| 0x1408b6b8a      test dil, dil
| 0x1408b6b8d      je 0x1408b6b95
| // true: 0x1408b6b95  false: 0x1408b6b8f
| 0x1408b6b8f      mov dword [rbx + 0x8ec], esi
| // true: 0x1408b6b95
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6b8d(x)
| 0x1408b6b95      mov r14d, dword [rbx + 0x8f0]
| 0x1408b6b9c      test dil, dil
| 0x1408b6b9f      je 0x1408b6ba7
| // true: 0x1408b6ba7  false: 0x1408b6ba1
| 0x1408b6ba1      mov dword [rbx + 0x8f0], esi
| // true: 0x1408b6ba7
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6b9f(x)
| 0x1408b6ba7      mov esi, dword [rbx + 0x8f4]
| 0x1408b6bad      test dil, dil
| 0x1408b6bb0      je 0x1408b6bbc
| // true: 0x1408b6bbc  false: 0x1408b6bb2
| 0x1408b6bb2      mov dword [rbx + 0x8f4], 1
| // true: 0x1408b6bbc
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6bb0(x)
| 0x1408b6bbc      mov r8, qword [rbx + 0x2b30]
| 0x1408b6bc3      lea rax, [rbx + 0x3410]
| 0x1408b6bca      mov qword [var_bp_70h], rax
| 0x1408b6bce      lea rcx, [var_bp_70h]
| 0x1408b6bd2      lea rax, [rbx + 0x3450]
| 0x1408b6bd9      mov byte [var_30h], r12b
| 0x1408b6bde      mov qword [var_28h], rax
| 0x1408b6be3      mov rdx, rbx
| 0x1408b6be6      vmovaps xmm3, xmm8
| 0x1408b6beb      vmovss dword [var_20h_2], xmm6
| 0x1408b6bf1      vmovss dword [var_68h], xmm7
| 0x1408b6bf6      mov word [arg_9ch], r13w
| 0x1408b6bfe      call fcn.1408aa03c
| 0x1408b6c03      mov byte [rbx + 0x2b21], r13b
| 0x1408b6c0a      test dil, dil
| 0x1408b6c0d      je 0x1408b6c23
| // true: 0x1408b6c23  false: 0x1408b6c0f
| 0x1408b6c0f      mov dword [rbx + 0x8f4], esi
| 0x1408b6c15      mov dword [rbx + 0x8f0], r14d
| 0x1408b6c1c      mov dword [rbx + 0x8ec], r15d
| // true: 0x1408b6c23
| ; CODE XREFS from fcn.1408b69ac @ 0x1408b6a26(x), 0x1408b6b12(x), 0x1408b6b49(x), 0x1408b6c0d(x)
| 0x1408b6c23      mov rdi, qword [rbx + 0x2b38]
| 0x1408b6c2a      mov eax, dword [rbx + 0x2b40]
| 0x1408b6c30      imul rsi, rax, 0x3a0                                ; 928
| 0x1408b6c37      add rsi, rdi
| 0x1408b6c3a      cmp rdi, rsi
| 0x1408b6c3d      je 0x1408b6d66
| // true: 0x1408b6d66  false: 0x1408b6c43
| 0x1408b6c43      vmovss xmm6, dword [0x14164dc60]                    ; 0x1408b6c4a
| // true: 0x1408b6c4b
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6d60(x)
| 0x1408b6c4b      cmp byte [rdi + 0x383], r13b
| 0x1408b6c52      jne 0x1408b6d56
| // true: 0x1408b6d56  false: 0x1408b6c58
| 0x1408b6c58      mov eax, dword [rdi + 0x318]
| 0x1408b6c5e      cmp dword [rbx + rax*4 + 0x9d0], 2
| 0x1408b6c66      jl 0x1408b6d56
| // true: 0x1408b6d56  false: 0x1408b6c6c
| 0x1408b6c6c      mov rax, qword [rdi + 0x238]
| 0x1408b6c73      test rax, rax
| 0x1408b6c76      je 0x1408b6d37
| // true: 0x1408b6d37  false: 0x1408b6c7c
| 0x1408b6c7c      cmp byte [rdi + 0x382], r13b
| 0x1408b6c83      je 0x1408b6c9f
| // true: 0x1408b6c9f  false: 0x1408b6c85
| 0x1408b6c85      cmp byte [rax + 0x382], r13b
| 0x1408b6c8c      jne 0x1408b6d37
| // true: 0x1408b6d37  false: 0x1408b6c92
| 0x1408b6c92      cmp byte [rax + 0x380], r13b
| 0x1408b6c99      je 0x1408b6d37
| // true: 0x1408b6d37  false: 0x1408b6c9f
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6c83(x)
| 0x1408b6c9f      vmovups xmm0, xmmword [rax]                         ; 0x1408b6ca2
| 0x1408b6ca3      vmovups xmm4, xmmword [rdi]                         ; 0x1408b6ca6
| 0x1408b6ca7      vsubps xmm3, xmm0, xmm4
| 0x1408b6cab      vmulps xmm0, xmm3, xmm3
| 0x1408b6caf      vinsertps xmm1, xmm0, xmm0, 8
| 0x1408b6cb5      vhaddps xmm2, xmm1, xmm1
| 0x1408b6cb9      vhaddps xmm0, xmm2, xmm2
| 0x1408b6cbd      vcomiss xmm6, xmm0
| 0x1408b6cc1      jbe 0x1408b6cd7
| // true: 0x1408b6cd7  false: 0x1408b6cc3
| 0x1408b6cc3      mov rcx, qword [rax + 0x238]
| 0x1408b6cca      test rcx, rcx
| 0x1408b6ccd      je 0x1408b6cd7
| // true: 0x1408b6cd7  false: 0x1408b6ccf
| 0x1408b6ccf      vmovups xmm0, xmmword [rcx]                         ; 0x1408b6cd2
| 0x1408b6cd3      vsubps xmm3, xmm0, xmm4
| // true: 0x1408b6cd7
| ; CODE XREFS from fcn.1408b69ac @ 0x1408b6cc1(x), 0x1408b6ccd(x)
| 0x1408b6cd7      vmulps xmm0, xmm3, xmm3
| 0x1408b6cdb      vinsertps xmm1, xmm0, xmm0, 8
| 0x1408b6ce1      vhaddps xmm2, xmm1, xmm1
| 0x1408b6ce5      vmovups xmm1, xmmword [0x14164f340]                 ; 0x1408b6cec
| 0x1408b6ced      vhaddps xmm4, xmm2, xmm2
| 0x1408b6cf1      vsqrtps xmm0, xmm4
| 0x1408b6cf5      vdivps xmm3, xmm3, xmm0
| 0x1408b6cf9      vcmpleps xmm2, xmm1, xmm4
| 0x1408b6cfe      vandps xmm0, xmm3, xmm2
| 0x1408b6d02      vmovups xmmword [var_70h], xmm0
| 0x1408b6d08      vmovdqu xmmword [rax + 0x1b0], xmm0
| 0x1408b6d10      vmovups xmm0, xmmword [0x14164ef80]                 ; 0x1408b6d17
| 0x1408b6d18      lea r8, [var_60h]
| 0x1408b6d1d      lea rdx, [var_70h]
| 0x1408b6d22      lea rcx, [var_80h]
| 0x1408b6d26      vmovups xmmword [var_60h], xmm0
| 0x1408b6d2c      call fcn.1408a9618
| 0x1408b6d31      vmovups xmm0, xmmword [rax]                         ; 0x1408b6d34
| 0x1408b6d35      jmp 0x1408b6d51
| // true: 0x1408b6d51
| ; CODE XREFS from fcn.1408b69ac @ 0x1408b6c76(x), 0x1408b6c8c(x), 0x1408b6c99(x)
| 0x1408b6d37      cmp byte [rdi + 0x382], r13b
| 0x1408b6d3e      jne 0x1408b6d56
| // true: 0x1408b6d56  false: 0x1408b6d40
| 0x1408b6d40      mov rax, qword [rdi + 0x230]
| 0x1408b6d47      test rax, rax
| 0x1408b6d4a      je 0x1408b6d56
| // true: 0x1408b6d56  false: 0x1408b6d4c
| 0x1408b6d4c      vmovups xmm0, xmmword [rax + 0x20]                  ; 0x1408b6d50
| // true: 0x1408b6d51
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6d35(x)
| 0x1408b6d51      vmovdqu xmmword [rdi + 0x20], xmm0
| // true: 0x1408b6d56
| ; CODE XREFS from fcn.1408b69ac @ 0x1408b6c52(x), 0x1408b6c66(x), 0x1408b6d3e(x), 0x1408b6d4a(x)
| 0x1408b6d56      add rdi, 0x3a0                                      ; 928
| 0x1408b6d5d      cmp rdi, rsi
| 0x1408b6d60      jne 0x1408b6c4b
| // true: 0x1408b6c4b  false: 0x1408b6d66
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6c3d(x)
| 0x1408b6d66      mov rdi, qword [rbx + 0x3068]
| 0x1408b6d6d      mov eax, dword [rbx + 0x3070]
| 0x1408b6d73      lea rsi, [rdi + rax*4]
| 0x1408b6d77      jmp 0x1408b6dd3
| // true: 0x1408b6dd3
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6dd6(x)
| 0x1408b6d79      mov eax, dword [rdi]
| 0x1408b6d7b      imul rdx, rax, 0x3a0                                ; 928
| 0x1408b6d82      add rdx, qword [rbx + 0x2b38]
| 0x1408b6d89      mov eax, dword [rdx + 0x318]
| 0x1408b6d8f      cmp dword [rbx + rax*4 + 0x9d0], 2
| 0x1408b6d97      jl 0x1408b6dcf
| // true: 0x1408b6dcf  false: 0x1408b6d99
| 0x1408b6d99      cmp byte [rdx + 0x383], r13b
| 0x1408b6da0      jne 0x1408b6dcf
| // true: 0x1408b6dcf  false: 0x1408b6da2
| 0x1408b6da2      mov rax, qword [rdx + 0x238]
| 0x1408b6da9      test rax, rax
| 0x1408b6dac      je 0x1408b6db7
| // true: 0x1408b6db7  false: 0x1408b6dae
| 0x1408b6dae      cmp byte [rax + 0x382], r13b
| 0x1408b6db5      jmp 0x1408b6dbe
| // true: 0x1408b6dbe
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6dac(x)
| 0x1408b6db7      cmp byte [rdx + 0x382], r13b
| // true: 0x1408b6dbe
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6db5(x)
| 0x1408b6dbe      jne 0x1408b6dcf
| // true: 0x1408b6dcf  false: 0x1408b6dc0
| 0x1408b6dc0      lea r8, [rdx + 0x180]
| 0x1408b6dc7      mov rcx, rbx
| 0x1408b6dca      call fcn.1408b9e04
| // true: 0x1408b6dcf
| ; CODE XREFS from fcn.1408b69ac @ 0x1408b6d97(x), 0x1408b6da0(x), 0x1408b6dbe(x)
| 0x1408b6dcf      add rdi, 4
| // true: 0x1408b6dd3
| ; CODE XREF from fcn.1408b69ac @ 0x1408b6d77(x)
| 0x1408b6dd3      cmp rdi, rsi
| 0x1408b6dd6      jne 0x1408b6d79
| // true: 0x1408b6d79  false: 0x1408b6dd8
| 0x1408b6dd8      mov rcx, rbx
| 0x1408b6ddb      call fcn.1408ba318
| 0x1408b6de0      mov rcx, rbx
| 0x1408b6de3      call fcn.1408b9cf4
| 0x1408b6de8      mov rcx, qword [arg_a0h]
| 0x1408b6def      xor rcx, rsp
| 0x1408b6df2      call fcn.140c4ca80
| 0x1408b6df7      lea r11, [var_1e0h]
| 0x1408b6dff      mov rbx, qword [r11 + 0x50]
| 0x1408b6e03      vmovaps xmm6, xmmword [r11 - 0x10]
| 0x1408b6e09      vmovaps xmm7, xmmword [r11 - 0x20]
| 0x1408b6e0f      vmovaps xmm8, xmmword [r11 - 0x30]
| 0x1408b6e15      mov rsp, r11
| 0x1408b6e18      pop r15
| 0x1408b6e1a      pop r14
| 0x1408b6e1c      pop r13
| 0x1408b6e1e      pop r12
| 0x1408b6e20      pop rdi
| 0x1408b6e21      pop rsi
| 0x1408b6e22      pop rbp
\ 0x1408b6e23      ret

