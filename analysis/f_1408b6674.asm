  ; CALL XREF from fcn.1408b69ac @ 0x1408b6a14(x)
/ 824: fcn.1408b6674 (int64_t arg_a0h);
| `- args(sp[0x48..0x48]) vars(1:sp[0x18..0x18])
| 0x1408b6674      mov rax, rsp
| 0x1408b6677      mov qword [rax + 8], rbx
| 0x1408b667b      mov qword [rax + 0x10], rbp
| 0x1408b667f      mov qword [rax + 0x18], rsi
| 0x1408b6683      push rdi
| 0x1408b6684      push r14
| 0x1408b6686      push r15
| 0x1408b6688      sub rsp, 0x60
| 0x1408b668c      vmovss xmm1, dword [global.0x14164ded0]             ; 0x1408b6693
| 0x1408b6694      vmovss xmm4, dword [rcx + 0x2af8]                   ; 0x1408b669b
| 0x1408b669c      vmovaps xmmword [rax - 0x28], xmm7
| 0x1408b66a1      mov rsi, r9
| 0x1408b66a4      vmovaps xmmword [rax - 0x38], xmm8
| 0x1408b66a9      mov rbp, r8
| 0x1408b66ac      vmovss xmm8, dword [global.0x14164e26c]             ; 0x1408b66b3
| 0x1408b66b4      vminss xmm0, xmm8, dword [rcx + 0x8fc]
| 0x1408b66bc      vmovaps xmmword [rax - 0x48], xmm9
| 0x1408b66c1      mov rdi, rdx
| 0x1408b66c4      vmovaps xmmword [rax - 0x58], xmm10
| 0x1408b66c9      mov rbx, rcx
| 0x1408b66cc      vmovss xmm10, dword [rdx]                           ; 0x1408b66cf
| 0x1408b66d0      vxorps xmm7, xmm7, xmm7
| 0x1408b66d4      vmaxss xmm0, xmm0, xmm7
| 0x1408b66d8      vmaxss xmm3, xmm0, xmm1
| 0x1408b66dc      vminss xmm0, xmm1, xmm10
| 0x1408b66e1      vmaxss xmm1, xmm0, dword [0x14164dd48]
| 0x1408b66e9      vsubss xmm2, xmm1, xmm4
| 0x1408b66ed      vmulss xmm3, xmm3, xmm2
| 0x1408b66f1      vaddss xmm0, xmm3, xmm4
| 0x1408b66f5      vmovss dword [rcx + 0x2af8], xmm0
| 0x1408b66fd      vdivss xmm0, xmm8, xmm0
| 0x1408b6701      call fcn.1408b6610
| 0x1408b6706      mov r15d, 0xa
| 0x1408b670c      cmp eax, dword [rbx + 0x2af0]
| 0x1408b6712      jne 0x1408b6763
| // true: 0x1408b6763  false: 0x1408b6714
| 0x1408b6714      mov eax, dword [rbx + 0x2af4]
| 0x1408b671a      cmp eax, r15d
| 0x1408b671d      jae 0x1408b6729
| // true: 0x1408b6729  false: 0x1408b671f
| 0x1408b671f      inc eax
| 0x1408b6721      mov dword [rbx + 0x2af4], eax
| 0x1408b6727      jmp 0x1408b6786
| // true: 0x1408b6786
| ; CODE XREF from fcn.1408b6674 @ 0x1408b671d(x)
| 0x1408b6729      vmovss xmm1, dword [rbx + 0x2b08]                   ; 0x1408b6730
| 0x1408b6731      vmovss xmm0, dword [rbx + 0x2afc]                   ; 0x1408b6738
| 0x1408b6739      vcomiss xmm1, xmm0
| 0x1408b673d      jbe 0x1408b674d
| // true: 0x1408b674d  false: 0x1408b673f
| 0x1408b673f      vaddss xmm0, xmm0, dword [0x14164dd10]
| 0x1408b6747      vminss xmm1, xmm0, xmm1
| 0x1408b674b      jmp 0x1408b6759
| // true: 0x1408b6759
| ; CODE XREF from fcn.1408b6674 @ 0x1408b673d(x)
| 0x1408b674d      vsubss xmm0, xmm0, dword [0x14164dd10]
| 0x1408b6755      vmaxss xmm1, xmm0, xmm1
| // true: 0x1408b6759
| ; CODE XREF from fcn.1408b6674 @ 0x1408b674b(x)
| 0x1408b6759      vmovss dword [rbx + 0x2afc], xmm1
| 0x1408b6761      jmp 0x1408b6786
| // true: 0x1408b6786
| ; CODE XREF from fcn.1408b6674 @ 0x1408b6712(x)
| 0x1408b6763      and dword [rbx + 0x2af4], 0
| 0x1408b676a      lea rcx, [0x1413f99d0]
| 0x1408b6771      mov dword [rbx + 0x2af0], eax
| 0x1408b6777      cdqe
| 0x1408b6779      vdivss xmm0, xmm8, dword [rcx + rax*4]
| 0x1408b677e      vmovss dword [rbx + 0x2b08], xmm0
| // true: 0x1408b6786
| ; CODE XREFS from fcn.1408b6674 @ 0x1408b6727(x), 0x1408b6761(x)
| 0x1408b6786      vmovss xmm3, dword [rbx + 0x2b10]                   ; 0x1408b678d
| 0x1408b678e      vmovss xmm0, dword [rbx + 0x2b0c]                   ; 0x1408b6795
| 0x1408b6796      mov rcx, qword [rbx + 0x32d8]
| 0x1408b679d      mov r14, qword [arg_a0h]
| 0x1408b67a5      vdivss xmm1, xmm0, xmm3
| 0x1408b67a9      vmulss xmm0, xmm1, dword [rdi]
| 0x1408b67ad      vmulss xmm2, xmm1, dword [rbx + 0x2afc]
| 0x1408b67b5      mov rax, qword [rcx]
| 0x1408b67b8      vmovss dword [r14], xmm0
| 0x1408b67bd      vmulss xmm0, xmm2, xmm3
| 0x1408b67c1      vmovss dword [r9], xmm0
| 0x1408b67c6      vmovss dword [rbp], xmm2
| 0x1408b67cb      call qword [rax + 0x88]                             ; 136
| 0x1408b67d1      vmulss xmm3, xmm0, dword [rbp]
| 0x1408b67d6      vmovaps xmm5, xmm0
| 0x1408b67da      vmulss xmm0, xmm0, dword [rdi]
| 0x1408b67de      vmulss xmm9, xmm5, dword [r14]
| 0x1408b67e3      vmulss xmm4, xmm5, dword [rsi]
| 0x1408b67e7      vmovss dword [rdi], xmm0
| 0x1408b67eb      vmovss xmm2, dword [rbx + 0x2ae4]                   ; 0x1408b67f2
| 0x1408b67f3      vucomiss xmm2, xmm7
| 0x1408b67f7      vmovss dword [r14], xmm9
| 0x1408b67fc      jp 0x1408b6800
| // true: 0x1408b6800  false: 0x1408b67fe
| 0x1408b67fe      je 0x1408b684b
| // true: 0x1408b684b  false: 0x1408b6800
| ; CODE XREF from fcn.1408b6674 @ 0x1408b67fc(x)
| 0x1408b6800      vcomiss xmm2, xmm7
| 0x1408b6804      vmulss xmm0, xmm2, xmm0
| 0x1408b6808      vaddss xmm1, xmm0, dword [rbx + 0x2adc]
| 0x1408b6810      vmovss dword [rbx + 0x2adc], xmm1
| 0x1408b6818      jbe 0x1408b6828
| // true: 0x1408b6828  false: 0x1408b681a
| 0x1408b681a      vmovss xmm0, dword [rbx + 0x2ae0]                   ; 0x1408b6821
| 0x1408b6822      vcomiss xmm1, xmm0
| 0x1408b6826      jae 0x1408b683c
| // true: 0x1408b683c  false: 0x1408b6828
| ; CODE XREF from fcn.1408b6674 @ 0x1408b6818(x)
| 0x1408b6828      vcomiss xmm7, xmm2
| 0x1408b682c      jbe 0x1408b684b
| // true: 0x1408b684b  false: 0x1408b682e
| 0x1408b682e      vmovss xmm0, dword [rbx + 0x2ae0]                   ; 0x1408b6835
| 0x1408b6836      vcomiss xmm0, xmm1
| 0x1408b683a      jb 0x1408b684b
| // true: 0x1408b684b  false: 0x1408b683c
| ; CODE XREF from fcn.1408b6674 @ 0x1408b6826(x)
| 0x1408b683c      and dword [rbx + 0x2ae4], 0
| 0x1408b6843      vmovss dword [rbx + 0x2adc], xmm0
| // true: 0x1408b684b
| ; CODE XREFS from fcn.1408b6674 @ 0x1408b67fe(x), 0x1408b682c(x), 0x1408b683a(x)
| 0x1408b684b      vmovss xmm1, dword [rbx + 0x2adc]                   ; 0x1408b6852
| 0x1408b6853      vmulss xmm3, xmm1, xmm3
| 0x1408b6857      vucomiss xmm3, xmm7
| 0x1408b685b      vmulss xmm4, xmm1, xmm4
| 0x1408b685f      vmovss dword [rbp], xmm3
| 0x1408b6864      vmovss dword [rsi], xmm4
| 0x1408b6868      jp 0x1408b686c
| // true: 0x1408b686c  false: 0x1408b686a
| 0x1408b686a      je 0x1408b68aa
| // true: 0x1408b68aa  false: 0x1408b686c
| ; CODE XREF from fcn.1408b6674 @ 0x1408b6868(x)
| 0x1408b686c      vmovss xmm0, dword [global.0x14164de40]             ; 0x1408b6873
| 0x1408b6874      vminss xmm1, xmm0, xmm3
| 0x1408b6878      vmaxss xmm2, xmm1, dword [global.0x14164dca4]
| 0x1408b6880      vdivss xmm3, xmm3, xmm2
| 0x1408b6884      vmulss xmm0, xmm3, dword [rdi]
| 0x1408b6888      vmovss dword [rdi], xmm0
| 0x1408b688c      vmulss xmm1, xmm4, xmm3
| 0x1408b6890      vmulss xmm0, xmm9, xmm3
| 0x1408b6894      vmovss dword [rsi], xmm1
| 0x1408b6898      vmovss xmm1, dword [rbx + 0x2adc]                   ; 0x1408b689f
| 0x1408b68a0      vmovss dword [r14], xmm0
| 0x1408b68a5      vmovss dword [rbp], xmm2
| // true: 0x1408b68aa
| ; CODE XREF from fcn.1408b6674 @ 0x1408b686a(x)
| 0x1408b68aa      vmulss xmm0, xmm5, xmm10
| 0x1408b68af      vmulss xmm2, xmm0, xmm1
| 0x1408b68b3      vmovss xmm1, dword [global.0x14164dcd0]             ; 0x1408b68ba
| 0x1408b68bb      vcomiss xmm1, xmm2
| 0x1408b68bf      jae 0x1408b697a
| // true: 0x1408b697a  false: 0x1408b68c5
| 0x1408b68c5      vmovss xmm0, dword [global.0x14164ea20]             ; 0x1408b68cc
| 0x1408b68cd      vdivss xmm1, xmm8, xmm2
| 0x1408b68d1      vminss xmm1, xmm0, xmm1
| 0x1408b68d5      vmaxss xmm2, xmm1, dword [global.0x14164e644]
| 0x1408b68dd      vaddss xmm3, xmm2, dword [global.0x14164e0b8]
| 0x1408b68e5      vcvttss2si rcx, xmm3
| 0x1408b68ea      add ecx, 4
| 0x1408b68ed      mov eax, 0xcccccccd
| 0x1408b68f2      mul ecx
| 0x1408b68f4      mov ecx, dword [rbx + 0x3404]
| 0x1408b68fa      shr edx, 2
| 0x1408b68fd      lea eax, [rdx + rdx*4]
| 0x1408b6900      cmp eax, r15d
| 0x1408b6903      cmovb eax, r15d
| 0x1408b6907      cmp eax, ecx
| 0x1408b6909      jne 0x1408b696d
| // true: 0x1408b696d  false: 0x1408b690b
| 0x1408b690b      mov eax, dword [rbx + 0x3408]
| 0x1408b6911      cmp eax, r15d
| 0x1408b6914      jae 0x1408b6920
| // true: 0x1408b6920  false: 0x1408b6916
| 0x1408b6916      inc eax
| 0x1408b6918      mov dword [rbx + 0x3408], eax
| 0x1408b691e      jmp 0x1408b697a
| // true: 0x1408b697a
| ; CODE XREF from fcn.1408b6674 @ 0x1408b6914(x)
| 0x1408b6920      vmovss xmm2, dword [rbx + 0x3400]                   ; 0x1408b6927
| 0x1408b6928      vxorps xmm0, xmm0, xmm0
| 0x1408b692c      vcvtsi2ss xmm0, xmm0, rcx
| 0x1408b6931      vdivss xmm1, xmm8, xmm0
| 0x1408b6935      vcomiss xmm1, xmm2
| 0x1408b6939      jbe 0x1408b6949
| // true: 0x1408b6949  false: 0x1408b693b
| 0x1408b693b      vaddss xmm0, xmm2, dword [0x14164dd10]
| 0x1408b6943      vminss xmm1, xmm0, xmm1
| 0x1408b6947      jmp 0x1408b695b
| // true: 0x1408b695b
| ; CODE XREF from fcn.1408b6674 @ 0x1408b6939(x)
| 0x1408b6949      vcomiss xmm2, xmm1
| 0x1408b694d      jbe 0x1408b6963
| // true: 0x1408b6963  false: 0x1408b694f
| 0x1408b694f      vsubss xmm0, xmm2, dword [0x14164dd10]
| 0x1408b6957      vmaxss xmm1, xmm0, xmm1
| // true: 0x1408b695b
| ; CODE XREF from fcn.1408b6674 @ 0x1408b6947(x)
| 0x1408b695b      vmovss dword [rbx + 0x3400], xmm1
| // true: 0x1408b6963
| ; CODE XREF from fcn.1408b6674 @ 0x1408b694d(x)
| 0x1408b6963      mov rcx, rbx
| 0x1408b6966      call fcn.1408b7b90
| 0x1408b696b      jmp 0x1408b697a
| // true: 0x1408b697a
| ; CODE XREF from fcn.1408b6674 @ 0x1408b6909(x)
| 0x1408b696d      and dword [rbx + 0x3408], 0
| 0x1408b6974      mov dword [rbx + 0x3404], eax
| // true: 0x1408b697a
| ; CODE XREFS from fcn.1408b6674 @ 0x1408b68bf(x), 0x1408b691e(x), 0x1408b696b(x)
| 0x1408b697a      vmovaps xmm7, xmmword [rsp + 0x50]
| 0x1408b6980      lea r11, [var_60h]
| 0x1408b6985      mov rbx, qword [r11 + 0x20]
| 0x1408b6989      mov rbp, qword [r11 + 0x28]
| 0x1408b698d      mov rsi, qword [r11 + 0x30]
| 0x1408b6991      vmovaps xmm8, xmmword [r11 - 0x20]
| 0x1408b6997      vmovaps xmm9, xmmword [r11 - 0x30]
| 0x1408b699d      vmovaps xmm10, xmmword [r11 - 0x40]
| 0x1408b69a3      mov rsp, r11
| 0x1408b69a6      pop r15
| 0x1408b69a8      pop r14
| 0x1408b69aa      pop rdi
\ 0x1408b69ab      ret

