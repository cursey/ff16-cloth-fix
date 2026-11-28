  ; CALL XREFS from fcn.1408c34ac @ 0x1408c34fd(x), 0x1408c3560(x)
/ 903: fcn.1408c93f8 ();
| afv: vars(7:sp[0x18..0xc8])
| 0x1408c93f8      mov rax, rsp
| 0x1408c93fb      mov qword [rax + 8], rbx
| 0x1408c93ff      mov qword [rax + 0x10], rsi
| 0x1408c9403      mov qword [rax + 0x18], rdi
| 0x1408c9407      push r12
| 0x1408c9409      push r14
| 0x1408c940b      push r15
| 0x1408c940d      sub rsp, 0xf0
| 0x1408c9414      vmovaps xmmword [rax - 0x28], xmm6
| 0x1408c9419      xor edi, edi
| 0x1408c941b      mov r15b, r8b
| 0x1408c941e      vmovaps xmmword [rax - 0x38], xmm7
| 0x1408c9423      mov r12, rdx
| 0x1408c9426      vmovaps xmmword [rax - 0x48], xmm9
| 0x1408c942b      mov rsi, rcx
| 0x1408c942e      vmovaps xmmword [rax - 0x58], xmm10
| 0x1408c9433      cmp dword [rcx + 0x638], edi
| 0x1408c9439      jle 0x1408c9746
| // true: 0x1408c9746  false: 0x1408c943f
| 0x1408c943f      vmovss xmm9, dword [global.0x14164dcd0]             ; 0x1408c9446
| // true: 0x1408c9447
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c9740(x)
| 0x1408c9447      lea rbx, [rdi + rdi*4]
| 0x1408c944b      mov r14d, edi
| 0x1408c944e      shl rbx, 4
| 0x1408c9452      add rbx, qword [rsi + 0x640]
| 0x1408c9459      test r15b, r15b
| 0x1408c945c      je 0x1408c9498
| // true: 0x1408c9498  false: 0x1408c945e
| 0x1408c945e      mov rax, qword [rbx + 0x40]
| 0x1408c9462      cmp byte [rax + 0x382], 0
| 0x1408c9469      jne 0x1408c9738
| // true: 0x1408c9738  false: 0x1408c946f
| 0x1408c946f      cmp byte [rax + 0x381], 0
| 0x1408c9476      jne 0x1408c9738
| // true: 0x1408c9738  false: 0x1408c947c
| 0x1408c947c      cmp qword [rax + 0x288], 0
| 0x1408c9484      jne 0x1408c9738
| // true: 0x1408c9738  false: 0x1408c948a
| 0x1408c948a      cmp qword [rax + 0x280], 0
| 0x1408c9492      jne 0x1408c9738
| // true: 0x1408c9738  false: 0x1408c9498
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c945c(x)
| 0x1408c9498      mov ecx, dword [rbx]
| 0x1408c949a      vmovups xmm0, xmmword [0x14164f560]                 ; 0x1408c94a1
| 0x1408c94a2      mov eax, dword [global.0x14175fba0]                 ; [0x14175fba0:4]=-1
| 0x1408c94a8      vmovups xmm7, xmmword [0x14164f0e0]                 ; 0x1408c94af
| 0x1408c94b0      vxorps xmm1, xmm1, xmm1
| 0x1408c94b4      vmovups xmmword [var_20h], xmm0
| 0x1408c94ba      vmovdqa xmmword [var_30h], xmm1
| 0x1408c94c0      cmp ecx, eax
| 0x1408c94c2      je 0x1408c95d1
| // true: 0x1408c95d1  false: 0x1408c94c8
| 0x1408c94c8      vxorps xmm10, xmm10, xmm10
| 0x1408c94cd      vxorps xmm7, xmm7, xmm7
| 0x1408c94d1      lea rdx, [rcx + rcx*2]
| 0x1408c94d5      shl rdx, 4
| 0x1408c94d9      add rdx, qword [r12]
| 0x1408c94dd      vmovups xmm0, xmmword [rdx]                         ; 0x1408c94e0
| 0x1408c94e1      vpermilps xmm2, xmm0, 0xaa
| 0x1408c94e7      vpermilps xmm1, xmm0, 0x55
| 0x1408c94ed      vpermilps xmm0, xmm0, 0
| 0x1408c94f3      vinsertps xmm10, xmm10, xmm0, 0
| 0x1408c94f9      vinsertps xmm10, xmm10, xmm1, 0x10
| 0x1408c94ff      vinsertps xmm10, xmm10, xmm2, 0x20
| 0x1408c9505      lea rcx, [rdx + 0x10]
| 0x1408c9509      vmovups xmm0, xmmword [rcx]                         ; 0x1408c950c
| 0x1408c950d      vpermilps xmm1, xmm0, 0x55
| 0x1408c9513      vpermilps xmm2, xmm0, 0xaa
| 0x1408c9519      vpermilps xmm6, xmm0, 0
| 0x1408c951f      vinsertps xmm6, xmm6, xmm1, 0x10
| 0x1408c9525      vpermilps xmm3, xmm0, 0xff
| 0x1408c952b      vmovups xmm0, xmmword [rdx + 0x20]                  ; 0x1408c952f
| 0x1408c9530      vpermilps xmm1, xmm0, 0x55
| 0x1408c9536      vinsertps xmm6, xmm6, xmm2, 0x20
| 0x1408c953c      vpermilps xmm2, xmm0, 0xaa
| 0x1408c9542      vpermilps xmm0, xmm0, 0
| 0x1408c9548      vinsertps xmm7, xmm7, xmm0, 0
| 0x1408c954e      vinsertps xmm7, xmm7, xmm1, 0x10
| 0x1408c9554      vmovss xmm1, dword [global.0x14164dcf8]             ; 0x1408c955b
| 0x1408c955c      vinsertps xmm7, xmm7, xmm2, 0x20
| 0x1408c9562      vinsertps xmm6, xmm6, xmm3, 0x30
| 0x1408c9568      vzeroupper
| 0x1408c956b      call fcn.140c61d50
| 0x1408c9570      test eax, eax
| 0x1408c9572      jne 0x1408c9588
| // true: 0x1408c9588  false: 0x1408c9574
| 0x1408c9574      vmulps xmm0, xmm6, xmm6
| 0x1408c9578      vhaddps xmm1, xmm0, xmm0
| 0x1408c957c      vhaddps xmm0, xmm1, xmm1
| 0x1408c9580      vsqrtps xmm1, xmm0
| 0x1408c9584      vdivps xmm6, xmm6, xmm1
| // true: 0x1408c9588
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c9572(x)
| 0x1408c9588      vmulps xmm0, xmm6, xmm6
| 0x1408c958c      vhaddps xmm1, xmm0, xmm0
| 0x1408c9590      vhaddps xmm2, xmm1, xmm1
| 0x1408c9594      vsubss xmm0, xmm2, dword [global.0x14164e26c]
| 0x1408c959c      vcomiss xmm0, dword [0x14164dc24]
| 0x1408c95a4      vmovups xmmword [var_20h], xmm6
| 0x1408c95aa      vmovups xmmword [var_30h], xmm10
| 0x1408c95b0      jae 0x1408c95ba
| // true: 0x1408c95ba  false: 0x1408c95b2
| 0x1408c95b2      vxorps xmm0, xmm0, xmmword [global.0x14164f8c0]
| // true: 0x1408c95ba
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c95b0(x)
| 0x1408c95ba      vcomiss xmm9, xmm0
| 0x1408c95be      ja 0x1408c970e
| // true: 0x1408c970e  false: 0x1408c95c4
| 0x1408c95c4      vsqrtps xmm0, xmm2
| 0x1408c95c8      vdivps xmm1, xmm6, xmm0
| 0x1408c95cc      jmp 0x1408c9708
| // true: 0x1408c9708
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c94c2(x)
| 0x1408c95d1      cmp dword [rbx + 4], eax
| 0x1408c95d4      je 0x1408c970e
| // true: 0x1408c970e  false: 0x1408c95da
| 0x1408c95da      mov eax, dword [rbx + 4]
| 0x1408c95dd      vxorps xmm7, xmm7, xmm7
| 0x1408c95e1      vxorps xmm10, xmm10, xmm10
| 0x1408c95e6      lea rdx, [rax + rax*2]
| 0x1408c95ea      shl rdx, 4
| 0x1408c95ee      add rdx, qword [r12]
| 0x1408c95f2      vmovups xmm0, xmmword [rdx]                         ; 0x1408c95f5
| 0x1408c95f6      vpermilps xmm2, xmm0, 0xaa
| 0x1408c95fc      vpermilps xmm1, xmm0, 0x55
| 0x1408c9602      vpermilps xmm0, xmm0, 0
| 0x1408c9608      vinsertps xmm7, xmm7, xmm0, 0
| 0x1408c960e      vinsertps xmm7, xmm7, xmm1, 0x10
| 0x1408c9614      vinsertps xmm7, xmm7, xmm2, 0x20
| 0x1408c961a      lea rcx, [rdx + 0x10]
| 0x1408c961e      vmovups xmm0, xmmword [rcx]                         ; 0x1408c9621
| 0x1408c9622      vpermilps xmm1, xmm0, 0x55
| 0x1408c9628      vpermilps xmm2, xmm0, 0xaa
| 0x1408c962e      vpermilps xmm6, xmm0, 0
| 0x1408c9634      vinsertps xmm6, xmm6, xmm1, 0x10
| 0x1408c963a      vpermilps xmm3, xmm0, 0xff
| 0x1408c9640      vmovups xmm0, xmmword [rdx + 0x20]                  ; 0x1408c9644
| 0x1408c9645      vpermilps xmm1, xmm0, 0x55
| 0x1408c964b      vinsertps xmm6, xmm6, xmm2, 0x20
| 0x1408c9651      vpermilps xmm2, xmm0, 0xaa
| 0x1408c9657      vpermilps xmm0, xmm0, 0
| 0x1408c965d      vinsertps xmm10, xmm10, xmm0, 0
| 0x1408c9663      vinsertps xmm10, xmm10, xmm1, 0x10
| 0x1408c9669      vmovss xmm1, dword [global.0x14164dcf8]             ; 0x1408c9670
| 0x1408c9671      vinsertps xmm10, xmm10, xmm2, 0x20
| 0x1408c9677      vinsertps xmm6, xmm6, xmm3, 0x30
| 0x1408c967d      vzeroupper
| 0x1408c9680      call fcn.140c61d50
| 0x1408c9685      test eax, eax
| 0x1408c9687      jne 0x1408c969d
| // true: 0x1408c969d  false: 0x1408c9689
| 0x1408c9689      vmulps xmm0, xmm6, xmm6
| 0x1408c968d      vhaddps xmm1, xmm0, xmm0
| 0x1408c9691      vhaddps xmm0, xmm1, xmm1
| 0x1408c9695      vsqrtps xmm1, xmm0
| 0x1408c9699      vdivps xmm6, xmm6, xmm1
| // true: 0x1408c969d
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c9687(x)
| 0x1408c969d      lea rcx, [rbx + 0x10]
| 0x1408c96a1      lea r8, [var_50h]
| 0x1408c96a6      lea rdx, [var_80h]
| 0x1408c96ae      vmovdqa xmmword [var_50h], xmm6
| 0x1408c96b4      vmovdqa xmmword [var_60h], xmm7
| 0x1408c96ba      vmovdqa xmmword [var_70h], xmm10
| 0x1408c96c0      call fcn.1408a73dc
| 0x1408c96c5      vmovups ymm2, ymmword [rax]                         ; 0x1408c96c8
| 0x1408c96c9      vmovups xmm7, xmmword [rax + 0x20]                  ; 0x1408c96cd
| 0x1408c96ce      vmulps xmm0, xmm2, xmm2
| 0x1408c96d2      vhaddps xmm1, xmm0, xmm0
| 0x1408c96d6      vhaddps xmm3, xmm1, xmm1
| 0x1408c96da      vsubss xmm0, xmm3, dword [global.0x14164e26c]
| 0x1408c96e2      vcomiss xmm0, dword [0x14164dc24]
| 0x1408c96ea      vmovups ymmword [var_20h], ymm2
| 0x1408c96f0      jae 0x1408c96fa
| // true: 0x1408c96fa  false: 0x1408c96f2
| 0x1408c96f2      vxorps xmm0, xmm0, xmmword [global.0x14164f8c0]
| // true: 0x1408c96fa
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c96f0(x)
| 0x1408c96fa      vcomiss xmm9, xmm0
| 0x1408c96fe      ja 0x1408c970e
| // true: 0x1408c970e  false: 0x1408c9700
| 0x1408c9700      vsqrtps xmm0, xmm3
| 0x1408c9704      vdivps xmm1, xmm2, xmm0
| // true: 0x1408c9708
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c95cc(x)
| 0x1408c9708      vmovups xmmword [var_20h], xmm1
| // true: 0x1408c970e
| ; CODE XREFS from fcn.1408c93f8 @ 0x1408c95be(x), 0x1408c95d4(x), 0x1408c96fe(x)
| 0x1408c970e      mov rax, qword [rsi + 0x10]
| 0x1408c9712      vmovups ymm0, ymmword [var_20h]                     ; 0x1408c9717
| 0x1408c9718      imul rdx, r14, 0x3a0                                ; 928
| 0x1408c971f      mov rcx, qword [rax + 0x2b38]
| 0x1408c9726      vmovups ymmword [rcx + rdx + 0x200], ymm0
| 0x1408c972f      vmovups xmmword [rcx + rdx + 0x220], xmm7
| // true: 0x1408c9738
| ; CODE XREFS from fcn.1408c93f8 @ 0x1408c9469(x), 0x1408c9476(x), 0x1408c9484(x), 0x1408c9492(x)
| 0x1408c9738      inc edi
| 0x1408c973a      cmp edi, dword [rsi + 0x638]
| 0x1408c9740      jl 0x1408c9447
| // true: 0x1408c9447  false: 0x1408c9746
| ; CODE XREF from fcn.1408c93f8 @ 0x1408c9439(x)
| 0x1408c9746      vzeroupper
| 0x1408c9749      lea r11, [var_f0h]
| 0x1408c9751      mov rbx, qword [r11 + 0x20]
| 0x1408c9755      mov rsi, qword [r11 + 0x28]
| 0x1408c9759      mov rdi, qword [r11 + 0x30]
| 0x1408c975d      vmovaps xmm6, xmmword [r11 - 0x10]
| 0x1408c9763      vmovaps xmm7, xmmword [r11 - 0x20]
| 0x1408c9769      vmovaps xmm9, xmmword [r11 - 0x30]
| 0x1408c976f      vmovaps xmm10, xmmword [r11 - 0x40]
| 0x1408c9775      mov rsp, r11
| 0x1408c9778      pop r15
| 0x1408c977a      pop r14
| 0x1408c977c      pop r12
\ 0x1408c977e      ret

