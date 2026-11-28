  ; CALL XREF from fcn.1408b6674 @ 0x1408b6966(x)
  ; CALL XREFS from fcn.1408c39c8 @ 0x1408c3a26(x), 0x1408c3aff(x)
/ 579: fcn.1408b7b90 (int64_t arg_8h, int64_t arg_20h, int64_t arg_28h, int64_t arg_30h, int64_t arg_38h);
| `- args(sp[0x8..0x40]) vars(5:sp[0x20..0x70])
| 0x1408b7b90      mov qword [arg_8h], rbx
| 0x1408b7b95      push rdi
| 0x1408b7b96      sub rsp, 0x60
| 0x1408b7b9a      lea rbx, [rcx + 0x17e4]
| 0x1408b7ba1      vmovaps xmmword [rsp + 0x50], xmm6
| 0x1408b7ba7      mov rdi, rcx
| 0x1408b7baa      vmovaps xmmword [rsp + 0x40], xmm7
| 0x1408b7bb0      mov rcx, rbx
| 0x1408b7bb3      call fcn.1408a7388
| 0x1408b7bb8      mov r9d, dword [rdi + 0x33c0]
| 0x1408b7bbf      vmovss xmm7, dword [global.0x14164e26c]             ; 0x1408b7bc6
| 0x1408b7bc7      test r9d, r9d
| 0x1408b7bca      je 0x1408b7d21
| // true: 0x1408b7d21  false: 0x1408b7bd0
| 0x1408b7bd0      vdivss xmm0, xmm7, dword [rdi + 0x3400]
| 0x1408b7bd8      mov rdx, qword [rdi + 0x33b8]
| 0x1408b7bdf      vaddss xmm1, xmm0, dword [global.0x14164e0b8]
| 0x1408b7be7      vcvttss2si r8, xmm1
| 0x1408b7bec      cmp r8d, dword [rdx]
| 0x1408b7bef      ja 0x1408b7c00
| // true: 0x1408b7c00  false: 0x1408b7bf1
| 0x1408b7bf1      cmp dword [rdx], 0x1e
| 0x1408b7bf4      jae 0x1408b7d21
| // true: 0x1408b7d21  false: 0x1408b7bfa
| 0x1408b7bfa      mov rax, qword [rdx + 8]
| 0x1408b7bfe      jmp 0x1408b7c1e
| // true: 0x1408b7c1e
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7bef(x)
| 0x1408b7c00      dec r9d
| 0x1408b7c03      mov eax, r9d
| 0x1408b7c06      add rax, rax
| 0x1408b7c09      cmp r8d, dword [rdx + rax*8]
| 0x1408b7c0d      jb 0x1408b7c4f
| // true: 0x1408b7c4f  false: 0x1408b7c0f
| 0x1408b7c0f      cmp dword [rdx + rax*8], 0x1e
| 0x1408b7c13      jbe 0x1408b7d21
| // true: 0x1408b7d21  false: 0x1408b7c19
| 0x1408b7c19      mov rax, qword [rdx + rax*8 + 8]
| // true: 0x1408b7c1e
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7bfe(x)
| 0x1408b7c1e      vmovups ymm0, ymmword [rax]                         ; 0x1408b7c21
| 0x1408b7c22      vmovups ymmword [rbx], ymm0
| 0x1408b7c26      vmovups ymm1, ymmword [rax + 0x20]                  ; 0x1408b7c2a
| 0x1408b7c2b      vmovups ymmword [rbx + 0x20], ymm1
| 0x1408b7c30      vmovups ymm0, ymmword [rax + 0x40]                  ; 0x1408b7c34
| 0x1408b7c35      vmovups ymmword [rbx + 0x40], ymm0
| 0x1408b7c3a      vmovups xmm1, xmmword [rax + 0x60]                  ; 0x1408b7c3e
| 0x1408b7c3f      vmovups xmmword [rbx + 0x60], xmm1
| 0x1408b7c44      mov eax, dword [rax + 0x70]
| 0x1408b7c47      mov dword [rbx + 0x70], eax
| 0x1408b7c4a      jmp 0x1408b7d21
| // true: 0x1408b7d21
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7c0d(x)
| 0x1408b7c4f      xor ecx, ecx
| 0x1408b7c51      test r9d, r9d
| 0x1408b7c54      je 0x1408b7c6e
| // true: 0x1408b7c6e  false: 0x1408b7c56
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7c6c(x)
| 0x1408b7c56      lea r10d, [rcx + 1]
| 0x1408b7c5a      mov eax, r10d
| 0x1408b7c5d      add rax, rax
| 0x1408b7c60      cmp dword [rdx + rax*8], r8d
| 0x1408b7c64      jae 0x1408b7c6e
| // true: 0x1408b7c6e  false: 0x1408b7c66
| 0x1408b7c66      mov ecx, r10d
| 0x1408b7c69      cmp r10d, r9d
| 0x1408b7c6c      jb 0x1408b7c56
| // true: 0x1408b7c56  false: 0x1408b7c6e
| ; CODE XREFS from fcn.1408b7b90 @ 0x1408b7c54(x), 0x1408b7c64(x)
| 0x1408b7c6e      mov eax, ecx
| 0x1408b7c70      inc ecx
| 0x1408b7c72      add rcx, rcx
| 0x1408b7c75      add rax, rax
| 0x1408b7c78      vmovups xmm0, xmmword [rdx + rcx*8]                 ; 0x1408b7c7c
| 0x1408b7c7d      vmovups xmm1, xmmword [rdx + rax*8]                 ; 0x1408b7c81
| 0x1408b7c82      vmovd edx, xmm1
| 0x1408b7c86      vmovdqu xmmword [arg_20h], xmm0
| 0x1408b7c8c      mov ecx, dword [arg_20h]
| 0x1408b7c90      vmovups xmmword [arg_30h], xmm1
| 0x1408b7c96      cmp edx, 0x1e                                       ; 30
| 0x1408b7c99      jae 0x1408b7cb4
| // true: 0x1408b7cb4  false: 0x1408b7c9b
| 0x1408b7c9b      cmp ecx, 0x1e                                       ; 30
| 0x1408b7c9e      jbe 0x1408b7cb4
| // true: 0x1408b7cb4  false: 0x1408b7ca0
| 0x1408b7ca0      cmp r8d, 0x1e                                       ; 30
| 0x1408b7ca4      jbe 0x1408b7d48
| // true: 0x1408b7d48  false: 0x1408b7caa
| 0x1408b7caa      mov edx, 0x1e                                       ; 30
| 0x1408b7caf      mov qword [arg_38h], rbx
| // true: 0x1408b7cb4
| ; CODE XREFS from fcn.1408b7b90 @ 0x1408b7c99(x), 0x1408b7c9e(x)
| 0x1408b7cb4      mov rbx, qword [arg_28h]
| // true: 0x1408b7cb9
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7d4d(x)
| 0x1408b7cb9      vxorps xmm4, xmm4, xmm4
| 0x1408b7cbd      cmp ecx, edx
| 0x1408b7cbf      je 0x1408b7ce9
| // true: 0x1408b7ce9  false: 0x1408b7cc1
| 0x1408b7cc1      sub r8d, edx
| 0x1408b7cc4      mov eax, r8d
| 0x1408b7cc7      sub ecx, edx
| 0x1408b7cc9      vxorps xmm1, xmm1, xmm1
| 0x1408b7ccd      vcvtsi2ss xmm1, xmm1, rax
| 0x1408b7cd2      mov eax, ecx
| 0x1408b7cd4      vxorps xmm0, xmm0, xmm0
| 0x1408b7cd8      vcvtsi2ss xmm0, xmm0, rax
| 0x1408b7cdd      vdivss xmm1, xmm1, xmm0
| 0x1408b7ce1      vminss xmm2, xmm7, xmm1
| 0x1408b7ce5      vmaxss xmm4, xmm2, xmm4
| // true: 0x1408b7ce9
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7cbf(x)
| 0x1408b7ce9      mov rcx, qword [arg_38h]
| 0x1408b7cee      mov rax, rdi
| 0x1408b7cf1      sub rax, rbx
| 0x1408b7cf4      mov edx, 0x1d                                       ; 29
| 0x1408b7cf9      sub rcx, rbx
| // true: 0x1408b7cfc
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7d1f(x)
| 0x1408b7cfc      vmovss xmm0, dword [rbx]                            ; 0x1408b7cff
| 0x1408b7d00      vsubss xmm1, xmm0, dword [rcx + rbx]
| 0x1408b7d05      vmulss xmm2, xmm1, xmm4
| 0x1408b7d09      vaddss xmm3, xmm2, dword [rcx + rbx]
| 0x1408b7d0e      vmovss dword [rax + rbx + 0x17e4], xmm3
| 0x1408b7d17      lea rbx, [rbx + 4]
| 0x1408b7d1b      sub rdx, 1
| 0x1408b7d1f      jne 0x1408b7cfc
| // true: 0x1408b7cfc  false: 0x1408b7d21
| ; CODE XREFS from fcn.1408b7b90 @ 0x1408b7bca(x), 0x1408b7bf4(x), 0x1408b7c13(x), 0x1408b7c4a(x)
| 0x1408b7d21      mov dl, 1
| 0x1408b7d23      mov rcx, rdi
| 0x1408b7d26      vzeroupper
| 0x1408b7d29      call fcn.1408b9b58
| 0x1408b7d2e      mov eax, dword [rdi + 0x2ba0]
| 0x1408b7d34      mov rdx, qword [rdi + 0x2b98]
| 0x1408b7d3b      lea r8, [rax + rax*8]
| 0x1408b7d3f      shl r8, 4
| 0x1408b7d43      add r8, rdx
| 0x1408b7d46      jmp 0x1408b7db7
| // true: 0x1408b7db7
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7ca4(x)
| 0x1408b7d48      mov ecx, 0x1e                                       ; 30
| 0x1408b7d4d      jmp 0x1408b7cb9
| // true: 0x1408b7cb9
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7dba(x)
| 0x1408b7d52      vmovss xmm6, dword [rdi + 0x1850]                   ; 0x1408b7d59
| 0x1408b7d5a      xor r9d, r9d
| 0x1408b7d5d      cmp dword [rdx + 0x78], r9d
| 0x1408b7d61      jbe 0x1408b7db0
| // true: 0x1408b7db0  false: 0x1408b7d63
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7dae(x)
| 0x1408b7d63      vmovss xmm5, dword [rdx + 0x20]                     ; 0x1408b7d67
| 0x1408b7d68      mov eax, r9d
| 0x1408b7d6b      lea rcx, [r9 + r9*2]
| 0x1408b7d6f      vxorps xmm0, xmm0, xmm0
| 0x1408b7d73      vcvtsi2ss xmm0, xmm0, rax
| 0x1408b7d78      vmulss xmm0, xmm0, dword [rdx + 0x1c]
| 0x1408b7d7d      mov rax, qword [rdx + 0x70]
| 0x1408b7d81      add rcx, rcx
| 0x1408b7d84      vaddss xmm1, xmm0, xmm7
| 0x1408b7d88      vmulss xmm2, xmm1, dword [rdx + 0x18]
| 0x1408b7d8d      vxorps xmm0, xmm5, xmmword [global.0x14164f8c0]
| 0x1408b7d95      vmulss xmm3, xmm2, xmm6
| 0x1408b7d99      vminss xmm4, xmm5, xmm3
| 0x1408b7d9d      vmaxss xmm1, xmm4, xmm0
| 0x1408b7da1      inc r9d
| 0x1408b7da4      vmovss dword [rax + rcx*8 + 0x1c], xmm1
| 0x1408b7daa      cmp r9d, dword [rdx + 0x78]
| 0x1408b7dae      jb 0x1408b7d63
| // true: 0x1408b7d63  false: 0x1408b7db0
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7d61(x)
| 0x1408b7db0      add rdx, 0x90                                       ; 144
| // true: 0x1408b7db7
| ; CODE XREF from fcn.1408b7b90 @ 0x1408b7d46(x)
| 0x1408b7db7      cmp rdx, r8
| 0x1408b7dba      jne 0x1408b7d52
| // true: 0x1408b7d52  false: 0x1408b7dbc
| 0x1408b7dbc      mov rbx, qword [arg_8h]
| 0x1408b7dc1      vmovaps xmm6, xmmword [rsp + 0x50]
| 0x1408b7dc7      vmovaps xmm7, xmmword [rsp + 0x40]
| 0x1408b7dcd      add rsp, 0x60
| 0x1408b7dd1      pop rdi
\ 0x1408b7dd2      ret

