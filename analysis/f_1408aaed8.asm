  ; CALL XREFS from fcn.1408aa03c @ 0x1408aa34b(x), 0x1408aa513(x)
/ 358: fcn.1408aaed8 ();
| afv: vars(5:sp[0x18..0x78])
| 0x1408aaed8      mov rax, rsp
| 0x1408aaedb      mov qword [rax + 8], rbx
| 0x1408aaedf      mov qword [rax + 0x10], rbp
| 0x1408aaee3      mov qword [rax + 0x18], rsi
| 0x1408aaee7      push rdi
| 0x1408aaee8      push r14
| 0x1408aaeea      push r15
| 0x1408aaeec      sub rsp, 0xa0
| 0x1408aaef3      mov rbx, qword [rdx + 0x20]
| 0x1408aaef7      mov r14, r8
| 0x1408aaefa      vmovaps xmmword [rax - 0x28], xmm6
| 0x1408aaeff      mov rbp, rdx
| 0x1408aaf02      vmovaps xmmword [rax - 0x38], xmm7
| 0x1408aaf07      mov r15, rcx
| 0x1408aaf0a      vmovaps xmmword [rax - 0x48], xmm8
| 0x1408aaf0f      vmovaps xmmword [rax - 0x58], xmm9
| 0x1408aaf14      mov eax, dword [rdx + 0x28]
| 0x1408aaf17      vmovaps xmm9, xmm3
| 0x1408aaf1b      lea rdi, [rax + rax*4]
| 0x1408aaf1f      shl rdi, 4
| 0x1408aaf23      add rdi, rbx
| 0x1408aaf26      jmp 0x1408ab000
| // true: 0x1408ab000
| ; CODE XREF from fcn.1408aaed8 @ 0x1408ab003(x)
| 0x1408aaf2b      mov eax, dword [rbx + 0x40]
| 0x1408aaf2e      vmovss xmm0, dword [rbx + 0x48]                     ; 0x1408aaf32
| 0x1408aaf33      vmovss xmm1, dword [rbx + 0x4c]                     ; 0x1408aaf37
| 0x1408aaf38      vmulss xmm8, xmm0, dword [r14 + 0xf20]
| 0x1408aaf41      vmulss xmm6, xmm1, dword [r14 + 0xf24]
| 0x1408aaf4a      imul rsi, rax, 0x3a0                                ; 928
| 0x1408aaf51      mov al, byte [rbx + 0x44]
| 0x1408aaf54      add rsi, qword [rbp]
| 0x1408aaf58      cmp al, 2                                           ; reloc.WS2_32.dll_bind
| 0x1408aaf5a      jne 0x1408aaf8d
| // true: 0x1408aaf8d  false: 0x1408aaf5c
| 0x1408aaf5c      vmulss xmm1, xmm8, dword [global.0x14164ded0]
| 0x1408aaf64      vmovups xmm7, xmmword [rsi]                         ; 0x1408aaf67
| 0x1408aaf68      vmovups xmm6, xmmword [rbx]                         ; 0x1408aaf6b
| 0x1408aaf6c      vmovaps xmm2, xmm9
| 0x1408aaf71      mov rcx, r15
| 0x1408aaf74      call fcn.1408a96b4
| 0x1408aaf79      vbroadcastss xmm0, xmm0
| 0x1408aaf7e      vsubps xmm1, xmm6, xmm7
| 0x1408aaf82      vfmadd213ps xmm1, xmm0, xmmword [rsi]
| 0x1408aaf87      vmovups xmmword [rsi], xmm1
| 0x1408aaf8b      jmp 0x1408aaffc
| // true: 0x1408aaffc
| ; CODE XREF from fcn.1408aaed8 @ 0x1408aaf5a(x)
| 0x1408aaf8d      cmp al, 1                                           ; reloc.WS2_32.dll_accept
| 0x1408aaf8f      jne 0x1408aaf98
| // true: 0x1408aaf98  false: 0x1408aaf91
| 0x1408aaf91      lea rcx, [var_30h]
| 0x1408aaf96      jmp 0x1408aafe7
| // true: 0x1408aafe7
| ; CODE XREF from fcn.1408aaed8 @ 0x1408aaf8f(x)
| 0x1408aaf98      cmp al, 4                                           ; reloc.WS2_32.dll_connect
| 0x1408aaf9a      jne 0x1408aaffc
| // true: 0x1408aaffc  false: 0x1408aaf9c
| 0x1408aaf9c      vmovups xmm0, xmmword [rbx + 0x30]                  ; 0x1408aafa0
| 0x1408aafa1      vbroadcastss xmm1, dword [rsp + 0xe0]
| 0x1408aafab      vfmadd213ps xmm1, xmm0, xmmword [rbx]
| 0x1408aafb0      lea r8, [rbx + 0x20]
| 0x1408aafb4      mov rdx, rbx
| 0x1408aafb7      vmovaps xmm3, xmm6
| 0x1408aafbb      lea rcx, [var_40h]
| 0x1408aafc0      vmovups xmmword [rbx], xmm1
| 0x1408aafc4      vmovss dword [var_20h], xmm8
| 0x1408aafca      call fcn.1408ab040
| 0x1408aafcf      vbroadcastss xmm0, dword [rsp + 0xe8]
| 0x1408aafd9      lea rcx, [var_50h]
| 0x1408aafde      vmulps xmm0, xmm0, xmmword [rax]
| 0x1408aafe2      vmovups xmmword [rbx + 0x30], xmm0
| // true: 0x1408aafe7
| ; CODE XREF from fcn.1408aaed8 @ 0x1408aaf96(x)
| 0x1408aafe7      vmovaps xmm3, xmm6
| 0x1408aafeb      mov r8, rbx
| 0x1408aafee      mov rdx, rsi
| 0x1408aaff1      vmovss dword [var_20h], xmm8
| 0x1408aaff7      call fcn.1408ab040
| // true: 0x1408aaffc
| ; CODE XREFS from fcn.1408aaed8 @ 0x1408aaf8b(x), 0x1408aaf9a(x)
| 0x1408aaffc      add rbx, 0x50                                       ; 80
| // true: 0x1408ab000
| ; CODE XREF from fcn.1408aaed8 @ 0x1408aaf26(x)
| 0x1408ab000      cmp rbx, rdi
| 0x1408ab003      jne 0x1408aaf2b
| // true: 0x1408aaf2b  false: 0x1408ab009
| 0x1408ab009      lea r11, [var_a0h]
| 0x1408ab011      mov rbx, qword [r11 + 0x20]
| 0x1408ab015      mov rbp, qword [r11 + 0x28]
| 0x1408ab019      mov rsi, qword [r11 + 0x30]
| 0x1408ab01d      vmovaps xmm6, xmmword [r11 - 0x10]
| 0x1408ab023      vmovaps xmm7, xmmword [r11 - 0x20]
| 0x1408ab029      vmovaps xmm8, xmmword [r11 - 0x30]
| 0x1408ab02f      vmovaps xmm9, xmmword [r11 - 0x40]
| 0x1408ab035      mov rsp, r11
| 0x1408ab038      pop r15
| 0x1408ab03a      pop r14
| 0x1408ab03c      pop rdi
\ 0x1408ab03d      ret

