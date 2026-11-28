  ; CALL XREF from fcn.1408b69ac @ 0x1408b6bfe(x)
/ 2697: fcn.1408aa03c (int32_t arg_f0h, int64_t arg_f8h, int8_t arg_100h);
| `- args(sp[0xf0..0x100]) vars(22:sp[0x20..0x170])
| 0x1408aa03c      mov rax, rsp
| 0x1408aa03f      mov qword [rax + 0x18], rbx
| 0x1408aa043      push rbp
| 0x1408aa044      push rsi
| 0x1408aa045      push rdi
| 0x1408aa046      push r12
| 0x1408aa048      push r13
| 0x1408aa04a      push r14
| 0x1408aa04c      push r15
| 0x1408aa04e      lea rbp, [rax - 0xc8]
| 0x1408aa055      sub rsp, 0x190
| 0x1408aa05c      vmovaps xmmword [rax - 0x48], xmm6
| 0x1408aa061      vmovaps xmmword [rax - 0x58], xmm7
| 0x1408aa066      vmovaps xmmword [rax - 0x68], xmm8
| 0x1408aa06b      vmovaps xmmword [rax - 0x78], xmm9
| 0x1408aa070      vmovaps xmmword [rax - 0x88], xmm10
| 0x1408aa078      vmovaps xmmword [rax - 0x98], xmm11
| 0x1408aa080      vmovaps xmmword [rax - 0xa8], xmm12
| 0x1408aa088      vmovaps xmmword [rax - 0xb8], xmm13
| 0x1408aa090      vmovaps xmmword [rax - 0xc8], xmm14
| 0x1408aa098      vmovaps xmmword [rax - 0xd8], xmm15
| 0x1408aa0a0      mov rax, qword [global.0x14170f048]                 ; [0x14170f048:8]=0x2b992ddfa232 ; "2\xa2\xdf-\x99+"
| 0x1408aa0a7      xor rax, rsp
| 0x1408aa0aa      mov qword [var_20h], rax
| 0x1408aa0ae      vmovss xmm0, dword [global.0x14164dc64]             ; 0x1408aa0b5
| 0x1408aa0b6      vcomiss xmm0, xmm3
| 0x1408aa0ba      vmovaps xmm13, xmm3
| 0x1408aa0be      mov r14, r8
| 0x1408aa0c1      mov qword [var_58h], rcx
| 0x1408aa0c6      mov rbx, rdx
| 0x1408aa0c9      mov r13, rcx
| 0x1408aa0cc      ja 0x1408aaa5c
| // true: 0x1408aaa5c  false: 0x1408aa0d2
| 0x1408aa0d2      mov rcx, qword [rdx + 0x32d8]
| 0x1408aa0d9      lea rdi, [rdx + 0x8e0]
| 0x1408aa0e0      vmovss xmm15, dword [global.0x14164e26c]            ; 0x1408aa0e7
| 0x1408aa0e8      lea rsi, [rdx + 0x60]
| 0x1408aa0ec      lea r12, [rdx + 0x90]
| 0x1408aa0f3      mov rax, qword [rcx]
| 0x1408aa0f6      lea r15, [rdx + 0x2b38]
| 0x1408aa0fd      lea rdx, [var_50h]
| 0x1408aa101      vdivss xmm8, xmm15, xmm3
| 0x1408aa105      call qword [rax + 0x28]                             ; 40
| 0x1408aa108      vmovups xmm2, xmmword [rsi]                         ; 0x1408aa10b
| 0x1408aa10c      mov rcx, qword [rbx + 0x32d8]
| 0x1408aa113      lea rdx, [var_60h]
| 0x1408aa117      vpermilps xmm4, xmm2, 0xc9
| 0x1408aa11d      vmovups xmm0, xmmword [rax]                         ; 0x1408aa120
| 0x1408aa121      vmulps xmm6, xmm0, xmmword [rsi + 0x20]
| 0x1408aa126      vpermilps xmm5, xmm2, 0xd2
| 0x1408aa12c      vpermilps xmm0, xmm6, 0xd2
| 0x1408aa132      vmulps xmm3, xmm0, xmm4
| 0x1408aa136      vpermilps xmm0, xmm2, 0xff
| 0x1408aa13c      vpermilps xmm1, xmm6, 0xc9
| 0x1408aa142      vfmsub231ps xmm3, xmm1, xmm5
| 0x1408aa147      vfnmadd231ps xmm3, xmm0, xmm6
| 0x1408aa14c      vpermilps xmm0, xmm3, 0xd2
| 0x1408aa152      vmulps xmm2, xmm0, xmm4
| 0x1408aa156      vpermilps xmm1, xmm3, 0xc9
| 0x1408aa15c      vfmsub231ps xmm2, xmm1, xmm5
| 0x1408aa161      vbroadcastss xmm1, dword [rdi + 0xf04]
| 0x1408aa16a      vaddps xmm0, xmm2, xmm2
| 0x1408aa16e      vaddps xmm2, xmm0, xmm6
| 0x1408aa172      vmulps xmm0, xmm2, xmm1
| 0x1408aa176      vxorps xmm10, xmm10, xmm10
| 0x1408aa17b      vmovups xmmword [var_30h], xmm10
| 0x1408aa180      mov rax, qword [rcx]
| 0x1408aa183      vmovups xmmword [var_50h], xmm0
| 0x1408aa188      call qword [rax + 0x20]                             ; 32
| 0x1408aa18b      mov rcx, qword [rbx + 0x32d8]
| 0x1408aa192      lea r8, [var_40h]
| 0x1408aa196      lea rdx, [var_30h]
| 0x1408aa19a      vsubps xmm0, xmm10, xmmword [rax]
| 0x1408aa19e      vmovups xmmword [var_40h], xmm0
| 0x1408aa1a3      mov rax, qword [rcx]
| 0x1408aa1a6      call qword [rax + reloc.WS2_32.dll_recv]            ; 0x10
| 0x1408aa1a9      mov dl, byte [rbx + 0x2b23]
| 0x1408aa1af      mov byte [var_sp_50h], dl
| 0x1408aa1b3      mov byte [var_51h], al
| 0x1408aa1b7      test al, al
| 0x1408aa1b9      je 0x1408aa266
| // true: 0x1408aa266  false: 0x1408aa1bf
| 0x1408aa1bf      vmovups xmm0, xmmword [var_30h]                     ; 0x1408aa1c3
| 0x1408aa1c4      vmulps xmm4, xmm0, xmmword [rsi + 0x20]
| 0x1408aa1c9      vmovups xmm0, xmmword [rsi]                         ; 0x1408aa1cc
| 0x1408aa1cd      vpermilps xmm7, xmm0, 0xd2
| 0x1408aa1d3      vpermilps xmm6, xmm0, 0xc9
| 0x1408aa1d9      vpermilps xmm5, xmm0, 0xff
| 0x1408aa1df      vpermilps xmm0, xmm4, 0xd2
| 0x1408aa1e5      vmulps xmm3, xmm0, xmm6
| 0x1408aa1e9      vpermilps xmm1, xmm4, 0xc9
| 0x1408aa1ef      vfmsub231ps xmm3, xmm1, xmm7
| 0x1408aa1f4      vfnmadd231ps xmm3, xmm5, xmm4
| 0x1408aa1f9      vpermilps xmm0, xmm3, 0xd2
| 0x1408aa1ff      vmulps xmm2, xmm0, xmm6
| 0x1408aa203      vpermilps xmm1, xmm3, 0xc9
| 0x1408aa209      vfmsub231ps xmm2, xmm1, xmm7
| 0x1408aa20e      vaddps xmm0, xmm2, xmm2
| 0x1408aa212      vaddps xmm1, xmm0, xmm4
| 0x1408aa216      vmovups xmm4, xmmword [var_40h]                     ; 0x1408aa21a
| 0x1408aa21b      vaddps xmm2, xmm1, xmmword [rsi + 0x10]
| 0x1408aa220      vpermilps xmm0, xmm4, 0xd2
| 0x1408aa226      vmulps xmm3, xmm0, xmm6
| 0x1408aa22a      vpermilps xmm1, xmm4, 0xc9
| 0x1408aa230      vfmsub231ps xmm3, xmm1, xmm7
| 0x1408aa235      vfnmadd231ps xmm3, xmm5, xmm4
| 0x1408aa23a      vpermilps xmm0, xmm3, 0xd2
| 0x1408aa240      vmovups xmmword [var_30h], xmm2
| 0x1408aa245      vmulps xmm2, xmm0, xmm6
| 0x1408aa249      vpermilps xmm1, xmm3, 0xc9
| 0x1408aa24f      vfmsub231ps xmm2, xmm1, xmm7
| 0x1408aa254      vaddps xmm0, xmm2, xmm2
| 0x1408aa258      vaddps xmm1, xmm0, xmm4
| 0x1408aa25c      vmovups xmmword [var_40h], xmm1
| 0x1408aa261      mov byte [var_sp_50h], 1
| // true: 0x1408aa266
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa1b9(x)
| 0x1408aa266      mov rax, qword [arg_f8h]
| 0x1408aa26d      mov cl, byte [arg_100h]
| 0x1408aa273      mov qword [var_80h], rax
| 0x1408aa277      lea rax, [rbx + 0x32a0]
| 0x1408aa27e      mov qword [var_78h], rax
| 0x1408aa282      mov al, cl
| 0x1408aa284      xor al, 1
| 0x1408aa286      mov qword [var_sp_78h], r12
| 0x1408aa28b      xor r12d, r12d
| 0x1408aa28e      mov qword [var_70h], rsi
| 0x1408aa293      mov byte [var_bp_70h], al
| 0x1408aa296      vmovups xmmword [var_sp_60h], xmm10
| 0x1408aa29c      test cl, cl
| 0x1408aa29e      jne 0x1408aa2bc
| // true: 0x1408aa2bc  false: 0x1408aa2a0
| 0x1408aa2a0      lea r8, [rbx + 0x10]
| 0x1408aa2a4      lea rdx, [var_60h]
| 0x1408aa2a8      lea rcx, [var_sp_60h]
| 0x1408aa2ad      call fcn.1408a74a4
| 0x1408aa2b2      vmovups xmm0, xmmword [rax]                         ; 0x1408aa2b5
| 0x1408aa2b6      vmovdqu xmmword [var_sp_60h], xmm0
| // true: 0x1408aa2bc
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa29e(x)
| 0x1408aa2bc      vdivss xmm0, xmm15, dword [r14 + 0x10]
| 0x1408aa2c2      lea rax, [var_sp_60h]
| 0x1408aa2c7      mov r9, rdi
| 0x1408aa2ca      mov qword [var_sp_40h], rax
| 0x1408aa2cf      mov r8, r15
| 0x1408aa2d2      lea rax, [var_50h]
| 0x1408aa2d6      mov rdx, rbx
| 0x1408aa2d9      mov qword [var_38h], rax
| 0x1408aa2de      vmovss dword [var_sp_30h], xmm8
| 0x1408aa2e4      vmovss dword [var_28h], xmm13
| 0x1408aa2ea      vmovss dword [var_sp_20h], xmm0
| 0x1408aa2f0      call fcn.1408ab63c
| 0x1408aa2f5      cmp byte [var_sp_50h], r12b
| 0x1408aa2fa      je 0x1408aa329
| // true: 0x1408aa329  false: 0x1408aa2fc
| 0x1408aa2fc      cmp byte [rdi + 0x21], r12b
| 0x1408aa300      je 0x1408aa329
| // true: 0x1408aa329  false: 0x1408aa302
| 0x1408aa302      mov r9b, byte [var_51h]
| 0x1408aa307      lea rax, [var_40h]
| 0x1408aa30b      mov qword [var_sp_30h], rdi
| 0x1408aa310      mov r8, r15
| 0x1408aa313      mov qword [var_28h], rax
| 0x1408aa318      mov rdx, rbx
| 0x1408aa31b      lea rax, [var_30h]
| 0x1408aa31f      mov qword [var_sp_20h], rax
| 0x1408aa324      call fcn.1408ac39c
| // true: 0x1408aa329
| ; CODE XREFS from fcn.1408aa03c @ 0x1408aa2fa(x), 0x1408aa300(x)
| 0x1408aa329      vmovss xmm14, dword [arg_f0h]                       ; 0x1408aa330
| 0x1408aa331      vmovaps xmm3, xmm14
| 0x1408aa336      vmovss dword [var_28h], xmm8
| 0x1408aa33c      mov r8, rdi
| 0x1408aa33f      mov rdx, r15
| 0x1408aa342      mov rcx, r13
| 0x1408aa345      vmovss dword [var_sp_20h], xmm13
| 0x1408aa34b      call fcn.1408aaed8
| 0x1408aa350      mov eax, dword [rbx + 0x2b80]
| 0x1408aa356      mov rsi, qword [rbx + 0x2b78]
| 0x1408aa35d      vmovss xmm6, dword [rdi + 0xf74]                    ; 0x1408aa364
| 0x1408aa365      imul r14, rax, 0x68                                 ; 104
| 0x1408aa369      add r14, rsi
| 0x1408aa36c      jmp 0x1408aa37e
| // true: 0x1408aa37e
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa381(x)
| 0x1408aa36e      vmovaps xmm2, xmm6
| 0x1408aa372      mov rcx, rsi
| 0x1408aa375      call fcn.1408afc6c
| 0x1408aa37a      add rsi, 0x68                                       ; 104
| // true: 0x1408aa37e
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa36c(x)
| 0x1408aa37e      cmp rsi, r14
| 0x1408aa381      jne 0x1408aa36e
| // true: 0x1408aa36e  false: 0x1408aa383
| 0x1408aa383      mov r14d, 0x3a0                                     ; 928
| 0x1408aa389      mov dword [var_54h], r12d
| 0x1408aa38e      cmp dword [rdi + 0xc], r12d
| 0x1408aa392      jbe 0x1408aa52b
| // true: 0x1408aa52b  false: 0x1408aa398
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa525(x)
| 0x1408aa398      mov esi, r12d
| 0x1408aa39b      cmp dword [rdi + 0x10], r12d
| 0x1408aa39f      jbe 0x1408aa47a
| // true: 0x1408aa47a  false: 0x1408aa3a5
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa474(x)
| 0x1408aa3a5      mov rcx, qword [r15]
| 0x1408aa3a8      mov eax, dword [rbx + 0x2b40]
| 0x1408aa3ae      imul rdx, rax, 0x3a0                                ; 928
| 0x1408aa3b5      add rdx, rcx
| 0x1408aa3b8      cmp rcx, rdx
| 0x1408aa3bb      je 0x1408aa3df
| // true: 0x1408aa3df  false: 0x1408aa3bd
| 0x1408aa3bd      lea rax, [rcx + 0x100]
| // true: 0x1408aa3c4
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa3dd(x)
| 0x1408aa3c4      mov dword [rax + 0x140], r12d
| 0x1408aa3cb      add rcx, r14
| 0x1408aa3ce      vmovdqu xmmword [rax], xmm10
| 0x1408aa3d2      vmovdqu xmmword [rax - 0x10], xmm10
| 0x1408aa3d7      add rax, r14
| 0x1408aa3da      cmp rcx, rdx
| 0x1408aa3dd      jne 0x1408aa3c4
| // true: 0x1408aa3c4  false: 0x1408aa3df
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa3bb(x)
| 0x1408aa3df      vmovaps xmm3, xmm14
| 0x1408aa3e4      mov r8, rdi
| 0x1408aa3e7      mov rdx, r15
| 0x1408aa3ea      mov rcx, r13
| 0x1408aa3ed      call fcn.1408aac98
| 0x1408aa3f2      mov eax, dword [rbx + 0x2b40]
| 0x1408aa3f8      mov rcx, qword [r15]
| 0x1408aa3fb      imul rdx, rax, 0x3a0                                ; 928
| 0x1408aa402      add rdx, rcx
| 0x1408aa405      jmp 0x1408aa46a
| // true: 0x1408aa46a
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa46d(x)
| 0x1408aa407      cmp byte [rcx + 0x382], r12b
| 0x1408aa40e      jne 0x1408aa467
| // true: 0x1408aa467  false: 0x1408aa410
| 0x1408aa410      mov eax, dword [rcx + 0x318]
| 0x1408aa416      cmp dword [rdi + rax*4 + 0xf0], 2
| 0x1408aa41e      jl 0x1408aa467
| // true: 0x1408aa467  false: 0x1408aa420
| 0x1408aa420      mov eax, dword [rcx + 0x240]
| 0x1408aa426      test eax, eax
| 0x1408aa428      jle 0x1408aa467
| // true: 0x1408aa467  false: 0x1408aa42a
| 0x1408aa42a      vmovups xmm0, xmmword [rcx + 0x100]                 ; 0x1408aa431
| 0x1408aa432      vxorps xmm3, xmm3, xmm3
| 0x1408aa436      vcvtsi2ss xmm3, xmm3, eax
| 0x1408aa43a      vbroadcastss xmm3, xmm3
| 0x1408aa43f      vdivps xmm1, xmm0, xmm3
| 0x1408aa443      vaddps xmm2, xmm1, xmmword [rcx]
| 0x1408aa447      vmovups xmmword [rcx], xmm2
| 0x1408aa44b      vmovups xmm0, xmmword [rcx + 0xf0]                  ; 0x1408aa452
| 0x1408aa453      vdivps xmm1, xmm0, xmm3
| 0x1408aa457      vaddps xmm2, xmm1, xmmword [rcx + 0x90]
| 0x1408aa45f      vmovups xmmword [rcx + 0x90], xmm2
| // true: 0x1408aa467
| ; CODE XREFS from fcn.1408aa03c @ 0x1408aa40e(x), 0x1408aa41e(x), 0x1408aa428(x)
| 0x1408aa467      add rcx, r14
| // true: 0x1408aa46a
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa405(x)
| 0x1408aa46a      cmp rcx, rdx
| 0x1408aa46d      jne 0x1408aa407
| // true: 0x1408aa407  false: 0x1408aa46f
| 0x1408aa46f      inc esi
| 0x1408aa471      cmp esi, dword [rdi + 0x10]
| 0x1408aa474      jb 0x1408aa3a5
| // true: 0x1408aa3a5  false: 0x1408aa47a
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa39f(x)
| 0x1408aa47a      mov rsi, qword [rbx + 0x3068]
| 0x1408aa481      mov eax, dword [rbx + 0x3070]
| 0x1408aa487      lea r13, [rsi + rax*4]
| 0x1408aa48b      cmp rsi, r13
| 0x1408aa48e      je 0x1408aa4f4
| // true: 0x1408aa4f4  false: 0x1408aa490
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa4ec(x)
| 0x1408aa490      mov eax, dword [rsi]
| 0x1408aa492      imul r14, rax, 0x3a0                                ; 928
| 0x1408aa499      add r14, qword [r15]
| 0x1408aa49c      cmp qword [r14 + 0x288], r12
| 0x1408aa4a3      jne 0x1408aa4e5
| // true: 0x1408aa4e5  false: 0x1408aa4a5
| 0x1408aa4a5      cmp dword [r14 + 0x244], 0
| 0x1408aa4ad      jbe 0x1408aa4e2
| // true: 0x1408aa4e2  false: 0x1408aa4af
| 0x1408aa4af      mov r15, qword [var_58h_2]
| // true: 0x1408aa4b4
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa4d9(x)
| 0x1408aa4b4      mov r8d, r12d
| 0x1408aa4b7      mov r9, rdi
| 0x1408aa4ba      vmovaps xmm1, xmm14
| 0x1408aa4bf      mov rcx, r15
| 0x1408aa4c2      mov r8, qword [r14 + r8*8 + 0x248]
| 0x1408aa4ca      call fcn.1408ad448
| 0x1408aa4cf      inc r12d
| 0x1408aa4d2      cmp r12d, dword [r14 + 0x244]
| 0x1408aa4d9      jb 0x1408aa4b4
| // true: 0x1408aa4b4  false: 0x1408aa4db
| 0x1408aa4db      lea r15, [rbx + 0x2b38]
| // true: 0x1408aa4e2
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa4ad(x)
| 0x1408aa4e2      xor r12d, r12d
| // true: 0x1408aa4e5
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa4a3(x)
| 0x1408aa4e5      add rsi, 4
| 0x1408aa4e9      cmp rsi, r13
| 0x1408aa4ec      jne 0x1408aa490
| // true: 0x1408aa490  false: 0x1408aa4ee
| 0x1408aa4ee      mov r14d, 0x3a0                                     ; 928
| // true: 0x1408aa4f4
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa48e(x)
| 0x1408aa4f4      mov r13, qword [var_58h_2]
| 0x1408aa4f9      mov r8, rdi
| 0x1408aa4fc      mov rcx, r13
| 0x1408aa4ff      mov rdx, r15
| 0x1408aa502      vmovss dword [var_28h], xmm8
| 0x1408aa508      vmovaps xmm3, xmm14
| 0x1408aa50d      vmovss dword [var_sp_20h], xmm13
| 0x1408aa513      call fcn.1408aaed8
| 0x1408aa518      mov eax, dword [var_54h]
| 0x1408aa51c      inc eax
| 0x1408aa51e      mov dword [var_54h], eax
| 0x1408aa522      cmp eax, dword [rdi + 0xc]
| 0x1408aa525      jb 0x1408aa398
| // true: 0x1408aa398  false: 0x1408aa52b
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa392(x)
| 0x1408aa52b      mov rsi, qword [r15]
| 0x1408aa52e      mov eax, dword [rbx + 0x2b40]
| 0x1408aa534      vmovss xmm11, dword [rdi + 0xf5c]                   ; 0x1408aa53b
| 0x1408aa53c      vmovss xmm12, dword [rdi + 0xf60]                   ; 0x1408aa543
| 0x1408aa544      imul r14, rax, 0x3a0                                ; 928
| 0x1408aa54b      add r14, rsi
| 0x1408aa54e      cmp rsi, r14
| 0x1408aa551      je 0x1408aa65a
| // true: 0x1408aa65a  false: 0x1408aa557
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa64f(x)
| 0x1408aa557      mov r8, qword [rsi + 0x290]
| 0x1408aa55e      test r8, r8
| 0x1408aa561      je 0x1408aa645
| // true: 0x1408aa645  false: 0x1408aa567
| 0x1408aa567      cmp qword [r15], r12
| 0x1408aa56a      je 0x1408aa645
| // true: 0x1408aa645  false: 0x1408aa570
| 0x1408aa570      mov rcx, r8
| 0x1408aa573      movabs rax, 0x469ee58469ee5847
| 0x1408aa57d      sub rcx, qword [r15]
| 0x1408aa580      imul rcx
| 0x1408aa583      sar rdx, 8
| 0x1408aa587      mov rax, rdx
| 0x1408aa58a      shr rax, 0x3f
| 0x1408aa58e      add rdx, rax
| 0x1408aa591      mov eax, dword [rbx + 0x2b40]
| 0x1408aa597      cmp rdx, rax
| 0x1408aa59a      jae 0x1408aa645
| // true: 0x1408aa645  false: 0x1408aa5a0
| 0x1408aa5a0      vmulss xmm9, xmm11, dword [rsi + 0x29c]
| 0x1408aa5a8      vmulss xmm10, xmm12, dword [rsi + 0x2a0]
| 0x1408aa5b0      vmovss xmm7, dword [rsi + 0x298]                    ; 0x1408aa5b7
| 0x1408aa5b8      cmp byte [rsi + 0x382], r12b
| 0x1408aa5bf      jne 0x1408aa645
| // true: 0x1408aa645  false: 0x1408aa5c5
| 0x1408aa5c5      vmovups xmm0, xmmword [rsi]                         ; 0x1408aa5c8
| 0x1408aa5c9      vsubps xmm8, xmm0, xmmword [r8]
| 0x1408aa5ce      vmulps xmm0, xmm8, xmm8
| 0x1408aa5d3      vinsertps xmm1, xmm0, xmm0, 8
| 0x1408aa5d9      vhaddps xmm2, xmm1, xmm1
| 0x1408aa5dd      vhaddps xmm0, xmm2, xmm2
| 0x1408aa5e1      vmulss xmm1, xmm7, xmm7
| 0x1408aa5e5      vcomiss xmm0, xmm1
| 0x1408aa5e9      jbe 0x1408aa645
| // true: 0x1408aa645  false: 0x1408aa5eb
| 0x1408aa5eb      call fcn.14120faa4
| 0x1408aa5f0      vmovaps xmm2, xmm14
| 0x1408aa5f5      vmovaps xmm1, xmm9
| 0x1408aa5fa      mov rcx, r13
| 0x1408aa5fd      vmovaps xmm6, xmm0
| 0x1408aa601      call fcn.1408a96b4
| 0x1408aa606      vsubss xmm1, xmm6, xmm7
| 0x1408aa60a      vmulss xmm3, xmm0, xmm1
| 0x1408aa60e      vmovups xmm1, xmmword [rsi]                         ; 0x1408aa611
| 0x1408aa612      vmovaps xmm2, xmm6
| 0x1408aa616      vbroadcastss xmm2, xmm6
| 0x1408aa61b      vdivps xmm0, xmm8, xmm2
| 0x1408aa61f      vbroadcastss xmm3, xmm3
| 0x1408aa624      vmulps xmm4, xmm3, xmm0
| 0x1408aa628      vsubps xmm0, xmm1, xmm4
| 0x1408aa62c      vmovups xmmword [rsi], xmm0
| 0x1408aa630      vmovaps xmm1, xmm10
| 0x1408aa635      vbroadcastss xmm1, xmm1
| 0x1408aa63a      vfnmadd213ps xmm1, xmm4, xmmword [rsi + 0x10]
| 0x1408aa640      vmovups xmmword [rsi + 0x10], xmm1
| // true: 0x1408aa645
| ; CODE XREFS from fcn.1408aa03c @ 0x1408aa561(x), 0x1408aa56a(x), 0x1408aa59a(x), 0x1408aa5bf(x), 0x1408aa5e9(x)
| 0x1408aa645      add rsi, 0x3a0                                      ; 928
| 0x1408aa64c      cmp rsi, r14
| 0x1408aa64f      jne 0x1408aa557
| // true: 0x1408aa557  false: 0x1408aa655
| 0x1408aa655      vxorps xmm10, xmm10, xmm10
| // true: 0x1408aa65a
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa551(x)
| 0x1408aa65a      mov r8, qword [rbx + 0x30c8]
| 0x1408aa661      mov eax, dword [rbx + 0x30d0]
| 0x1408aa667      vmovss xmm9, dword [rdi + 0xf48]                    ; 0x1408aa66e
| 0x1408aa66f      lea rdx, [rax + rax*2]
| 0x1408aa673      shl rdx, 4
| 0x1408aa677      add rdx, r8
| 0x1408aa67a      cmp r8, rdx
| 0x1408aa67d      je 0x1408aa72e
| // true: 0x1408aa72e  false: 0x1408aa683
| 0x1408aa683      vmovaps xmm7, xmm13
| 0x1408aa688      vbroadcastss xmm7, xmm7
| 0x1408aa68d      vxorps xmm8, xmm8, xmm8
| // true: 0x1408aa692
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa728(x)
| 0x1408aa692      mov rax, qword [r8 + 0x10]
| 0x1408aa696      mov rcx, qword [r8 + 0x18]
| 0x1408aa69a      vmovups xmm0, xmmword [rax + 0x70]                  ; 0x1408aa69e
| 0x1408aa69f      vsubps xmm6, xmm0, xmmword [rax + 0x80]
| 0x1408aa6a7      vmovups xmm0, xmmword [rcx]                         ; 0x1408aa6aa
| 0x1408aa6ab      vmovups xmm5, xmmword [rax]                         ; 0x1408aa6ae
| 0x1408aa6af      vsubps xmm3, xmm0, xmm5
| 0x1408aa6b3      vmulps xmm1, xmm3, xmm3
| 0x1408aa6b7      vinsertps xmm0, xmm1, xmm1, 8
| 0x1408aa6bd      vhaddps xmm2, xmm0, xmm0
| 0x1408aa6c1      vsubps xmm0, xmm5, xmmword [rax + 0x10]
| 0x1408aa6c6      vmulps xmm1, xmm0, xmm3
| 0x1408aa6ca      vhaddps xmm4, xmm2, xmm2
| 0x1408aa6ce      vinsertps xmm2, xmm1, xmm1, 8
| 0x1408aa6d4      vhaddps xmm0, xmm2, xmm2
| 0x1408aa6d8      vhaddps xmm3, xmm0, xmm0
| 0x1408aa6dc      vcmpltss xmm0, xmm8, xmm3
| 0x1408aa6e1      vsqrtss xmm4, xmm4, xmm4
| 0x1408aa6e5      vdivss xmm1, xmm4, dword [r8 + 0x24]
| 0x1408aa6eb      vminss xmm2, xmm15, xmm1
| 0x1408aa6ef      vmulss xmm1, xmm9, dword [r8 + 0x20]
| 0x1408aa6f5      vblendvps xmm2, xmm2, xmm8, xmm0
| 0x1408aa6fb      vxorps xmm0, xmm2, xmmword [global.0x14164f8c0]
| 0x1408aa703      vmulss xmm2, xmm1, xmm0
| 0x1408aa707      vbroadcastss xmm2, xmm2
| 0x1408aa70c      vmulps xmm1, xmm2, xmm6
| 0x1408aa710      vmulps xmm0, xmm1, xmm7
| 0x1408aa714      vmovups xmmword [r8], xmm0
| 0x1408aa719      vaddps xmm0, xmm0, xmmword [rcx]
| 0x1408aa71d      add r8, 0x30                                        ; 48
| 0x1408aa721      vmovups xmmword [rcx], xmm0
| 0x1408aa725      cmp r8, rdx
| 0x1408aa728      jne 0x1408aa692
| // true: 0x1408aa692  false: 0x1408aa72e
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa67d(x)
| 0x1408aa72e      xor r13d, r13d
| 0x1408aa731      mov dword [var_54h], r12d
| 0x1408aa736      cmp dword [rdi + 0x14], r13d
| 0x1408aa73a      jbe 0x1408aa93f
| // true: 0x1408aa93f  false: 0x1408aa740
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa939(x)
| 0x1408aa740      mov r13, qword [rbx + 0x32e0]
| 0x1408aa747      mov eax, dword [rbx + 0x32e8]
| 0x1408aa74d      lea rax, [rax*8]
| 0x1408aa755      add rax, r13
| 0x1408aa758      cmp r13, rax
| 0x1408aa75b      je 0x1408aa854
| // true: 0x1408aa854  false: 0x1408aa761
| 0x1408aa761      mov r15, rax
| // true: 0x1408aa764
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa842(x)
| 0x1408aa764      mov eax, dword [rbx + 0x2c00]
| 0x1408aa76a      mov rsi, qword [rbx + 0x2bf8]
| 0x1408aa771      mov r8, qword [r13]
| 0x1408aa775      mov qword [var_50h], r8
| 0x1408aa779      lea rcx, [rax + rax*2]
| 0x1408aa77d      shl rcx, 6
| 0x1408aa781      add rcx, rsi
| 0x1408aa784      mov qword [var_60h], rcx
| 0x1408aa788      jmp 0x1408aa832
| // true: 0x1408aa832
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa835(x)
| 0x1408aa78d      mov r9d, dword [r8 + 0xc]
| 0x1408aa791      mov eax, 0x31c                                      ; 796
| // true: 0x1408aa796
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa7ba(x)
| 0x1408aa796      cmp byte [rsi + 0x78], 6
| 0x1408aa79a      lea rdx, [rsi - 0x298]
| 0x1408aa7a1      je 0x1408aa7aa
| // true: 0x1408aa7aa  false: 0x1408aa7a3
| 0x1408aa7a3      mov rdx, qword [rdx + 0x2f8]
| // true: 0x1408aa7aa
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa7a1(x)
| 0x1408aa7aa      cmp dword [rax + rdx], r9d
| 0x1408aa7ae      je 0x1408aa7be
| // true: 0x1408aa7be  false: 0x1408aa7b0
| 0x1408aa7b0      add rax, 4
| 0x1408aa7b4      cmp rax, 0x33c                                      ; 828
| 0x1408aa7ba      jl 0x1408aa796
| // true: 0x1408aa796  false: 0x1408aa7bc
| 0x1408aa7bc      jmp 0x1408aa82b
| // true: 0x1408aa82b
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa7ae(x)
| 0x1408aa7be      mov r14, qword [r8 + 0x30]
| 0x1408aa7c2      mov eax, dword [r8 + 0x38]
| 0x1408aa7c6      lea r12, [rax + rax*2]
| 0x1408aa7ca      shl r12, 6
| 0x1408aa7ce      add r12, r14
| 0x1408aa7d1      cmp r14, r12
| 0x1408aa7d4      je 0x1408aa82b
| // true: 0x1408aa82b  false: 0x1408aa7d6
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa821(x)
| 0x1408aa7d6      movzx ecx, byte [rsi + 0x78]
| 0x1408aa7da      sub ecx, 1
| 0x1408aa7dd      je 0x1408aa809
| // true: 0x1408aa809  false: 0x1408aa7df
| 0x1408aa7df      sub ecx, 1
| 0x1408aa7e2      je 0x1408aa7f9
| // true: 0x1408aa7f9  false: 0x1408aa7e4
| 0x1408aa7e4      cmp ecx, 4                                          ; reloc.WS2_32.dll_connect
| 0x1408aa7e7      jne 0x1408aa817
| // true: 0x1408aa817  false: 0x1408aa7e9
| 0x1408aa7e9      mov r8, r14
| 0x1408aa7ec      mov rdx, rsi
| 0x1408aa7ef      mov rcx, rdi
| 0x1408aa7f2      call fcn.1408a9c3c
| 0x1408aa7f7      jmp 0x1408aa817
| // true: 0x1408aa817
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa7e2(x)
| 0x1408aa7f9      mov r8, r14
| 0x1408aa7fc      mov rdx, rsi
| 0x1408aa7ff      mov rcx, rdi
| 0x1408aa802      call fcn.1408a990c
| 0x1408aa807      jmp 0x1408aa817
| // true: 0x1408aa817
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa7dd(x)
| 0x1408aa809      mov r8, r14
| 0x1408aa80c      mov rdx, rsi
| 0x1408aa80f      mov rcx, rdi
| 0x1408aa812      call fcn.1408a9788
| // true: 0x1408aa817
| ; CODE XREFS from fcn.1408aa03c @ 0x1408aa7e7(x), 0x1408aa7f7(x), 0x1408aa807(x)
| 0x1408aa817      add r14, 0xc0                                       ; 192
| 0x1408aa81e      cmp r14, r12
| 0x1408aa821      jne 0x1408aa7d6
| // true: 0x1408aa7d6  false: 0x1408aa823
| 0x1408aa823      mov rcx, qword [var_60h]
| 0x1408aa827      mov r8, qword [var_50h]
| // true: 0x1408aa82b
| ; CODE XREFS from fcn.1408aa03c @ 0x1408aa7bc(x), 0x1408aa7d4(x)
| 0x1408aa82b      add rsi, 0xc0                                       ; 192
| // true: 0x1408aa832
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa788(x)
| 0x1408aa832      cmp rsi, rcx
| 0x1408aa835      jne 0x1408aa78d
| // true: 0x1408aa78d  false: 0x1408aa83b
| 0x1408aa83b      add r13, 8
| 0x1408aa83f      cmp r13, r15
| 0x1408aa842      jne 0x1408aa764
| // true: 0x1408aa764  false: 0x1408aa848
| 0x1408aa848      mov r12d, dword [var_54h]
| 0x1408aa84d      lea r15, [rbx + 0x2b38]
| // true: 0x1408aa854
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa75b(x)
| 0x1408aa854      mov rcx, rbx
| 0x1408aa857      call fcn.1408b9cf4
| 0x1408aa85c      xor r13d, r13d
| 0x1408aa85f      cmp byte [rdi + 0x27], r13b
| 0x1408aa863      je 0x1408aa872
| // true: 0x1408aa872  false: 0x1408aa865
| 0x1408aa865      mov r8, rdi
| 0x1408aa868      mov rdx, r15
| 0x1408aa86b      call fcn.1408ab13c
| 0x1408aa870      jmp 0x1408aa8ee
| // true: 0x1408aa8ee
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa863(x)
| 0x1408aa872      mov eax, dword [rbx + 0x2c40]
| 0x1408aa878      mov rcx, qword [rbx + 0x2c38]
| 0x1408aa87f      lea r9, [rax + rax*2]
| 0x1408aa883      shl r9, 6
| 0x1408aa887      add r9, rcx
| 0x1408aa88a      jmp 0x1408aa8a5
| // true: 0x1408aa8a5
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa8a8(x)
| 0x1408aa88c      cmp byte [rcx + 0x78], 6
| 0x1408aa890      jne 0x1408aa899
| // true: 0x1408aa899  false: 0x1408aa892
| 0x1408aa892      call fcn.1408bba3c
| 0x1408aa897      jmp 0x1408aa89e
| // true: 0x1408aa89e
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa890(x)
| 0x1408aa899      call fcn.1408bbb60
| // true: 0x1408aa89e
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa897(x)
| 0x1408aa89e      add rcx, 0xc0                                       ; 192
| // true: 0x1408aa8a5
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa88a(x)
| 0x1408aa8a5      cmp rcx, r9
| 0x1408aa8a8      jne 0x1408aa88c
| // true: 0x1408aa88c  false: 0x1408aa8aa
| 0x1408aa8aa      mov eax, dword [rbx + 0x2c00]
| 0x1408aa8b0      mov rsi, qword [rbx + 0x2bf8]
| 0x1408aa8b7      lea r14, [rax + rax*2]
| 0x1408aa8bb      shl r14, 6
| 0x1408aa8bf      add r14, rsi
| 0x1408aa8c2      jmp 0x1408aa8e9
| // true: 0x1408aa8e9
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa8ec(x)
| 0x1408aa8c4      mov eax, dword [rsi + 0x80]
| 0x1408aa8ca      cmp dword [rdi + rax*4 + 0xf0], 2
| 0x1408aa8d2      jl 0x1408aa8e2
| // true: 0x1408aa8e2  false: 0x1408aa8d4
| 0x1408aa8d4      mov r8, rsi
| 0x1408aa8d7      mov rdx, rdi
| 0x1408aa8da      mov rcx, r15
| 0x1408aa8dd      call fcn.1408a9db8
| // true: 0x1408aa8e2
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa8d2(x)
| 0x1408aa8e2      add rsi, 0xc0                                       ; 192
| // true: 0x1408aa8e9
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa8c2(x)
| 0x1408aa8e9      cmp rsi, r14
| 0x1408aa8ec      jne 0x1408aa8c4
| // true: 0x1408aa8c4  false: 0x1408aa8ee
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa870(x)
| 0x1408aa8ee      mov r8, rdi
| 0x1408aa8f1      mov rdx, r15
| 0x1408aa8f4      call fcn.1408ab344
| 0x1408aa8f9      cmp byte [var_sp_50h], r13b
| 0x1408aa8fe      je 0x1408aa92d
| // true: 0x1408aa92d  false: 0x1408aa900
| 0x1408aa900      cmp byte [rdi + 0x21], r13b
| 0x1408aa904      je 0x1408aa92d
| // true: 0x1408aa92d  false: 0x1408aa906
| 0x1408aa906      mov r9b, byte [var_51h]
| 0x1408aa90b      lea rax, [var_40h]
| 0x1408aa90f      mov qword [var_sp_30h], rdi
| 0x1408aa914      mov r8, r15
| 0x1408aa917      mov qword [var_28h], rax
| 0x1408aa91c      mov rdx, rbx
| 0x1408aa91f      lea rax, [var_30h]
| 0x1408aa923      mov qword [var_sp_20h], rax
| 0x1408aa928      call fcn.1408ac39c
| // true: 0x1408aa92d
| ; CODE XREFS from fcn.1408aa03c @ 0x1408aa8fe(x), 0x1408aa904(x)
| 0x1408aa92d      inc r12d
| 0x1408aa930      mov dword [var_54h], r12d
| 0x1408aa935      cmp r12d, dword [rdi + 0x14]
| 0x1408aa939      jb 0x1408aa740
| // true: 0x1408aa740  false: 0x1408aa93f
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa73a(x)
| 0x1408aa93f      mov eax, dword [rbx + 0x30b0]
| 0x1408aa945      mov rsi, qword [rbx + 0x30a8]
| 0x1408aa94c      lea rcx, [rax + rax*4]
| 0x1408aa950      lea r14, [rsi + rcx*8]
| 0x1408aa954      jmp 0x1408aaa1d
| // true: 0x1408aaa1d
| ; CODE XREF from fcn.1408aa03c @ 0x1408aaa20(x)
| 0x1408aa959      lea rdx, [var_50h]
| 0x1408aa95d      mov rcx, rsi
| 0x1408aa960      call fcn.1408b08fc
| 0x1408aa965      mov rcx, qword [rsi]
| 0x1408aa968      vmovups xmm7, xmm10
| 0x1408aa96d      vmovups xmm0, xmmword [rax]                         ; 0x1408aa970
| 0x1408aa971      vmovdqu xmmword [rcx + 0x20], xmm0
| 0x1408aa976      cmp dword [rsi + 0x10], r13d
| 0x1408aa97a      jbe 0x1408aaa02
| // true: 0x1408aaa02  false: 0x1408aa980
| 0x1408aa980      mov rcx, qword [rsi + 8]
| 0x1408aa984      mov edx, dword [rsi + 0x10]
| 0x1408aa987      add rcx, 0x28                                       ; 40
| // true: 0x1408aa98b
| ; CODE XREF from fcn.1408aa03c @ 0x1408aaa00(x)
| 0x1408aa98b      mov rax, qword [rcx - 8]
| 0x1408aa98f      vmovups xmm2, xmmword [rax + 0x20]                  ; 0x1408aa993
| 0x1408aa994      vmovups xmm0, xmmword [rax + 0x160]                 ; 0x1408aa99b
| 0x1408aa99c      vmulps xmm6, xmm0, xmmword [rcx - 0x28]
| 0x1408aa9a1      vpermilps xmm4, xmm2, 0xc9
| 0x1408aa9a7      vpermilps xmm5, xmm2, 0xd2
| 0x1408aa9ad      vpermilps xmm0, xmm6, 0xd2
| 0x1408aa9b3      vmulps xmm3, xmm0, xmm4
| 0x1408aa9b7      vpermilps xmm0, xmm2, 0xff
| 0x1408aa9bd      vpermilps xmm1, xmm6, 0xc9
| 0x1408aa9c3      vfmsub231ps xmm3, xmm1, xmm5
| 0x1408aa9c8      vfnmadd231ps xmm3, xmm0, xmm6
| 0x1408aa9cd      vpermilps xmm0, xmm3, 0xd2
| 0x1408aa9d3      vpermilps xmm1, xmm3, 0xc9
| 0x1408aa9d9      vbroadcastss xmm3, dword [rcx]
| 0x1408aa9de      lea rcx, [rcx + 0x30]
| 0x1408aa9e2      vmulps xmm2, xmm0, xmm4
| 0x1408aa9e6      vfmsub231ps xmm2, xmm1, xmm5
| 0x1408aa9eb      vaddps xmm0, xmm2, xmm2
| 0x1408aa9ef      vaddps xmm1, xmm0, xmm6
| 0x1408aa9f3      vaddps xmm2, xmm1, xmmword [rax]
| 0x1408aa9f7      vfmadd231ps xmm7, xmm2, xmm3
| 0x1408aa9fc      sub rdx, 1
| 0x1408aaa00      jne 0x1408aa98b
| // true: 0x1408aa98b  false: 0x1408aaa02
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa97a(x)
| 0x1408aaa02      mov rax, qword [rsi]
| 0x1408aaa05      vmovdqu xmmword [rax], xmm7
| 0x1408aaa09      mov rax, qword [rsi]
| 0x1408aaa0c      add rsi, 0x28                                       ; 40
| 0x1408aaa10      vmovups xmm0, xmmword [rax + 0x20]                  ; 0x1408aaa14
| 0x1408aaa15      vmovdqu xmmword [rax + 0x180], xmm0
| // true: 0x1408aaa1d
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa954(x)
| 0x1408aaa1d      cmp rsi, r14
| 0x1408aaa20      jne 0x1408aa959
| // true: 0x1408aa959  false: 0x1408aaa26
| 0x1408aaa26      mov rcx, qword [var_58h_2]
| 0x1408aaa2b      mov r9, rdi
| 0x1408aaa2e      mov r8, rbx
| 0x1408aaa31      vmovaps xmm1, xmm14
| 0x1408aaa36      call fcn.1408aaac8
| 0x1408aaa3b      mov r9, rdi
| 0x1408aaa3e      mov r8, r15
| 0x1408aaa41      mov rdx, rbx
| 0x1408aaa44      vmovss dword [var_sp_20h], xmm13
| 0x1408aaa4a      call fcn.1408abec4
| 0x1408aaa4f      inc dword [rbx + 0x3298]
| 0x1408aaa55      mov byte [rbx + 0x329c], r13b
| // true: 0x1408aaa5c
| ; CODE XREF from fcn.1408aa03c @ 0x1408aa0cc(x)
| 0x1408aaa5c      mov rcx, qword [var_20h]
| 0x1408aaa60      xor rcx, rsp
| 0x1408aaa63      call fcn.140c4ca80
| 0x1408aaa68      lea r11, [var_190h]
| 0x1408aaa70      mov rbx, qword [r11 + 0x50]
| 0x1408aaa74      vmovaps xmm6, xmmword [r11 - 0x10]
| 0x1408aaa7a      vmovaps xmm7, xmmword [r11 - 0x20]
| 0x1408aaa80      vmovaps xmm8, xmmword [r11 - 0x30]
| 0x1408aaa86      vmovaps xmm9, xmmword [r11 - 0x40]
| 0x1408aaa8c      vmovaps xmm10, xmmword [r11 - 0x50]
| 0x1408aaa92      vmovaps xmm11, xmmword [r11 - 0x60]
| 0x1408aaa98      vmovaps xmm12, xmmword [r11 - 0x70]
| 0x1408aaa9e      vmovaps xmm13, xmmword [r11 - 0x80]
| 0x1408aaaa4      vmovaps xmm14, xmmword [r11 - 0x90]
| 0x1408aaaad      vmovaps xmm15, xmmword [r11 - 0xa0]
| 0x1408aaab6      mov rsp, r11
| 0x1408aaab9      pop r15
| 0x1408aaabb      pop r14
| 0x1408aaabd      pop r13
| 0x1408aaabf      pop r12
| 0x1408aaac1      pop rdi
| 0x1408aaac2      pop rsi
| 0x1408aaac3      pop rbp
\ 0x1408aaac4      ret

