  ; CALL XREF from fcn.1408d20a0 @ 0x1408d21eb(x)
/ 706: fcn.1408c3634 (int64_t arg_40h, int64_t arg_60h, int64_t arg_68h, int64_t arg_70h, int64_t arg_78h, int64_t arg_60h_2);
| `- args(sp[0x8..0x68]) vars(4:sp[0x8..0x20])
| 0x1408c3634      mov rax, rsp
| 0x1408c3637      mov qword [rax + 0x10], rbx
| 0x1408c363b      mov qword [rax + 0x18], rbp
| 0x1408c363f      mov qword [rax + 0x20], rsi
| 0x1408c3643      push rdi
| 0x1408c3644      push r14
| 0x1408c3646      push r15
| 0x1408c3648      sub rsp, 0x40
| 0x1408c364c      vmovaps xmmword [rax - 0x28], xmm6
| 0x1408c3651      xor r14d, r14d
| 0x1408c3654      mov r15, r8
| 0x1408c3657      vmovaps xmmword [rax - 0x38], xmm7
| 0x1408c365c      mov rbp, rcx
| 0x1408c365f      vmovaps xmm6, xmm1
| 0x1408c3663      cmp byte [rcx + 0x3d6f], r14b
| 0x1408c366a      je 0x1408c36a2
| // true: 0x1408c36a2  false: 0x1408c366c
| 0x1408c366c      mov rax, qword [r8]
| 0x1408c366f      mov edx, r14d
| 0x1408c3672      mov r8d, dword [rax + 0x38]
| 0x1408c3676      mov rax, qword [global.0x142744f98]                 ; [0x142744f98:8]=0
| 0x1408c367d      test rax, rax
| 0x1408c3680      je 0x1408c3689
| // true: 0x1408c3689  false: 0x1408c3682
| 0x1408c3682      mov rdx, qword [rax + 0x358]
| // true: 0x1408c3689
| ; CODE XREF from fcn.1408c3634 @ 0x1408c3680(x)
| 0x1408c3689      lea rdi, [rcx + 0x3c38]
| 0x1408c3690      mov rcx, rdi
| 0x1408c3693      call fcn.1408c090c
| 0x1408c3698      test al, al
| 0x1408c369a      je 0x1408c38d1
| // true: 0x1408c38d1  false: 0x1408c36a0
| 0x1408c36a0      jmp 0x1408c36a9
| // true: 0x1408c36a9
| ; CODE XREF from fcn.1408c3634 @ 0x1408c366a(x)
| 0x1408c36a2      lea rdi, [rcx + 0x3c38]
| // true: 0x1408c36a9
| ; CODE XREF from fcn.1408c3634 @ 0x1408c36a0(x)
| 0x1408c36a9      cmp byte [rbp + 0x3d6e], r14b
| 0x1408c36b0      je 0x1408c37b8
| // true: 0x1408c37b8  false: 0x1408c36b6
| 0x1408c36b6      mov rcx, qword [global.0x142744f98]                 ; [0x142744f98:8]=0
| 0x1408c36bd      test rcx, rcx
| 0x1408c36c0      jne 0x1408c36c7
| // true: 0x1408c36c7  false: 0x1408c36c2
| 0x1408c36c2      mov rax, r14
| 0x1408c36c5      jmp 0x1408c36cc
| // true: 0x1408c36cc
| ; CODE XREF from fcn.1408c3634 @ 0x1408c36c0(x)
| 0x1408c36c7      call fcn.14085c500
| // true: 0x1408c36cc
| ; CODE XREF from fcn.1408c3634 @ 0x1408c36c5(x)
| 0x1408c36cc      mov rcx, qword [r15]
| 0x1408c36cf      mov rdx, rax
| 0x1408c36d2      call fcn.14085f35c
| 0x1408c36d7      mov rdx, r15
| 0x1408c36da      mov rcx, rax
| 0x1408c36dd      mov rsi, rax
| 0x1408c36e0      call fcn.140878524
| 0x1408c36e5      mov r8, rsi
| 0x1408c36e8      mov rcx, rbp
| 0x1408c36eb      vmovaps xmm1, xmm6
| 0x1408c36ef      call fcn.1408c34ac
| 0x1408c36f4      movzx ecx, byte [rbp + 0x3d6c]
| 0x1408c36fb      movzx edx, byte [rbp + 0x3d6d]
| 0x1408c3702      mov byte [rbp + 0x3d6d], cl
| 0x1408c3708      mov byte [rbp + 0x3d6c], dl
| 0x1408c370e      mov r8, qword [rbp + 0x3c40]
| 0x1408c3715      lea rdi, [rcx + rcx*4]
| 0x1408c3719      lea rcx, [rdx + rdx*4]
| 0x1408c371d      shl rdi, 4
| 0x1408c3721      add rcx, rcx
| 0x1408c3724      add rdi, r8
| 0x1408c3727      mov rdx, rsi
| 0x1408c372a      vaddss xmm0, xmm6, dword [r8 + rcx*8 + 0x48]
| 0x1408c3731      mov r8, rdi
| 0x1408c3734      lea rcx, [arg_40h]
| 0x1408c3738      vmovss dword [rdi + 0x48], xmm0
| 0x1408c373d      call fcn.1408c9b38
| 0x1408c3742      lea rcx, [arg_60h_2]
| 0x1408c3747      mov qword [arg_60h_2], rsi
| 0x1408c374c      call fcn.14085f480
| 0x1408c3751      mov r8, r15
| 0x1408c3754      lea rcx, [arg_40h]
| 0x1408c3758      mov rdx, rdi
| 0x1408c375b      call fcn.1408c9ccc
| 0x1408c3760      mov rcx, qword [rbp + 0x3c40]
| 0x1408c3767      movzx eax, byte [rbp + 0x3d6d]
| 0x1408c376e      vaddss xmm0, xmm6, dword [rbp + 0x3d68]
| 0x1408c3776      vmovss dword [rbp + 0x3d68], xmm0
| 0x1408c377e      mov byte [rbp + 0x3d6e], r14b
| 0x1408c3785      lea rdi, [rax + rax*4]
| 0x1408c3789      movzx eax, byte [rbp + 0x3d6c]
| 0x1408c3790      shl rdi, 4
| 0x1408c3794      add rdi, rcx
| 0x1408c3797      mov rdx, rdi
| 0x1408c379a      lea rbx, [rax + rax*4]
| 0x1408c379e      shl rbx, 4
| 0x1408c37a2      add rbx, rcx
| 0x1408c37a5      mov rcx, rbx
| 0x1408c37a8      call fcn.1408d80d8
| 0x1408c37ad      mov eax, dword [rdi + 0x48]
| 0x1408c37b0      mov dword [rbx + 0x48], eax
| 0x1408c37b3      jmp 0x1408c38d1
| // true: 0x1408c38d1
| ; CODE XREF from fcn.1408c3634 @ 0x1408c36b0(x)
| 0x1408c37b8      movzx eax, byte [rbp + 0x3d6d]
| 0x1408c37bf      vaddss xmm0, xmm6, dword [rbp + 0x3d68]
| 0x1408c37c7      lea rcx, [rax + rax*4]
| 0x1408c37cb      mov rax, qword [rbp + 0x3c40]
| 0x1408c37d2      add rcx, rcx
| 0x1408c37d5      vcomiss xmm0, dword [rax + rcx*8 + 0x48]
| 0x1408c37db      seta al
| 0x1408c37de      test al, al
| 0x1408c37e0      je 0x1408c38b3
| // true: 0x1408c38b3  false: 0x1408c37e6
| 0x1408c37e6      mov eax, dword [rbp + 0x3c34]
| 0x1408c37ec      test eax, eax
| 0x1408c37ee      je 0x1408c37ff
| // true: 0x1408c37ff  false: 0x1408c37f0
| 0x1408c37f0      cmp eax, 1                                          ; reloc.WS2_32.dll_accept
| 0x1408c37f3      je 0x1408c37ff
| // true: 0x1408c37ff  false: 0x1408c37f5
| 0x1408c37f5      vmovss xmm1, dword [global.0x14164e710]             ; 0x1408c37fc
| 0x1408c37fd      jmp 0x1408c3807
| // true: 0x1408c3807
| ; CODE XREFS from fcn.1408c3634 @ 0x1408c37ee(x), 0x1408c37f3(x)
| 0x1408c37ff      vmovss xmm1, dword [global.0x14164e77c]             ; 0x1408c3806
| // true: 0x1408c3807
| ; CODE XREF from fcn.1408c3634 @ 0x1408c37fd(x)
| 0x1408c3807      vmovss xmm0, dword [global.0x14164e26c]             ; 0x1408c380e
| 0x1408c380f      mov rcx, qword [global.0x142744f98]                 ; [0x142744f98:8]=0
| 0x1408c3816      vdivss xmm1, xmm0, xmm1
| 0x1408c381a      vmaxss xmm7, xmm6, xmm1
| 0x1408c381e      test rcx, rcx
| 0x1408c3821      je 0x1408c382b
| // true: 0x1408c382b  false: 0x1408c3823
| 0x1408c3823      call fcn.14085c500
| 0x1408c3828      mov r14, rax
| // true: 0x1408c382b
| ; CODE XREF from fcn.1408c3634 @ 0x1408c3821(x)
| 0x1408c382b      mov rcx, qword [r15]
| 0x1408c382e      mov rdx, r14
| 0x1408c3831      call fcn.14085f35c
| 0x1408c3836      mov rdx, r15
| 0x1408c3839      mov rcx, rax
| 0x1408c383c      mov rbx, rax
| 0x1408c383f      call fcn.140878524
| 0x1408c3844      mov r8, rbx
| 0x1408c3847      mov rcx, rbp
| 0x1408c384a      vmovaps xmm1, xmm7
| 0x1408c384e      call fcn.1408c34ac
| 0x1408c3853      movzx ecx, byte [rbp + 0x3d6c]
| 0x1408c385a      movzx edx, byte [rbp + 0x3d6d]
| 0x1408c3861      mov byte [rbp + 0x3d6d], cl
| 0x1408c3867      mov byte [rbp + 0x3d6c], dl
| 0x1408c386d      mov r9, qword [rbp + 0x3c40]
| 0x1408c3874      lea r8, [rcx + rcx*4]
| 0x1408c3878      lea rcx, [rdx + rdx*4]
| 0x1408c387c      shl r8, 4
| 0x1408c3880      add rcx, rcx
| 0x1408c3883      add r8, r9
| 0x1408c3886      add rbp, 0x40                                       ; 64
| 0x1408c388a      mov rdx, rbx
| 0x1408c388d      vaddss xmm0, xmm7, dword [r9 + rcx*8 + 0x48]
| 0x1408c3894      mov rcx, rbp
| 0x1408c3897      vmovss dword [r8 + 0x48], xmm0
| 0x1408c389d      call fcn.1408c9b38
| 0x1408c38a2      lea rcx, [arg_60h]
| 0x1408c38a7      mov qword [arg_60h], rbx
| 0x1408c38ac      call fcn.14085f480
| 0x1408c38b1      jmp 0x1408c38b7
| // true: 0x1408c38b7
| ; CODE XREF from fcn.1408c3634 @ 0x1408c37e0(x)
| 0x1408c38b3      add rbp, 0x40                                       ; 64
| // true: 0x1408c38b7
| ; CODE XREF from fcn.1408c3634 @ 0x1408c38b1(x)
| 0x1408c38b7      vmovaps xmm1, xmm6
| 0x1408c38bb      mov rcx, rdi
| 0x1408c38be      call fcn.1408c0998
| 0x1408c38c3      mov r8, r15
| 0x1408c38c6      mov rdx, rax
| 0x1408c38c9      mov rcx, rbp
| 0x1408c38cc      call fcn.1408c9ccc
| // true: 0x1408c38d1
| ; CODE XREFS from fcn.1408c3634 @ 0x1408c369a(x), 0x1408c37b3(x)
| 0x1408c38d1      mov rbx, qword [arg_68h]
| 0x1408c38d6      mov rbp, qword [arg_70h]
| 0x1408c38db      mov rsi, qword [arg_78h]
| 0x1408c38e0      vmovaps xmm6, xmmword [rsp + 0x30]
| 0x1408c38e6      vmovaps xmm7, xmmword [rsp + 0x20]
| 0x1408c38ec      add rsp, 0x40
| 0x1408c38f0      pop r15
| 0x1408c38f2      pop r14
| 0x1408c38f4      pop rdi
\ 0x1408c38f5      ret

