  ; CALL XREF from fcn.1408b6e24 @ 0x1408b6f3b(x)
/ 752: fcn.1408b7410 (int32_t arg_4h, int64_t arg_40h, int64_t arg_48h, int64_t arg_50h, int64_t arg_58h);
| `- args(sp[0x4..0x20]) vars(4:sp[0x8..0x20])
| 0x1408b7410      mov rax, rsp
| 0x1408b7413      mov qword [rax + 8], rbx
| 0x1408b7417      mov qword [rax + 0x10], rbp
| 0x1408b741b      mov qword [rax + 0x18], rsi
| 0x1408b741f      mov qword [rax + 0x20], rdi
| 0x1408b7423      push r14
| 0x1408b7425      sub rsp, 0x30
| 0x1408b7429      vmovss xmm0, dword [rcx + 0x2b14]                   ; 0x1408b7430
| 0x1408b7431      xor ebp, ebp
| 0x1408b7433      vmovaps xmmword [rax - 0x18], xmm6
| 0x1408b7438      vcomiss xmm0, dword [rcx + 0x2afc]
| 0x1408b7440      mov edi, ebp
| 0x1408b7442      mov rsi, rdx
| 0x1408b7445      seta dil
| 0x1408b7449      mov rbx, rcx
| 0x1408b744c      inc edi
| 0x1408b744e      imul edi, dword [rcx + 0x8d8]
| 0x1408b7455      mov dword [rdx], edi
| 0x1408b7457      cmp dword [rcx + 0x3360], ebp
| 0x1408b745d      jbe 0x1408b757c
| // true: 0x1408b757c  false: 0x1408b7463
| 0x1408b7463      test edi, edi
| 0x1408b7465      je 0x1408b757c
| // true: 0x1408b757c  false: 0x1408b746b
| 0x1408b746b      vmovss xmm6, dword [rdx + 4]                        ; 0x1408b746f
| 0x1408b7470      lea r14, [rcx + 0x3340]
| 0x1408b7477      mov byte [rdx + 8], 1
| 0x1408b747b      mov rcx, r14
| 0x1408b747e      mov edx, edi
| 0x1408b7480      call fcn.1408d65b4
| 0x1408b7485      lea r11d, [arg_4h]
| 0x1408b7489      cmp dword [r14 + 8], edi
| 0x1408b748d      jae 0x1408b74b2
| // true: 0x1408b74b2  false: 0x1408b748f
| 0x1408b748f      mov eax, dword [r14 + 8]
| 0x1408b7493      mov edx, edi
| 0x1408b7495      sub edx, dword [r14 + 8]
| 0x1408b7499      lea rcx, [rax*4]
| // true: 0x1408b74a1
| ; CODE XREF from fcn.1408b7410 @ 0x1408b74b0(x)
| 0x1408b74a1      mov rax, qword [r14]
| 0x1408b74a4      vmovss dword [rcx + rax], xmm6
| 0x1408b74a9      add rcx, r11
| 0x1408b74ac      sub rdx, 1
| 0x1408b74b0      jne 0x1408b74a1
| // true: 0x1408b74a1  false: 0x1408b74b2
| ; CODE XREF from fcn.1408b7410 @ 0x1408b748d(x)
| 0x1408b74b2      mov dword [r14 + 8], edi
| 0x1408b74b6      test edi, edi
| 0x1408b74b8      je 0x1408b74d0
| // true: 0x1408b74d0  false: 0x1408b74ba
| 0x1408b74ba      mov rcx, rbp
| 0x1408b74bd      mov edx, edi
| // true: 0x1408b74bf
| ; CODE XREF from fcn.1408b7410 @ 0x1408b74ce(x)
| 0x1408b74bf      mov rax, qword [r14]
| 0x1408b74c2      vmovss dword [rcx + rax], xmm6
| 0x1408b74c7      add rcx, r11
| 0x1408b74ca      sub rdx, 1
| 0x1408b74ce      jne 0x1408b74bf
| // true: 0x1408b74bf  false: 0x1408b74d0
| ; CODE XREF from fcn.1408b7410 @ 0x1408b74b8(x)
| 0x1408b74d0      mov ecx, dword [rbx + 0x3364]
| 0x1408b74d6      mov eax, edi
| 0x1408b74d8      sub eax, ecx
| 0x1408b74da      mov r9d, 1
| 0x1408b74e0      cmp ecx, edi
| 0x1408b74e2      vxorps xmm0, xmm0, xmm0
| 0x1408b74e6      sbb r10d, r10d
| 0x1408b74e9      and r10d, eax
| 0x1408b74ec      cmp edi, r9d
| 0x1408b74ef      jbe 0x1408b7541
| // true: 0x1408b7541  false: 0x1408b74f1
| 0x1408b74f1      mov rcx, r11
| // true: 0x1408b74f4
| ; CODE XREF from fcn.1408b7410 @ 0x1408b752a(x)
| 0x1408b74f4      mov r8, qword [r14]
| 0x1408b74f7      cmp r9d, r10d
| 0x1408b74fa      je 0x1408b752e
| // true: 0x1408b752e  false: 0x1408b74fc
| 0x1408b74fc      vaddss xmm0, xmm0, dword [rcx + r8]
| 0x1408b7502      xor edx, edx
| 0x1408b7504      mov eax, r9d
| 0x1408b7507      div dword [rbx + 0x3360]
| 0x1408b750d      test edx, edx
| 0x1408b750f      jne 0x1408b751d
| // true: 0x1408b751d  false: 0x1408b7511
| 0x1408b7511      vmovss dword [rcx + r8], xmm0
| 0x1408b7517      vxorps xmm0, xmm0, xmm0
| 0x1408b751b      jmp 0x1408b7521
| // true: 0x1408b7521
| ; CODE XREF from fcn.1408b7410 @ 0x1408b750f(x)
| 0x1408b751d      mov dword [rcx + r8], ebp
| // true: 0x1408b7521
| ; CODE XREF from fcn.1408b7410 @ 0x1408b751b(x)
| 0x1408b7521      inc r9d
| 0x1408b7524      add rcx, r11
| 0x1408b7527      cmp r9d, edi
| 0x1408b752a      jb 0x1408b74f4
| // true: 0x1408b74f4  false: 0x1408b752c
| 0x1408b752c      jmp 0x1408b7541
| // true: 0x1408b7541
| ; CODE XREF from fcn.1408b7410 @ 0x1408b74fa(x)
| 0x1408b752e      mov eax, r9d
| 0x1408b7531      vaddss xmm0, xmm0, dword [r8 + rax*4]
| 0x1408b7537      vmovss dword [r8 + rax*4], xmm0
| 0x1408b753d      vxorps xmm0, xmm0, xmm0
| // true: 0x1408b7541
| ; CODE XREFS from fcn.1408b7410 @ 0x1408b74ef(x), 0x1408b752c(x)
| 0x1408b7541      mov rax, qword [r14]
| 0x1408b7544      lea ecx, [rdi - 1]
| 0x1408b7547      vaddss xmm0, xmm0, dword [rax + rcx*4]
| 0x1408b754c      vmovss dword [rax + rcx*4], xmm0
| 0x1408b7551      cmp dword [rbx + 0x3364], edi
| 0x1408b7557      jae 0x1408b757c
| // true: 0x1408b757c  false: 0x1408b7559
| 0x1408b7559      cmp r10d, edi
| 0x1408b755c      jae 0x1408b757c
| // true: 0x1408b757c  false: 0x1408b755e
| 0x1408b755e      sub edi, r10d
| 0x1408b7561      lea rcx, [r10*4]
| 0x1408b7569      mov edx, edi
| // true: 0x1408b756b
| ; CODE XREF from fcn.1408b7410 @ 0x1408b757a(x)
| 0x1408b756b      mov rax, qword [r14]
| 0x1408b756e      vmovss dword [rcx + rax], xmm6
| 0x1408b7573      add rcx, r11
| 0x1408b7576      sub rdx, 1
| 0x1408b757a      jne 0x1408b756b
| // true: 0x1408b756b  false: 0x1408b757c
| ; CODE XREFS from fcn.1408b7410 @ 0x1408b745d(x), 0x1408b7465(x), 0x1408b7557(x), 0x1408b755c(x)
| 0x1408b757c      mov rax, qword [rbx + 0x3370]
| 0x1408b7583      test rax, rax
| 0x1408b7586      jne 0x1408b7595
| // true: 0x1408b7595  false: 0x1408b7588
| 0x1408b7588      cmp qword [rbx + 0x3378], rbp
| 0x1408b758f      je 0x1408b76b8
| // true: 0x1408b76b8  false: 0x1408b7595
| ; CODE XREF from fcn.1408b7410 @ 0x1408b7586(x)
| 0x1408b7595      cmp dword [rsi], ebp
| 0x1408b7597      je 0x1408b76b8
| // true: 0x1408b76b8  false: 0x1408b759d
| 0x1408b759d      test rax, rax
| 0x1408b75a0      je 0x1408b76b4
| // true: 0x1408b76b4  false: 0x1408b75a6
| 0x1408b75a6      mov rax, qword [rbx + 0x2b30]
| 0x1408b75ad      cmp byte [rax], bpl
| 0x1408b75b0      je 0x1408b76ab
| // true: 0x1408b76ab  false: 0x1408b75b6
| 0x1408b75b6      cmp byte [rax + 1], bpl
| 0x1408b75ba      je 0x1408b76ab
| // true: 0x1408b76ab  false: 0x1408b75c0
| 0x1408b75c0      vxorps xmm1, xmm1, xmm1
| 0x1408b75c4      mov rcx, rbx
| 0x1408b75c7      call fcn.1408b6498
| 0x1408b75cc      cmp byte [rbx + 0x900], bpl
| 0x1408b75d3      je 0x1408b76ab
| // true: 0x1408b76ab  false: 0x1408b75d9
| 0x1408b75d9      mov rcx, qword [rbx + 0x3370]
| 0x1408b75e0      mov rdx, rbx
| 0x1408b75e3      call fcn.1408bf31c
| 0x1408b75e8      mov dil, al
| 0x1408b75eb      test al, al
| 0x1408b75ed      je 0x1408b7612
| // true: 0x1408b7612  false: 0x1408b75ef
| 0x1408b75ef      mov byte [rbx + 0x329c], bpl
| 0x1408b75f6      mov dword [rsi], 1
| 0x1408b75fc      mov rcx, qword [rbx + 0x3370]
| 0x1408b7603      cmp byte [rcx + 0x13c0], bpl
| 0x1408b760a      je 0x1408b7612
| // true: 0x1408b7612  false: 0x1408b760c
| 0x1408b760c      mov word [rsi + 0xb], 0x101                         ; [0x101:2]=0xffff ; 257
| // true: 0x1408b7612
| ; CODE XREFS from fcn.1408b7410 @ 0x1408b75ed(x), 0x1408b760a(x)
| 0x1408b7612      mov rcx, qword [rbx + 0x3380]
| 0x1408b7619      test rcx, rcx
| 0x1408b761c      je 0x1408b762d
| // true: 0x1408b762d  false: 0x1408b761e
| 0x1408b761e      mov rdx, rbx
| 0x1408b7621      mov byte [rcx + 0x13b0], 1
| 0x1408b7628      call fcn.1408befb4
| // true: 0x1408b762d
| ; CODE XREF from fcn.1408b7410 @ 0x1408b761c(x)
| 0x1408b762d      test dil, dil
| 0x1408b7630      je 0x1408b76ab
| // true: 0x1408b76ab  false: 0x1408b7632
| 0x1408b7632      mov rax, qword [rbx + 0x3370]
| 0x1408b7639      cmp byte [rax + 0x13b8], bpl
| 0x1408b7640      jne 0x1408b76ab
| // true: 0x1408b76ab  false: 0x1408b7642
| 0x1408b7642      mov eax, dword [rbx + 0x2b40]
| 0x1408b7648      mov rcx, qword [rbx + 0x2b38]
| 0x1408b764f      imul rdx, rax, 0x3a0                                ; 928
| 0x1408b7656      add rdx, rcx
| 0x1408b7659      jmp 0x1408b76a6
| // true: 0x1408b76a6
| ; CODE XREF from fcn.1408b7410 @ 0x1408b76a9(x)
| 0x1408b765b      cmp byte [rcx + 0x382], bpl
| 0x1408b7662      jne 0x1408b766d
| // true: 0x1408b766d  false: 0x1408b7664
| 0x1408b7664      cmp byte [rcx + 0x381], bpl
| 0x1408b766b      je 0x1408b769f
| // true: 0x1408b769f  false: 0x1408b766d
| ; CODE XREF from fcn.1408b7410 @ 0x1408b7662(x)
| 0x1408b766d      cmp qword [rcx + 0x288], rbp
| 0x1408b7674      jne 0x1408b769f
| // true: 0x1408b769f  false: 0x1408b7676
| 0x1408b7676      cmp qword [rcx + 0x280], rbp
| 0x1408b767d      jne 0x1408b769f
| // true: 0x1408b769f  false: 0x1408b767f
| 0x1408b767f      vmovups ymm0, ymmword [rcx + 0x200]                 ; 0x1408b7686
| 0x1408b7687      vmovups xmm1, xmmword [rcx + 0x220]                 ; 0x1408b768e
| 0x1408b768f      vmovups ymmword [rcx + 0x140], ymm0
| 0x1408b7697      vmovups xmmword [rcx + 0x160], xmm1
| // true: 0x1408b769f
| ; CODE XREFS from fcn.1408b7410 @ 0x1408b766b(x), 0x1408b7674(x), 0x1408b767d(x)
| 0x1408b769f      add rcx, 0x3a0                                      ; 928
| // true: 0x1408b76a6
| ; CODE XREF from fcn.1408b7410 @ 0x1408b7659(x)
| 0x1408b76a6      cmp rcx, rdx
| 0x1408b76a9      jne 0x1408b765b
| // true: 0x1408b765b  false: 0x1408b76ab
| ; CODE XREFS from fcn.1408b7410 @ 0x1408b75b0(x), 0x1408b75ba(x), 0x1408b75d3(x), 0x1408b7630(x), 0x1408b7640(x)
| 0x1408b76ab      mov qword [rbx + 0x3370], rbp
| 0x1408b76b2      jmp 0x1408b76b8
| // true: 0x1408b76b8
| ; CODE XREF from fcn.1408b7410 @ 0x1408b75a0(x)
| 0x1408b76b4      mov byte [rsi + 0xa], 1
| // true: 0x1408b76b8
| ; CODE XREFS from fcn.1408b7410 @ 0x1408b758f(x), 0x1408b7597(x), 0x1408b76b2(x)
| 0x1408b76b8      cmp qword [rbx + 0x3388], rbp
| 0x1408b76bf      je 0x1408b76cf
| // true: 0x1408b76cf  false: 0x1408b76c1
| 0x1408b76c1      mov rdx, rsi
| 0x1408b76c4      mov rcx, rbx
| 0x1408b76c7      vzeroupper
| 0x1408b76ca      call fcn.1408b7ad0
| // true: 0x1408b76cf
| ; CODE XREF from fcn.1408b7410 @ 0x1408b76bf(x)
| 0x1408b76cf      mov dword [rbx + 0x8d8], ebp
| 0x1408b76d5      mov byte [rbx + 0x2b1d], bpl
| 0x1408b76dc      vzeroupper
| 0x1408b76df      mov rbx, qword [arg_40h]
| 0x1408b76e4      mov rbp, qword [arg_48h]
| 0x1408b76e9      mov rsi, qword [arg_50h]
| 0x1408b76ee      mov rdi, qword [arg_58h]
| 0x1408b76f3      vmovaps xmm6, xmmword [rsp + 0x20]
| 0x1408b76f9      add rsp, 0x30
| 0x1408b76fd      pop r14
\ 0x1408b76ff      ret

