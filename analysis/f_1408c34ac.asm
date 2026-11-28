  ; CALL XREFS from fcn.1408c3634 @ 0x1408c36ef(x), 0x1408c384e(x)
  ; CALL XREFS from fcn.1408c38f8 @ 0x1408c392c(x), 0x1408c3993(x)
  ; CALL XREF from fcn.1408d20a0 @ 0x1408d21f9(x)
/ 391: fcn.1408c34ac (int64_t arg_50h, int64_t arg_58h, int64_t arg_60h);
| `- args(sp[0x8..0x18]) vars(4:sp[0x10..0x28])
| 0x1408c34ac      mov rax, rsp
| 0x1408c34af      mov qword [rax + 8], rbx
| 0x1408c34b3      mov qword [rax + 0x10], rbp
| 0x1408c34b7      mov qword [rax + 0x18], rsi
| 0x1408c34bb      push rdi
| 0x1408c34bc      sub rsp, 0x40
| 0x1408c34c0      vmovss dword [rcx + 0xa8], xmm1
| 0x1408c34c8      mov rbx, rcx
| 0x1408c34cb      vmovaps xmmword [rax - 0x18], xmm6
| 0x1408c34d0      lea rsi, [rcx + 0x40]
| 0x1408c34d4      mov rbp, r8
| 0x1408c34d7      mov rcx, r8
| 0x1408c34da      vmovaps xmm6, xmm1
| 0x1408c34de      call fcn.140d570a0
| 0x1408c34e3      xor r8d, r8d
| 0x1408c34e6      mov rcx, rsi
| 0x1408c34e9      mov rdx, qword [rax]
| 0x1408c34ec      mov eax, dword [rax + 8]
| 0x1408c34ef      mov qword [var_20h], rdx
| 0x1408c34f4      lea rdx, [var_20h]
| 0x1408c34f9      mov dword [var_50h], eax
| 0x1408c34fd      call fcn.1408c93f8
| 0x1408c3502      cmp byte [rsi + 0x719], 0
| 0x1408c3509      je 0x1408c3565
| // true: 0x1408c3565  false: 0x1408c350b
| 0x1408c350b      mov rdx, qword [rsi + 0x6d8]
| 0x1408c3512      test rdx, rdx
| 0x1408c3515      je 0x1408c352a
| // true: 0x1408c352a  false: 0x1408c3517
| 0x1408c3517      mov eax, dword [rsi + 0x6d0]
| 0x1408c351d      lea rcx, [rax + rax*2]
| 0x1408c3521      shl rcx, 4
| 0x1408c3525      add rcx, rdx
| 0x1408c3528      jmp 0x1408c352e
| // true: 0x1408c352e
| ; CODE XREF from fcn.1408c34ac @ 0x1408c3515(x)
| 0x1408c352a      xor ecx, ecx
| 0x1408c352c      xor edx, edx
| // true: 0x1408c352e
| ; CODE XREF from fcn.1408c34ac @ 0x1408c3528(x)
| 0x1408c352e      sub rcx, rdx
| 0x1408c3531      mov qword [var_20h], rdx
| 0x1408c3536      movabs rax, 0x2aaaaaaaaaaaaaab
| 0x1408c3540      mov r8b, 1
| 0x1408c3543      imul rcx
| 0x1408c3546      mov rcx, rsi
| 0x1408c3549      sar rdx, 3
| 0x1408c354d      mov rax, rdx
| 0x1408c3550      shr rax, 0x3f
| 0x1408c3554      add rdx, rax
| 0x1408c3557      mov dword [var_50h], edx
| 0x1408c355b      lea rdx, [var_20h]
| 0x1408c3560      call fcn.1408c93f8
| // true: 0x1408c3565
| ; CODE XREF from fcn.1408c34ac @ 0x1408c3509(x)
| 0x1408c3565      cmp byte [rbx + 0x3c30], 0
| 0x1408c356c      lea rdi, [rbx + 0x7a0]
| 0x1408c3573      je 0x1408c35c4
| // true: 0x1408c35c4  false: 0x1408c3575
| 0x1408c3575      mov rcx, rbx
| 0x1408c3578      call fcn.1408c3b18
| 0x1408c357d      mov r8b, byte [rbx + 0x3c32]
| 0x1408c3584      mov rcx, rdi
| 0x1408c3587      vmovaps xmm1, xmm6
| 0x1408c358b      call fcn.1408b6e24
| 0x1408c3590      cmp byte [rbx + 0x3c31], 0
| 0x1408c3597      je 0x1408c35d4
| // true: 0x1408c35d4  false: 0x1408c3599
| 0x1408c3599      vmovss xmm2, dword [rbx + 0x3270]                   ; 0x1408c35a0
| 0x1408c35a1      vmovups xmm1, xmmword [0x141283a40]                 ; 0x1408c35a8
| 0x1408c35a9      vmovss xmm0, dword [global.0x14164dca4]             ; 0x1408c35b0
| 0x1408c35b1      vandnps xmm3, xmm1, xmm2
| 0x1408c35b5      vcomiss xmm0, xmm3
| 0x1408c35b9      jb 0x1408c35d4
| // true: 0x1408c35d4  false: 0x1408c35bb
| 0x1408c35bb      mov byte [rbx + 0x3c30], 0
| 0x1408c35c2      jmp 0x1408c35d4
| // true: 0x1408c35d4
| ; CODE XREF from fcn.1408c34ac @ 0x1408c3573(x)
| 0x1408c35c4      mov rcx, rdi
| 0x1408c35c7      call fcn.1408b8e94
| 0x1408c35cc      mov rcx, rdi
| 0x1408c35cf      call fcn.1408bab1c
| // true: 0x1408c35d4
| ; CODE XREFS from fcn.1408c34ac @ 0x1408c3597(x), 0x1408c35b9(x), 0x1408c35c2(x)
| 0x1408c35d4      mov rdx, rbp
| 0x1408c35d7      mov rcx, rsi
| 0x1408c35da      call fcn.1408c9780
| 0x1408c35df      cmp byte [rbx + 0x630], 0
| 0x1408c35e6      je 0x1408c3610
| // true: 0x1408c3610  false: 0x1408c35e8
| 0x1408c35e8      mov al, byte [rbx + 0x631]
| 0x1408c35ee      lea rcx, [rbx + 0x200]
| 0x1408c35f5      cmp byte [rcx + 0x18], 0
| 0x1408c35f9      mov byte [rbx + 0x630], 0
| 0x1408c3600      je 0x1408c360b
| // true: 0x1408c360b  false: 0x1408c3602
| 0x1408c3602      cmp byte [rcx + 0x14], 0
| 0x1408c3606      je 0x1408c360b
| // true: 0x1408c360b  false: 0x1408c3608
| 0x1408c3608      mov byte [rcx + 0x15], al
| // true: 0x1408c360b
| ; CODE XREFS from fcn.1408c34ac @ 0x1408c3600(x), 0x1408c3606(x)
| 0x1408c360b      call fcn.1408d06a4
| // true: 0x1408c3610
| ; CODE XREF from fcn.1408c34ac @ 0x1408c35e6(x)
| 0x1408c3610      and word [rbx + 0x758], 0
| 0x1408c3618      mov rbx, qword [arg_50h]
| 0x1408c361d      mov rbp, qword [arg_58h]
| 0x1408c3622      mov rsi, qword [arg_60h]
| 0x1408c3627      vmovaps xmm6, xmmword [rsp + 0x30]
| 0x1408c362d      add rsp, 0x40
| 0x1408c3631      pop rdi
\ 0x1408c3632      ret

