
bin/direct_unproved/mm:     file format elf64-x86-64


Disassembly of section .text:

00000000000120a0 <matmul::mac::product>:
   120a0:	mov    %rbx,-0x8(%rsp)
   120a5:	mov    %rbp,-0x10(%rsp)
   120aa:	mov    %rdi,%rbp
   120ad:	mov    %r8,%rbx
   120b0:	cmp    $0x10000,%rsi
   120b7:	jne    120da <matmul::mac::product+0x3a>
   120b9:	cmp    $0x10000,%rcx
   120c0:	jne    120da <matmul::mac::product+0x3a>
   120c2:	cmp    $0x10000,%r9
   120c9:	jne    120da <matmul::mac::product+0x3a>
   120cb:	xor    %ecx,%ecx
   120cd:	cmp    $0x100,%rcx
   120d4:	jb     12473 <matmul::mac::product+0x3d3>
   120da:	mov    -0x10(%rsp),%rbp
   120df:	mov    -0x8(%rsp),%rbx
   120e4:	vzeroupper
   120e7:	ret
   120e8:	vmovups (%rdx,%rax,4),%ymm1
   120ed:	vmovss (%rdi,%rsi,4),%xmm0
   120f2:	vpunpckldq %xmm0,%xmm0,%xmm0
   120f6:	vpbroadcastq %xmm0,%ymm0
   120fb:	vpmulld %ymm1,%ymm0,%ymm1
   12100:	vpaddd (%r9),%ymm1,%ymm1
   12105:	vmovups %ymm1,(%r9)
   1210a:	vpmulld 0x20(%rdx,%rax,4),%ymm0,%ymm1
   12111:	vpaddd 0x20(%r9),%ymm1,%ymm1
   12117:	vmovups %ymm1,0x20(%r9)
   1211d:	vpmulld 0x40(%rdx,%rax,4),%ymm0,%ymm1
   12124:	vpaddd 0x40(%r9),%ymm1,%ymm1
   1212a:	vmovups %ymm1,0x40(%r9)
   12130:	vpmulld 0x60(%rdx,%rax,4),%ymm0,%ymm1
   12137:	vpaddd 0x60(%r9),%ymm1,%ymm1
   1213d:	vmovups %ymm1,0x60(%r9)
   12143:	vpmulld 0x80(%rdx,%rax,4),%ymm0,%ymm1
   1214d:	vpaddd 0x80(%r9),%ymm1,%ymm1
   12156:	vmovups %ymm1,0x80(%r9)
   1215f:	vpmulld 0xa0(%rdx,%rax,4),%ymm0,%ymm1
   12169:	vpaddd 0xa0(%r9),%ymm1,%ymm1
   12172:	vmovups %ymm1,0xa0(%r9)
   1217b:	vpmulld 0xc0(%rdx,%rax,4),%ymm0,%ymm1
   12185:	vpaddd 0xc0(%r9),%ymm1,%ymm1
   1218e:	vmovups %ymm1,0xc0(%r9)
   12197:	vpmulld 0xe0(%rdx,%rax,4),%ymm0,%ymm1
   121a1:	vpaddd 0xe0(%r9),%ymm1,%ymm1
   121aa:	vmovups %ymm1,0xe0(%r9)
   121b3:	vpmulld 0x100(%rdx,%rax,4),%ymm0,%ymm1
   121bd:	vpaddd 0x100(%r9),%ymm1,%ymm1
   121c6:	vmovups %ymm1,0x100(%r9)
   121cf:	vpmulld 0x120(%rdx,%rax,4),%ymm0,%ymm1
   121d9:	vpaddd 0x120(%r9),%ymm1,%ymm1
   121e2:	vmovups %ymm1,0x120(%r9)
   121eb:	vpmulld 0x140(%rdx,%rax,4),%ymm0,%ymm1
   121f5:	vpaddd 0x140(%r9),%ymm1,%ymm1
   121fe:	vmovups %ymm1,0x140(%r9)
   12207:	vpmulld 0x160(%rdx,%rax,4),%ymm0,%ymm1
   12211:	vpaddd 0x160(%r9),%ymm1,%ymm1
   1221a:	vmovups %ymm1,0x160(%r9)
   12223:	vpmulld 0x180(%rdx,%rax,4),%ymm0,%ymm1
   1222d:	vpaddd 0x180(%r9),%ymm1,%ymm1
   12236:	vmovups %ymm1,0x180(%r9)
   1223f:	vpmulld 0x1a0(%rdx,%rax,4),%ymm0,%ymm1
   12249:	vpaddd 0x1a0(%r9),%ymm1,%ymm1
   12252:	vmovups %ymm1,0x1a0(%r9)
   1225b:	vpmulld 0x1c0(%rdx,%rax,4),%ymm0,%ymm1
   12265:	vpaddd 0x1c0(%r9),%ymm1,%ymm1
   1226e:	vmovups %ymm1,0x1c0(%r9)
   12277:	vpmulld 0x1e0(%rdx,%rax,4),%ymm0,%ymm1
   12281:	vpaddd 0x1e0(%r9),%ymm1,%ymm1
   1228a:	vmovups %ymm1,0x1e0(%r9)
   12293:	vpmulld 0x200(%rdx,%rax,4),%ymm0,%ymm1
   1229d:	vpaddd 0x200(%r9),%ymm1,%ymm1
   122a6:	vmovups %ymm1,0x200(%r9)
   122af:	vpmulld 0x220(%rdx,%rax,4),%ymm0,%ymm1
   122b9:	vpaddd 0x220(%r9),%ymm1,%ymm1
   122c2:	vmovups %ymm1,0x220(%r9)
   122cb:	vpmulld 0x240(%rdx,%rax,4),%ymm0,%ymm1
   122d5:	vpaddd 0x240(%r9),%ymm1,%ymm1
   122de:	vmovups %ymm1,0x240(%r9)
   122e7:	vpmulld 0x260(%rdx,%rax,4),%ymm0,%ymm1
   122f1:	vpaddd 0x260(%r9),%ymm1,%ymm1
   122fa:	vmovups %ymm1,0x260(%r9)
   12303:	vpmulld 0x280(%rdx,%rax,4),%ymm0,%ymm1
   1230d:	vpaddd 0x280(%r9),%ymm1,%ymm1
   12316:	vmovups %ymm1,0x280(%r9)
   1231f:	vpmulld 0x2a0(%rdx,%rax,4),%ymm0,%ymm1
   12329:	vpaddd 0x2a0(%r9),%ymm1,%ymm1
   12332:	vmovups %ymm1,0x2a0(%r9)
   1233b:	vpmulld 0x2c0(%rdx,%rax,4),%ymm0,%ymm1
   12345:	vpaddd 0x2c0(%r9),%ymm1,%ymm1
   1234e:	vmovups %ymm1,0x2c0(%r9)
   12357:	vpmulld 0x2e0(%rdx,%rax,4),%ymm0,%ymm1
   12361:	vpaddd 0x2e0(%r9),%ymm1,%ymm1
   1236a:	vmovups %ymm1,0x2e0(%r9)
   12373:	vpmulld 0x300(%rdx,%rax,4),%ymm0,%ymm1
   1237d:	vpaddd 0x300(%r9),%ymm1,%ymm1
   12386:	vmovups %ymm1,0x300(%r9)
   1238f:	vpmulld 0x320(%rdx,%rax,4),%ymm0,%ymm1
   12399:	vpaddd 0x320(%r9),%ymm1,%ymm1
   123a2:	vmovups %ymm1,0x320(%r9)
   123ab:	vpmulld 0x340(%rdx,%rax,4),%ymm0,%ymm1
   123b5:	vpaddd 0x340(%r9),%ymm1,%ymm1
   123be:	vmovups %ymm1,0x340(%r9)
   123c7:	vpmulld 0x360(%rdx,%rax,4),%ymm0,%ymm1
   123d1:	vpaddd 0x360(%r9),%ymm1,%ymm1
   123da:	vmovups %ymm1,0x360(%r9)
   123e3:	vpmulld 0x380(%rdx,%rax,4),%ymm0,%ymm1
   123ed:	vpaddd 0x380(%r9),%ymm1,%ymm1
   123f6:	vmovups %ymm1,0x380(%r9)
   123ff:	vpmulld 0x3a0(%rdx,%rax,4),%ymm0,%ymm1
   12409:	vpaddd 0x3a0(%r9),%ymm1,%ymm1
   12412:	vmovups %ymm1,0x3a0(%r9)
   1241b:	vpmulld 0x3c0(%rdx,%rax,4),%ymm0,%ymm1
   12425:	vpaddd 0x3c0(%r9),%ymm1,%ymm1
   1242e:	vmovups %ymm1,0x3c0(%r9)
   12437:	vpmulld 0x3e0(%rdx,%rax,4),%ymm0,%ymm0
   12441:	vpaddd 0x3e0(%r9),%ymm0,%ymm0
   1244a:	vmovups %ymm0,0x3e0(%r9)
   12453:	mov    %r11,%rsi
   12456:	cmp    $0x100,%rsi
   1245d:	jb     1255e <matmul::mac::product+0x4be>
   12463:	mov    %r8,%rcx
   12466:	cmp    $0x100,%rcx
   1246d:	jae    120da <matmul::mac::product+0x3a>
   12473:	lea    0x1(%rcx),%r8
   12477:	xor    %eax,%eax
   12479:	shl    $0x8,%rcx
   1247d:	lea    (%rbx,%rcx,4),%r9
   12481:	cmp    $0xe0,%rax
   12488:	jae    124c2 <matmul::mac::product+0x422>
   1248a:	vxorps %ymm0,%ymm0,%ymm0
   1248e:	vmovups %ymm0,(%r9,%rax,4)
   12494:	vxorps %ymm0,%ymm0,%ymm0
   12498:	vmovups %ymm0,0x20(%r9,%rax,4)
   1249f:	vxorps %ymm0,%ymm0,%ymm0
   124a3:	vmovups %ymm0,0x40(%r9,%rax,4)
   124aa:	vxorps %ymm0,%ymm0,%ymm0
   124ae:	vmovups %ymm0,0x60(%r9,%rax,4)
   124b5:	add    $0x20,%rax
   124b9:	cmp    $0xe0,%rax
   124c0:	jb     1248a <matmul::mac::product+0x3ea>
   124c2:	vxorps %xmm0,%xmm0,%xmm0
   124c6:	vmovups %xmm0,(%r9,%rax,4)
   124cc:	vmovups %xmm0,0x10(%r9,%rax,4)
   124d3:	add    $0x8,%rax
   124d7:	cmp    $0x100,%rax
   124de:	jne    124c2 <matmul::mac::product+0x422>
   124e0:	lea    0x0(%rbp,%rcx,4),%rdi
   124e5:	xor    %esi,%esi
   124e7:	cmp    $0x100,%rsi
   124ee:	jb     1255e <matmul::mac::product+0x4be>
   124f0:	mov    %r8,%rcx
   124f3:	jmp    12466 <matmul::mac::product+0x3c6>
   124f8:	mov    (%rcx,%rax,4),%esi
   124fb:	imul   %r10d,%esi
   124ff:	add    %esi,(%r9,%rax,4)
   12503:	mov    0x4(%rcx,%rax,4),%esi
   12507:	imul   %r10d,%esi
   1250b:	add    %esi,0x4(%r9,%rax,4)
   12510:	mov    0x8(%rcx,%rax,4),%esi
   12514:	imul   %r10d,%esi
   12518:	add    %esi,0x8(%r9,%rax,4)
   1251d:	mov    0xc(%rcx,%rax,4),%esi
   12521:	imul   %r10d,%esi
   12525:	add    %esi,0xc(%r9,%rax,4)
   1252a:	add    $0x4,%rax
   1252e:	cmp    $0xfc,%rax
   12535:	jb     124f8 <matmul::mac::product+0x458>
   12537:	mov    (%rcx,%rax,4),%esi
   1253a:	imul   %r10d,%esi
   1253e:	add    %esi,(%r9,%rax,4)
   12542:	inc    %rax
   12545:	cmp    $0x100,%rax
   1254c:	jb     12537 <matmul::mac::product+0x497>
   1254e:	mov    %r11,%rsi
   12551:	cmp    $0x100,%rsi
   12558:	jae    12463 <matmul::mac::product+0x3c3>
   1255e:	lea    0x1(%rsi),%r11
   12562:	mov    %rsi,%rax
   12565:	shl    $0x8,%rax
   12569:	lea    (%rdx,%rax,4),%rcx
   1256d:	mov    %r9,%r10
   12570:	sub    %rcx,%r10
   12573:	dec    %r10
   12576:	cmp    $0xbf,%r10
   1257d:	jae    120e8 <matmul::mac::product+0x48>
   12583:	xor    %eax,%eax
   12585:	mov    (%rdi,%rsi,4),%r10d
   12589:	cmp    $0xfc,%rax
   12590:	jb     124f8 <matmul::mac::product+0x458>
   12596:	jmp    12537 <matmul::mac::product+0x497>
