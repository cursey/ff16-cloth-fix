  ; CALL XREF from fcn.1408aa03c @ 0x1408aa2f0(x)
/ 1477: fcn.1408ab63c (int32_t arg_a0h, int32_t arg_a8h, int64_t arg_b8h, int64_t arg_c0h);
| `- args(sp[0xa0..0xc0]) vars(24:sp[0x28..0x138])
| 0x1408ab63c      mov rax, rsp
| 0x1408ab63f      mov qword [rax + 8], rbx
| 0x1408ab643      mov qword [rax + 0x10], rsi
| 0x1408ab647      mov qword [rax + 0x20], rdi
| 0x1408ab64b      push rbp
| 0x1408ab64c      push r12
| 0x1408ab64e      push r13
| 0x1408ab650      push r14
| 0x1408ab652      push r15
| 0x1408ab654      lea rbp, [rax - 0x78]
| 0x1408ab658      sub rsp, 0x150
| 0x1408ab65f      vmovaps xmmword [rax - 0x38], xmm6
| 0x1408ab664      vmovaps xmmword [rax - 0x48], xmm7
| 0x1408ab669      vmovaps xmmword [rax - 0x58], xmm8
| 0x1408ab66e      vmovaps xmmword [rax - 0x68], xmm9
| 0x1408ab673      vmovaps xmmword [rax - 0x78], xmm11
| 0x1408ab678      vmovaps xmmword [rax - 0x88], xmm12
| 0x1408ab680      vmovaps xmmword [rax - 0x98], xmm13
| 0x1408ab688      vmovaps xmmword [rax - 0xa8], xmm15
| 0x1408ab690      mov rax, qword [global.0x14170f048]                 ; [0x14170f048:8]=0x2b992ddfa232 ; "2\xa2\xdf-\x99+"
| 0x1408ab697      xor rax, rsp
| 0x1408ab69a      mov qword [var_40h], rax
| 0x1408ab69e      vmovss xmm0, dword [r9 + 0xf38]                     ; 0x1408ab6a6
| 0x1408ab6a7      mov cl, byte [r9 + 0x24]
| 0x1408ab6ab      xor r14d, r14d
| 0x1408ab6ae      mov rdi, r9
| 0x1408ab6b1      mov r15, qword [arg_c0h]
| 0x1408ab6b8      mov r12, r8
| 0x1408ab6bb      mov r13, rdx
| 0x1408ab6be      vmovss xmm1, dword [r9 + 0xf0c]                     ; 0x1408ab6c6
| 0x1408ab6c7      vmovss xmm12, dword [r9 + 0xf18]                    ; 0x1408ab6cf
| 0x1408ab6d0      vmovss xmm13, dword [r9 + 0xf1c]                    ; 0x1408ab6d8
| 0x1408ab6d9      vmovss dword [var_5ch], xmm0
| 0x1408ab6df      vmovss xmm0, dword [r9 + 0xf3c]                     ; 0x1408ab6e7
| 0x1408ab6e8      vmovss dword [var_60h], xmm0
| 0x1408ab6ee      vmovss dword [var_4ch], xmm1
| 0x1408ab6f4      vmovss dword [var_44h], xmm12
| 0x1408ab6fa      vmovss dword [var_48h], xmm13
| 0x1408ab700      mov byte [var_sp_40h], cl
| 0x1408ab704      cmp dword [r8 + 8], r14d
| 0x1408ab708      jbe 0x1408abba1
| // true: 0x1408abba1  false: 0x1408ab70e
| 0x1408ab70e      vmovss xmm7, dword [arg_a8h]                        ; 0x1408ab715
| 0x1408ab716      vmovss xmm8, dword [arg_a0h]                        ; 0x1408ab71d
| 0x1408ab71e      vmovss xmm9, dword [global.0x14164e26c]             ; 0x1408ab725
| 0x1408ab726      vmovss xmm15, dword [global.0x14164dd5c]            ; 0x1408ab72d
| // true: 0x1408ab72e
| ; CODE XREF from fcn.1408ab63c @ 0x1408abb9b(x)
| 0x1408ab72e      mov eax, r14d
| 0x1408ab731      imul rbx, rax, 0x3a0                                ; 928
| 0x1408ab738      add rbx, qword [r12]
| 0x1408ab73c      mov esi, dword [rbx + 0x318]
| 0x1408ab742      cmp dword [rdi + rsi*4 + 0xf0], 2
| 0x1408ab74a      jl 0x1408abb93
| // true: 0x1408abb93  false: 0x1408ab750
| 0x1408ab750      cmp byte [rbx + 0x382], 0
| 0x1408ab757      je 0x1408ab786
| // true: 0x1408ab786  false: 0x1408ab759
| 0x1408ab759      vmovups xmm0, xmmword [rbx + 0x70]                  ; 0x1408ab75d
| 0x1408ab75e      vmovups xmm1, xmmword [rbx]                         ; 0x1408ab761
| 0x1408ab762      vsubps xmm2, xmm1, xmmword [rbx + 0x10]
| 0x1408ab767      vmovdqu xmmword [rbx + 0x80], xmm0
| 0x1408ab76f      vbroadcastss xmm0, dword [rbp + 0xb0]
| 0x1408ab778      vmulps xmm0, xmm2, xmm0
| 0x1408ab77c      vmovups xmmword [rbx + 0x70], xmm0
| 0x1408ab781      jmp 0x1408abb8d
| // true: 0x1408abb8d
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab757(x)
| 0x1408ab786      and word [rbx + 0x384], 0
| 0x1408ab78e      vmovups xmm3, xmmword [rbx + 0x70]                  ; 0x1408ab792
| 0x1408ab793      vxorps xmm0, xmm0, xmm0
| 0x1408ab797      vmovups ymmword [rbx + 0x90], ymm0
| 0x1408ab79f      vmovdqu xmmword [rbx + 0xb0], xmm0
| 0x1408ab7a7      vmovdqu xmmword [rbx + 0xd0], xmm0
| 0x1408ab7af      vmulss xmm0, xmm1, dword [rdi + rsi*4 + 0x7e0]
| 0x1408ab7b8      vmulss xmm1, xmm0, dword [rbx + 0x2d4]
| 0x1408ab7c0      test cl, cl
| 0x1408ab7c2      je 0x1408ab7d9
| // true: 0x1408ab7d9  false: 0x1408ab7c4
| 0x1408ab7c4      vmulss xmm0, xmm1, xmm7
| 0x1408ab7c8      vminss xmm1, xmm0, xmm9
| 0x1408ab7cd      vbroadcastss xmm1, xmm1
| 0x1408ab7d2      vfnmadd231ps xmm3, xmm1, xmm3
| 0x1408ab7d7      jmp 0x1408ab7f5
| // true: 0x1408ab7f5
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab7c2(x)
| 0x1408ab7d9      vminss xmm0, xmm1, xmm9
| 0x1408ab7de      vbroadcastss xmm0, xmm0
| 0x1408ab7e3      vmovaps xmm2, xmm7
| 0x1408ab7e7      vmulps xmm1, xmm0, xmm3
| 0x1408ab7eb      vbroadcastss xmm2, xmm7
| 0x1408ab7f0      vfnmadd231ps xmm3, xmm1, xmm2
| // true: 0x1408ab7f5
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab7d7(x)
| 0x1408ab7f5      mov rax, qword [arg_b8h]
| 0x1408ab7fc      vmovups xmmword [rbx + 0x70], xmm3
| 0x1408ab801      vmovss xmm0, dword [rdi + rsi*4 + 0x720]            ; 0x1408ab809
| 0x1408ab80a      vmulss xmm1, xmm0, dword [rbx + 0x2c8]
| 0x1408ab812      vmulss xmm2, xmm1, xmm7
| 0x1408ab816      vbroadcastss xmm2, xmm2
| 0x1408ab81b      vfmadd231ps xmm3, xmm2, xmmword [rax]
| 0x1408ab820      vmovups xmmword [rbx + 0x70], xmm3
| 0x1408ab825      vmovups xmm3, xmmword [rbx + 0xc0]                  ; 0x1408ab82c
| 0x1408ab82d      vaddps xmm0, xmm3, xmmword [rbx]
| 0x1408ab831      vmovups xmmword [rbx], xmm0
| 0x1408ab835      cmp byte [rsi + rdi + 0x1e0], 0
| 0x1408ab83d      je 0x1408abb0e
| // true: 0x1408abb0e  false: 0x1408ab843
| 0x1408ab843      cmp byte [r15 + 0x30], 0
| 0x1408ab848      je 0x1408ab85a
| // true: 0x1408ab85a  false: 0x1408ab84a
| 0x1408ab84a      vmovups xmm0, xmmword [r15]                         ; 0x1408ab84e
| 0x1408ab84f      vmovdqu xmmword [var_bp_60h], xmm0
| 0x1408ab854      lea rax, [var_bp_60h]
| 0x1408ab858      jmp 0x1408ab8d5
| // true: 0x1408ab8d5
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab848(x)
| 0x1408ab85a      mov rax, qword [r15 + 0x18]
| 0x1408ab85e      lea r8, [var_70h]
| 0x1408ab862      lea rdx, [var_50h]
| 0x1408ab866      mov rcx, r15
| 0x1408ab869      vmulps xmm6, xmm0, xmmword [rax + 0x20]
| 0x1408ab86e      vmovups xmm2, xmmword [rax]                         ; 0x1408ab871
| 0x1408ab872      vpermilps xmm4, xmm2, 0xc9
| 0x1408ab878      vpermilps xmm5, xmm2, 0xd2
| 0x1408ab87e      vpermilps xmm0, xmm6, 0xd2
| 0x1408ab884      vmulps xmm3, xmm0, xmm4
| 0x1408ab888      vpermilps xmm0, xmm2, 0xff
| 0x1408ab88e      vpermilps xmm1, xmm6, 0xc9
| 0x1408ab894      vfmsub231ps xmm3, xmm1, xmm5
| 0x1408ab899      vfnmadd231ps xmm3, xmm0, xmm6
| 0x1408ab89e      vpermilps xmm0, xmm3, 0xd2
| 0x1408ab8a4      vmulps xmm2, xmm0, xmm4
| 0x1408ab8a8      vpermilps xmm1, xmm3, 0xc9
| 0x1408ab8ae      vfmsub231ps xmm2, xmm1, xmm5
| 0x1408ab8b3      vaddps xmm0, xmm2, xmm2
| 0x1408ab8b7      vaddps xmm1, xmm0, xmm6
| 0x1408ab8bb      vaddps xmm2, xmm1, xmmword [rax + 0x10]
| 0x1408ab8c0      vmovups xmmword [var_70h], xmm2
| 0x1408ab8c5      vzeroupper
| 0x1408ab8c8      call fcn.1408a74a4
| 0x1408ab8cd      vmovups xmm3, xmmword [rbx + 0xc0]                  ; 0x1408ab8d4
| // true: 0x1408ab8d5
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab858(x)
| 0x1408ab8d5      cmp byte [r13 + 0x2b26], 0
| 0x1408ab8dd      vbroadcastss xmm0, dword [rdi + rsi*4 + 0x660]
| 0x1408ab8e7      vmulps xmm6, xmm0, xmmword [rax]
| 0x1408ab8eb      vmovups xmmword [var_70h], xmm6
| 0x1408ab8f0      je 0x1408ab916
| // true: 0x1408ab916  false: 0x1408ab8f2
| 0x1408ab8f2      vdivss xmm0, xmm9, dword [r13 + 0x2b04]
| 0x1408ab8fb      vdivss xmm1, xmm7, xmm0
| 0x1408ab8ff      vmulss xmm2, xmm1, dword [r13 + 0x2b18]
| 0x1408ab908      vbroadcastss xmm2, xmm2
| 0x1408ab90d      vmulps xmm6, xmm2, xmm6
| 0x1408ab911      vmovups xmmword [var_70h], xmm6
| // true: 0x1408ab916
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab8f0(x)
| 0x1408ab916      mov r10, qword [r15 + 0x28]
| 0x1408ab91a      vmulps xmm1, xmm3, xmmword [0x14164f6c0]
| 0x1408ab922      vbroadcastss xmm0, dword [rbp + 0xb0]
| 0x1408ab92b      vmulps xmm11, xmm1, xmm0
| 0x1408ab92f      mov r9d, dword [r10 + 0xc]
| 0x1408ab933      mov r8d, r9d
| 0x1408ab936      mov eax, dword [r10]
| 0x1408ab939      mov ecx, dword [r10 + 8]
| 0x1408ab93d      shl eax, 0xb
| 0x1408ab940      xor eax, dword [r10]
| 0x1408ab943      shr r8d, 0xb
| 0x1408ab947      xor r8d, eax
| 0x1408ab94a      mov dword [r10], r9d
| 0x1408ab94d      shr r8d, 8
| 0x1408ab951      xor r8d, eax
| 0x1408ab954      shl ecx, 0xb
| 0x1408ab957      xor ecx, dword [r10 + 8]
| 0x1408ab95b      xor r8d, r9d
| 0x1408ab95e      vxorps xmm3, xmm3, xmm3
| 0x1408ab962      mov eax, r8d
| 0x1408ab965      mov edx, r8d
| 0x1408ab968      shr eax, 9
| 0x1408ab96b      or eax, 0x3f800000
| 0x1408ab970      shr edx, 0xb
| 0x1408ab973      mov dword [var_sp_50h], eax
| 0x1408ab977      mov eax, dword [r10 + 4]
| 0x1408ab97b      vmovss xmm0, dword [var_sp_50h]                     ; 0x1408ab980
| 0x1408ab981      shl eax, 0xb
| 0x1408ab984      xor eax, dword [r10 + 4]
| 0x1408ab988      xor edx, eax
| 0x1408ab98a      mov dword [r10 + 4], r8d
| 0x1408ab98e      vsubss xmm1, xmm0, xmm9
| 0x1408ab993      vsubss xmm5, xmm1, dword [global.0x14164e0b8]
| 0x1408ab99b      shr edx, 8
| 0x1408ab99e      xor edx, r8d
| 0x1408ab9a1      xor edx, eax
| 0x1408ab9a3      mov dword [r10 + 8], edx
| 0x1408ab9a7      mov eax, edx
| 0x1408ab9a9      shr eax, 9
| 0x1408ab9ac      or eax, 0x3f800000
| 0x1408ab9b1      mov dword [var_54h], eax
| 0x1408ab9b5      mov eax, edx
| 0x1408ab9b7      vmovss xmm2, dword [var_54h]                        ; 0x1408ab9bc
| 0x1408ab9bd      shr eax, 0xb
| 0x1408ab9c0      xor eax, ecx
| 0x1408ab9c2      shr eax, 8
| 0x1408ab9c5      xor eax, edx
| 0x1408ab9c7      xor eax, ecx
| 0x1408ab9c9      mov dword [r10 + 0xc], eax
| 0x1408ab9cd      vsubss xmm0, xmm2, xmm9
| 0x1408ab9d2      vsubss xmm4, xmm0, dword [global.0x14164e0b8]
| 0x1408ab9da      shr eax, 9
| 0x1408ab9dd      or eax, 0x3f800000
| 0x1408ab9e2      cmp dword [rdi], 0x960
| 0x1408ab9e8      mov dword [var_58h], eax
| 0x1408ab9ec      vmovss xmm1, dword [var_58h]                        ; 0x1408ab9f1
| 0x1408ab9f2      vsubss xmm2, xmm1, xmm9
| 0x1408ab9f7      vsubss xmm0, xmm2, dword [global.0x14164e0b8]
| 0x1408ab9ff      vmulss xmm1, xmm13, dword [rbx + 0x2e4]
| 0x1408aba07      vinsertps xmm3, xmm3, xmm0, 0
| 0x1408aba0d      vmovss xmm0, dword [var_5ch_2]                      ; 0x1408aba12
| 0x1408aba13      vinsertps xmm3, xmm3, xmm4, 0x10
| 0x1408aba19      vinsertps xmm3, xmm3, xmm5, 0x20
| 0x1408aba1f      vmovups xmmword [var_sp_70h], xmm3
| 0x1408aba25      vmulss xmm3, xmm12, dword [rbx + 0x2e0]
| 0x1408aba2d      vmulss xmm12, xmm0, dword [rbx + 0x2c0]
| 0x1408aba35      vmovss xmm0, dword [var_60h_2]                      ; 0x1408aba3a
| 0x1408aba3b      vmulss xmm13, xmm0, dword [rbx + 0x2c4]
| 0x1408aba43      vmovups xmmword [var_80h], xmm11
| 0x1408aba48      jae 0x1408aba78
| // true: 0x1408aba78  false: 0x1408aba4a
| ; CODE XREF from fcn.1408ab63c @ 0x1408abab0(x)
| 0x1408aba4a      vaddps xmm0, xmm11, xmm6
| 0x1408aba4e      lea rax, [var_sp_70h]
| 0x1408aba53      mov rdx, rbx
| 0x1408aba56      mov qword [var_38h], rax
| 0x1408aba5b      lea r8, [var_70h]
| 0x1408aba5f      vmovss dword [var_28h], xmm8
| 0x1408aba65      vmovss dword [var_20h], xmm1
| 0x1408aba6b      vmovups xmmword [var_70h], xmm0
| 0x1408aba70      vzeroupper
| 0x1408aba73      jmp 0x1408abaf9
| // true: 0x1408abaf9
| ; CODE XREF from fcn.1408ab63c @ 0x1408aba48(x)
| 0x1408aba78      vsubss xmm0, xmm3, xmm12
| 0x1408aba7d      vcomiss xmm0, dword [0x14164dc24]
| 0x1408aba85      jae 0x1408aba8f
| // true: 0x1408aba8f  false: 0x1408aba87
| 0x1408aba87      vxorps xmm0, xmm0, xmmword [global.0x14164f8c0]
| // true: 0x1408aba8f
| ; CODE XREF from fcn.1408ab63c @ 0x1408aba85(x)
| 0x1408aba8f      vcomiss xmm15, xmm0
| 0x1408aba93      jbe 0x1408abab2
| // true: 0x1408abab2  false: 0x1408aba95
| 0x1408aba95      vsubss xmm0, xmm1, xmm13
| 0x1408aba9a      vcomiss xmm0, dword [0x14164dc24]
| 0x1408abaa2      jae 0x1408abaac
| // true: 0x1408abaac  false: 0x1408abaa4
| 0x1408abaa4      vxorps xmm0, xmm0, xmmword [global.0x14164f8c0]
| // true: 0x1408abaac
| ; CODE XREF from fcn.1408ab63c @ 0x1408abaa2(x)
| 0x1408abaac      vcomiss xmm15, xmm0
| 0x1408abab0      ja 0x1408aba4a
| // true: 0x1408aba4a  false: 0x1408abab2
| ; CODE XREF from fcn.1408ab63c @ 0x1408aba93(x)
| 0x1408abab2      lea rax, [var_sp_70h]
| 0x1408abab7      mov rdx, rbx
| 0x1408ababa      mov qword [var_38h], rax
| 0x1408ababf      lea r8, [var_70h]
| 0x1408abac3      vmovss dword [var_28h], xmm8
| 0x1408abac9      vmovss dword [var_20h], xmm1
| 0x1408abacf      vzeroupper
| 0x1408abad2      call fcn.1408abc04
| 0x1408abad7      lea rax, [var_sp_70h]
| 0x1408abadc      mov rdx, rbx
| 0x1408abadf      mov qword [var_38h], rax
| 0x1408abae4      lea r8, [var_80h]
| 0x1408abae8      vmovss dword [var_28h], xmm8
| 0x1408abaee      vmovss dword [var_20h], xmm13
| 0x1408abaf4      vmovaps xmm3, xmm12
| // true: 0x1408abaf9
| ; CODE XREF from fcn.1408ab63c @ 0x1408aba73(x)
| 0x1408abaf9      call fcn.1408abc04
| 0x1408abafe      mov cl, byte [rsp + 0x40]
| 0x1408abb02      vmovss xmm12, dword [var_44h_2]                     ; 0x1408abb07
| 0x1408abb08      vmovss xmm13, dword [var_48h_2]                     ; 0x1408abb0d
| // true: 0x1408abb0e
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab83d(x)
| 0x1408abb0e      vmovss xmm5, dword [rdi + rsi*4 + 0x8a0]            ; 0x1408abb16
| 0x1408abb17      vcomiss xmm5, dword [0x14164dc24]
| 0x1408abb1f      jbe 0x1408abb6d
| // true: 0x1408abb6d  false: 0x1408abb21
| 0x1408abb21      vmovups xmm3, xmmword [rbx + 0x70]                  ; 0x1408abb25
| 0x1408abb26      vmulps xmm0, xmm3, xmm3
| 0x1408abb2a      vinsertps xmm1, xmm0, xmm0, 8
| 0x1408abb30      vhaddps xmm2, xmm1, xmm1
| 0x1408abb34      vhaddps xmm4, xmm2, xmm2
| 0x1408abb38      vmulss xmm0, xmm5, xmm5
| 0x1408abb3c      vcomiss xmm4, xmm0
| 0x1408abb40      jbe 0x1408abb6d
| // true: 0x1408abb6d  false: 0x1408abb42
| 0x1408abb42      vmovups xmm1, xmmword [0x14164f340]                 ; 0x1408abb49
| 0x1408abb4a      vsqrtps xmm0, xmm4
| 0x1408abb4e      vdivps xmm3, xmm3, xmm0
| 0x1408abb52      vmovaps xmm0, xmm5
| 0x1408abb56      vcmpleps xmm2, xmm1, xmm4
| 0x1408abb5b      vbroadcastss xmm0, xmm5
| 0x1408abb60      vandps xmm4, xmm3, xmm2
| 0x1408abb64      vmulps xmm0, xmm4, xmm0
| 0x1408abb68      vmovups xmmword [rbx + 0x70], xmm0
| // true: 0x1408abb6d
| ; CODE XREFS from fcn.1408ab63c @ 0x1408abb1f(x), 0x1408abb40(x)
| 0x1408abb6d      vmovups xmm0, xmmword [rbx]                         ; 0x1408abb70
| 0x1408abb71      vmovaps xmm1, xmm7
| 0x1408abb75      vmovdqu xmmword [rbx + 0x10], xmm0
| 0x1408abb7a      vmovups xmm0, xmmword [rbx + 0x70]                  ; 0x1408abb7e
| 0x1408abb7f      vbroadcastss xmm1, xmm7
| 0x1408abb84      vfmadd213ps xmm1, xmm0, xmmword [rbx]
| 0x1408abb89      vmovups xmmword [rbx], xmm1
| // true: 0x1408abb8d
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab781(x)
| 0x1408abb8d      vmovss xmm1, dword [var_4ch_2]                      ; 0x1408abb92
| // true: 0x1408abb93
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab74a(x)
| 0x1408abb93      inc r14d
| 0x1408abb96      cmp r14d, dword [r12 + 8]
| 0x1408abb9b      jb 0x1408ab72e
| // true: 0x1408ab72e  false: 0x1408abba1
| ; CODE XREF from fcn.1408ab63c @ 0x1408ab708(x)
| 0x1408abba1      vzeroupper
| 0x1408abba4      mov rcx, qword [var_40h]
| 0x1408abba8      xor rcx, rsp
| 0x1408abbab      call fcn.140c4ca80
| 0x1408abbb0      lea r11, [var_150h]
| 0x1408abbb8      mov rbx, qword [r11 + 0x30]
| 0x1408abbbc      mov rsi, qword [r11 + 0x38]
| 0x1408abbc0      mov rdi, qword [r11 + 0x48]
| 0x1408abbc4      vmovaps xmm6, xmmword [r11 - 0x10]
| 0x1408abbca      vmovaps xmm7, xmmword [r11 - 0x20]
| 0x1408abbd0      vmovaps xmm8, xmmword [r11 - 0x30]
| 0x1408abbd6      vmovaps xmm9, xmmword [r11 - 0x40]
| 0x1408abbdc      vmovaps xmm11, xmmword [r11 - 0x50]
| 0x1408abbe2      vmovaps xmm12, xmmword [r11 - 0x60]
| 0x1408abbe8      vmovaps xmm13, xmmword [r11 - 0x70]
| 0x1408abbee      vmovaps xmm15, xmmword [r11 - 0x80]
| 0x1408abbf4      mov rsp, r11
| 0x1408abbf7      pop r15
| 0x1408abbf9      pop r14
| 0x1408abbfb      pop r13
| 0x1408abbfd      pop r12
| 0x1408abbff      pop rbp
\ 0x1408abc00      ret

