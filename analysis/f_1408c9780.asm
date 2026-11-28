  ; CALL XREF from fcn.1408c34ac @ 0x1408c35da(x)
/ 949: fcn.1408c9780 (int64_t arg_8h);
| `- args(sp[0x8..0x8]) vars(4:sp[0x38..0xb8])
| 0x1408c9780      mov rax, rsp
| 0x1408c9783      mov qword [rax + 0x18], rbx
| 0x1408c9787      push rbp
| 0x1408c9788      push rsi
| 0x1408c9789      push rdi
| 0x1408c978a      push r12
| 0x1408c978c      push r13
| 0x1408c978e      push r14
| 0x1408c9790      push r15
| 0x1408c9792      sub rsp, 0xa0
| 0x1408c9799      vmovaps xmmword [rax - 0x48], xmm6
| 0x1408c979e      vmovaps xmmword [rax - 0x58], xmm7
| 0x1408c97a3      mov rax, qword [global.0x14170f048]                 ; [0x14170f048:8]=0x2b992ddfa232 ; "2\xa2\xdf-\x99+"
| 0x1408c97aa      xor rax, rsp
| 0x1408c97ad      mov qword [var_70h], rax
| 0x1408c97b2      mov rbx, qword [rcx + 0x10]
| 0x1408c97b6      mov rbp, rcx
| 0x1408c97b9      mov rcx, rdx
| 0x1408c97bc      mov rdi, rdx
| 0x1408c97bf      call fcn.140d57080
| 0x1408c97c4      lea rcx, [var_20h]
| 0x1408c97c9      mov r15, rax
| 0x1408c97cc      movsxd r14, dword [rax + 8]
| 0x1408c97d0      mov edx, r14d
| 0x1408c97d3      call fcn.1408769e8
| 0x1408c97d8      mov rcx, rdi
| 0x1408c97db      call fcn.140d56d50
| 0x1408c97e0      mov rdi, qword [rbx + 0x2b38]
| 0x1408c97e7      xor r13d, r13d
| 0x1408c97ea      mov ecx, dword [rbx + 0x2b40]
| 0x1408c97f0      mov r12, rax
| 0x1408c97f3      imul rsi, rcx, 0x3a0                                ; 928
| 0x1408c97fa      add rsi, rdi
| 0x1408c97fd      cmp rdi, rsi
| 0x1408c9800      je 0x1408c9909
| // true: 0x1408c9909  false: 0x1408c9806
| 0x1408c9806      lea rbx, [rdi + 0x218]
| // true: 0x1408c980d
| ; CODE XREF from fcn.1408c9780 @ 0x1408c9903(x)
| 0x1408c980d      cmp byte [rbx + 0x16e], r13b
| 0x1408c9814      je 0x1408c98f2
| // true: 0x1408c98f2  false: 0x1408c981a
| 0x1408c981a      movsxd rax, dword [rbx + 0x8c]
| 0x1408c9821      cmp eax, dword [global.0x14175fba0]                 ; [0x14175fba0:4]=-1
| 0x1408c9827      je 0x1408c98f2
| // true: 0x1408c98f2  false: 0x1408c982d
| 0x1408c982d      vmovdqu xmm2, xmmword [rbx - 0x18]                  ; 0x1408c9831
| 0x1408c9832      vshufps xmm0, xmm2, xmm2, 0x55
| 0x1408c9837      vshufps xmm1, xmm2, xmm2, 0xaa
| 0x1408c983c      vmovaps xmm4, xmm2
| 0x1408c9840      vinsertps xmm4, xmm2, xmm0, 0x10
| 0x1408c9846      vinsertps xmm4, xmm4, xmm1, 0x20
| 0x1408c984c      vshufps xmm2, xmm2, xmm2, 0xff
| 0x1408c9851      vinsertps xmm4, xmm4, xmm2, 0x30
| 0x1408c9857      vmulps xmm1, xmm4, xmm4
| 0x1408c985b      vpermilps xmm0, xmm1, 0xb1
| 0x1408c9861      vaddps xmm2, xmm0, xmm1
| 0x1408c9865      vpermilps xmm1, xmm2, 0x4e
| 0x1408c986b      vaddps xmm0, xmm1, xmm2
| 0x1408c986f      vmovsd xmm2, qword [rbx + 8]                        ; 0x1408c9873
| 0x1408c9874      vinsertps xmm2, xmm2, dword [rbx + 0x10], 0x20
| 0x1408c987b      vrsqrtps xmm3, xmm0
| 0x1408c987f      vmulps xmm1, xmm3, xmm0
| 0x1408c9883      vmulps xmm0, xmm3, xmmword [0x141283af0]
| 0x1408c988b      vfnmadd213ps xmm1, xmm3, xmmword [0x141283ae0]
| 0x1408c9894      lea rcx, [rax + rax*2]
| 0x1408c9898      shl rcx, 4
| 0x1408c989c      add rcx, qword [r12]
| 0x1408c98a0      vmulps xmm1, xmm1, xmm0
| 0x1408c98a4      vmovsd xmm0, qword [rbx - 8]                        ; 0x1408c98a8
| 0x1408c98a9      vinsertps xmm0, xmm0, dword [rbx], 0x20
| 0x1408c98af      vmovups xmmword [rcx], xmm0
| 0x1408c98b3      vmovups xmmword [rcx + 0x20], xmm2
| 0x1408c98b8      vmulps xmm4, xmm1, xmm4
| 0x1408c98bc      vmovups xmmword [rcx + 0x10], xmm4
| 0x1408c98c1      mov eax, dword [rbx + 0x8c]
| 0x1408c98c7      mov rdx, qword [var_28h]
| 0x1408c98cc      mov ecx, eax
| 0x1408c98ce      mov r8d, eax
| 0x1408c98d1      and ecx, 0x3f                                       ; 63
| 0x1408c98d4      shr r8, 6
| 0x1408c98d8      mov rax, qword [rdx + r8*8]
| 0x1408c98dc      bts rax, rcx
| 0x1408c98e0      mov rcx, rbp
| 0x1408c98e3      mov qword [rdx + r8*8], rax
| 0x1408c98e7      mov edx, dword [rbx + 0x8c]
| 0x1408c98ed      call fcn.1408cac04
| // true: 0x1408c98f2
| ; CODE XREFS from fcn.1408c9780 @ 0x1408c9814(x), 0x1408c9827(x)
| 0x1408c98f2      add rdi, 0x3a0                                      ; 928
| 0x1408c98f9      add rbx, 0x3a0                                      ; 928
| 0x1408c9900      cmp rdi, rsi
| 0x1408c9903      jne 0x1408c980d
| // true: 0x1408c980d  false: 0x1408c9909
| ; CODE XREF from fcn.1408c9780 @ 0x1408c9800(x)
| 0x1408c9909      mov r11, qword [arg_8h]
| 0x1408c990d      mov rax, qword [r11]
| 0x1408c9910      test rax, rax
| 0x1408c9913      je 0x1408c991b
| // true: 0x1408c991b  false: 0x1408c9915
| 0x1408c9915      mov r11, qword [rax + 8]
| 0x1408c9919      jmp 0x1408c9930
| // true: 0x1408c9930
| ; CODE XREF from fcn.1408c9780 @ 0x1408c9913(x)
| 0x1408c991b      mov r11, qword [r11 + 8]
| 0x1408c991f      test r11, r11
| 0x1408c9922      je 0x1408c992d
| // true: 0x1408c992d  false: 0x1408c9924
| 0x1408c9924      mov r11, qword [r11 + 0x3c0]
| 0x1408c992b      jmp 0x1408c9930
| // true: 0x1408c9930
| ; CODE XREF from fcn.1408c9780 @ 0x1408c9922(x)
| 0x1408c992d      mov r11, r13
| // true: 0x1408c9930
| ; CODE XREFS from fcn.1408c9780 @ 0x1408c9919(x), 0x1408c992b(x)
| 0x1408c9930      mov r10d, r13d
| 0x1408c9933      mov rsi, r14
| 0x1408c9936      test r14d, r14d
| 0x1408c9939      jle 0x1408c9af7
| // true: 0x1408c9af7  false: 0x1408c993f
| 0x1408c993f      mov r8, qword [var_28h]
| 0x1408c9944      mov r9, r13
| 0x1408c9947      mov rdi, r13
| // true: 0x1408c994a
| ; CODE XREF from fcn.1408c9780 @ 0x1408c9af1(x)
| 0x1408c994a      mov r14d, r10d
| 0x1408c994d      mov ebx, r10d
| 0x1408c9950      shr rbx, 6
| 0x1408c9954      and r14d, 0x3f                                      ; 63
| 0x1408c9958      mov rax, qword [r8 + rbx*8]
| 0x1408c995c      bt rax, r14
| 0x1408c9960      jb 0x1408c9ae4
| // true: 0x1408c9ae4  false: 0x1408c9966
| 0x1408c9966      mov rax, qword [r11 + 0x20]
| 0x1408c996a      movsx rbp, word [rax + r9*2]
| 0x1408c996f      test bp, bp
| 0x1408c9972      js 0x1408c9ae4
| // true: 0x1408c9ae4  false: 0x1408c9978
| 0x1408c9978      xor edx, edx
| 0x1408c997a      mov eax, ebp
| 0x1408c997c      lea ecx, [rdx + 0x40]
| 0x1408c997f      div ecx
| 0x1408c9981      mov ecx, edx
| 0x1408c9983      mov rax, qword [r8 + rax*8]
| 0x1408c9987      bt rax, rcx
| 0x1408c998b      jae 0x1408c9ae4
| // true: 0x1408c9ae4  false: 0x1408c9991
| 0x1408c9991      mov r8, qword [r15]
| 0x1408c9994      lea rcx, [rbp*2]
| 0x1408c999c      mov rdx, qword [r12]
| 0x1408c99a0      add rcx, rbp
| 0x1408c99a3      shl rcx, 4
| 0x1408c99a7      mov eax, 0x8000
| 0x1408c99ac      add rcx, rdx
| 0x1408c99af      vmovups xmm4, xmmword [rdi + r8]                    ; 0x1408c99b4
| 0x1408c99b5      vmovups xmm6, xmmword [rcx + 0x10]                  ; 0x1408c99b9
| 0x1408c99ba      vmulps xmm3, xmm4, xmm6
| 0x1408c99be      vpermilps xmm7, xmm6, 0xff
| 0x1408c99c4      vpermilps xmm1, xmm3, 0x55
| 0x1408c99ca      vmovups xmm0, xmm7
| 0x1408c99ce      vfmsub213ps xmm0, xmm7, xmmword [0x14170f230]
| 0x1408c99d7      vmulps xmm5, xmm0, xmm4
| 0x1408c99db      vpermilps xmm0, xmm3, 0
| 0x1408c99e1      vaddps xmm2, xmm1, xmm0
| 0x1408c99e5      vpermilps xmm1, xmm3, 0xaa
| 0x1408c99eb      vaddps xmm3, xmm2, xmm1
| 0x1408c99ef      vfmadd231ps xmm5, xmm3, xmm6
| 0x1408c99f4      vpermilps xmm1, xmm4, 0xc9
| 0x1408c99fa      vpermilps xmm0, xmm6, 0xc9
| 0x1408c9a00      vmulps xmm2, xmm0, xmm4
| 0x1408c9a04      vfmsub231ps xmm2, xmm1, xmm6
| 0x1408c9a09      vpermilps xmm0, xmm2, 0xc9
| 0x1408c9a0f      vfmadd231ps xmm5, xmm0, xmm7
| 0x1408c9a14      vaddps xmm0, xmm5, xmm5
| 0x1408c9a18      vaddps xmm1, xmm0, xmmword [rcx]
| 0x1408c9a1c      vmovups xmmword [rdi + rdx], xmm1
| 0x1408c9a21      vpermilps xmm6, xmmword [rcx + 0x10], 0x78
| 0x1408c9a28      vpermilps xmm7, xmmword [rcx + 0x10], 0x87
| 0x1408c9a2f      vpermilps xmm3, xmmword [rdi + r8 + 0x10], 0x63
| 0x1408c9a37      vpermilps xmm5, xmmword [rdi + r8 + 0x10], 0x9c
| 0x1408c9a3f      vpxor xmm0, xmm0, xmm0
| 0x1408c9a43      vpinsrw xmm0, xmm0, eax, 1
| 0x1408c9a48      vpshufd xmm4, xmm0, 0x40
| 0x1408c9a4d      vmulps xmm0, xmm3, xmm6
| 0x1408c9a51      vfmadd231ps xmm0, xmm5, xmm7
| 0x1408c9a56      vmulps xmm1, xmm5, xmm6
| 0x1408c9a5a      vfmsub231ps xmm1, xmm3, xmm7
| 0x1408c9a5f      vpermilps xmm2, xmm1, 0x1b
| 0x1408c9a65      vsubps xmm0, xmm2, xmm0
| 0x1408c9a69      vxorps xmm1, xmm0, xmm4
| 0x1408c9a6d      vmovups xmmword [rdi + rdx + 0x10], xmm1
| 0x1408c9a73      vmovups xmm2, xmmword [rcx + 0x20]                  ; 0x1408c9a77
| 0x1408c9a78      vmulps xmm0, xmm2, xmmword [rdi + r8 + 0x20]
| 0x1408c9a7f      vmovups xmmword [rdi + rdx + 0x20], xmm0
| 0x1408c9a85      mov rax, qword [r12]
| 0x1408c9a89      vmovups xmm4, xmmword [rdi + rax + 0x10]            ; 0x1408c9a8e
| 0x1408c9a8f      vmulps xmm1, xmm4, xmm4
| 0x1408c9a93      vpermilps xmm0, xmm1, 0xb1
| 0x1408c9a99      vaddps xmm2, xmm0, xmm1
| 0x1408c9a9d      vpermilps xmm1, xmm2, 0x4e
| 0x1408c9aa3      vaddps xmm0, xmm1, xmm2
| 0x1408c9aa7      vrsqrtps xmm3, xmm0
| 0x1408c9aab      vmulps xmm1, xmm3, xmm0
| 0x1408c9aaf      vfnmadd213ps xmm1, xmm3, xmmword [0x141283ae0]
| 0x1408c9ab8      vmulps xmm0, xmm3, xmmword [0x141283af0]
| 0x1408c9ac0      vmulps xmm1, xmm1, xmm0
| 0x1408c9ac4      vmulps xmm2, xmm1, xmm4
| 0x1408c9ac8      vmovups xmmword [rdi + rax + 0x10], xmm2
| 0x1408c9ace      mov rdx, qword [var_28h]
| 0x1408c9ad3      mov rcx, qword [rdx + rbx*8]
| 0x1408c9ad7      bts rcx, r14
| 0x1408c9adb      mov qword [rdx + rbx*8], rcx
| 0x1408c9adf      mov r8, qword [var_28h]
| // true: 0x1408c9ae4
| ; CODE XREFS from fcn.1408c9780 @ 0x1408c9960(x), 0x1408c9972(x), 0x1408c998b(x)
| 0x1408c9ae4      inc r10d
| 0x1408c9ae7      inc r9
| 0x1408c9aea      add rdi, 0x30                                       ; 48
| 0x1408c9aee      cmp r9, rsi
| 0x1408c9af1      jl 0x1408c994a
| // true: 0x1408c994a  false: 0x1408c9af7
| ; CODE XREF from fcn.1408c9780 @ 0x1408c9939(x)
| 0x1408c9af7      lea rcx, [var_20h]
| 0x1408c9afc      call fcn.140857bd4
| 0x1408c9b01      mov rcx, qword [var_70h]
| 0x1408c9b06      xor rcx, rsp
| 0x1408c9b09      call fcn.140c4ca80
| 0x1408c9b0e      lea r11, [var_a0h]
| 0x1408c9b16      mov rbx, qword [r11 + 0x50]
| 0x1408c9b1a      vmovaps xmm6, xmmword [r11 - 0x10]
| 0x1408c9b20      vmovaps xmm7, xmmword [r11 - 0x20]
| 0x1408c9b26      mov rsp, r11
| 0x1408c9b29      pop r15
| 0x1408c9b2b      pop r14
| 0x1408c9b2d      pop r13
| 0x1408c9b2f      pop r12
| 0x1408c9b31      pop rdi
| 0x1408c9b32      pop rsi
| 0x1408c9b33      pop rbp
\ 0x1408c9b34      ret

