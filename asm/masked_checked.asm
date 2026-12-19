
Disassembly of section .text:

0000000000005270 <matmul::product>:
    5270:	mov    %rbx,-0x8(%rsp)
    5275:	mov    %rbp,-0x10(%rsp)
    527a:	mov    %r12,-0x18(%rsp)
    527f:	mov    %r13,-0x20(%rsp)
    5284:	mov    %rdi,-0x58(%rsp)
    5289:	mov    %rsi,-0x48(%rsp)
    528e:	mov    %rdx,%r13
    5291:	mov    %rcx,%rbx
    5294:	mov    %r9,%rbp
    5297:	test   %r9,%r9
    529a:	je     530e <matmul::product+0x9e>
    529c:	mov    %r8,%rax
    529f:	mov    %r9,%r10
    52a2:	cmp    $0x8,%r9
    52a6:	jb     537b <matmul::product+0x10b>
    52ac:	mov    %r9,%r11
    52af:	and    $0xfffffffffffffff8,%r11
    52b3:	xor    %eax,%eax
    52b5:	cmp    $0xe0,%r11
    52bc:	jae    56b9 <matmul::product+0x449>
    52c2:	vxorps %xmm0,%xmm0,%xmm0
    52c6:	vmovups %xmm0,(%r8,%rax,4)
    52cc:	vmovups %xmm0,0x10(%r8,%rax,4)
    52d3:	add    $0x8,%rax
    52d7:	cmp    %r11,%rax
    52da:	jne    52c2 <matmul::product+0x52>
    52dc:	cmp    %rbp,%r11
    52df:	je     52f6 <matmul::product+0x86>
    52e1:	vxorps %xmm0,%xmm0,%xmm0
    52e5:	vmovups %xmm0,-0x20(%r8,%rbp,4)
    52ec:	vmovups %xmm0,-0x10(%r8,%rbp,4)
    52f3:	mov    %rbp,%r11
    52f6:	lea    -0x1(%r11),%rax
    52fa:	lea    -0x1(%rbp),%r10
    52fe:	sub    %rax,%r10
    5301:	lea    0x4(%r8),%r12
    5305:	lea    (%r12,%rax,4),%rax
    5309:	cmp    %rbp,%r11
    530c:	jne    537b <matmul::product+0x10b>
    530e:	lea    0x41b(%rip),%rax        # 5730 <matmul::product+0x4c0>
    5315:	vmovups 0x20(%rax),%xmm0
    531a:	vinserti128 $0x1,%xmm0,%ymm0,%ymm4
    5320:	vmovups 0x40(%rax),%xmm0
    5325:	vinserti128 $0x1,%xmm0,%ymm0,%ymm3
    532b:	xor    %r9d,%r9d
    532e:	mov    %r8,-0x40(%rsp)
    5333:	cmp    $0x100,%r9
    533a:	jb     566b <matmul::product+0x3fb>
    5340:	mov    -0x20(%rsp),%r13
    5345:	mov    -0x18(%rsp),%r12
    534a:	mov    -0x10(%rsp),%rbp
    534f:	mov    -0x8(%rsp),%rbx
    5354:	vzeroupper
    5357:	ret
    5358:	movl   $0x0,(%rax)
    535e:	movl   $0x0,0x4(%rax)
    5365:	movl   $0x0,0x8(%rax)
    536c:	add    $0xfffffffffffffffc,%r10
    5370:	movl   $0x0,0xc(%rax)
    5377:	add    $0x10,%rax
    537b:	cmp    $0x4,%r10
    537f:	ja     5358 <matmul::product+0xe8>
    5381:	dec    %r10
    5384:	movl   $0x0,(%rax)
    538a:	je     530e <matmul::product+0x9e>
    538c:	add    $0x4,%rax
    5390:	dec    %r10
    5393:	movl   $0x0,(%rax)
    5399:	jne    538c <matmul::product+0x11c>
    539b:	jmp    530e <matmul::product+0x9e>
    53a0:	mov    -0x30(%rsp),%rax
    53a5:	cmp    %rax,%rdx
    53a8:	cmovae %rax,%rdx
    53ac:	cmp    $0x101,%rdx
    53b3:	mov    $0x100,%edi
    53b8:	cmovae %rdi,%rdx
    53bc:	test   %rdx,%rdx
    53bf:	je     5605 <matmul::product+0x395>
    53c5:	lea    0x0(%r13,%r8,4),%rcx
    53ca:	mov    %rdx,%rdi
    53cd:	cmp    $0x8,%rdx
    53d1:	jb     5575 <matmul::product+0x305>
    53d7:	mov    %r11,%rax
    53da:	sub    %rcx,%rax
    53dd:	dec    %rax
    53e0:	cmp    $0xbf,%rax
    53e7:	jb     5575 <matmul::product+0x305>
    53ed:	mov    %rdx,%r10
    53f0:	and    $0xfffffffffffffff8,%r10
    53f4:	xor    %eax,%eax
    53f6:	cmp    $0x58,%r10
    53fa:	jb     548c <matmul::product+0x21c>
    5400:	lea    -0x18(%r10),%rdi
    5404:	vmovq  %rsi,%xmm0
    5409:	vpunpckldq %xmm0,%xmm0,%xmm0
    540d:	vpbroadcastq %xmm0,%ymm0
    5412:	cmp    %rdi,%rax
    5415:	jae    548c <matmul::product+0x21c>
    5417:	vmovups (%r11,%rax,4),%ymm1
    541d:	vandps %ymm4,%ymm1,%ymm2
    5421:	vmovups (%rcx,%rax,4),%ymm1
    5426:	vandps %ymm3,%ymm1,%ymm1
    542a:	vpmulld %ymm1,%ymm0,%ymm1
    542f:	vpaddd %ymm1,%ymm2,%ymm1
    5433:	vmovups %ymm1,(%r11,%rax,4)
    5439:	vmovups 0x20(%r11,%rax,4),%ymm1
    5440:	vandps %ymm4,%ymm1,%ymm2
    5444:	vmovups 0x20(%rcx,%rax,4),%ymm1
    544a:	vandps %ymm3,%ymm1,%ymm1
    544e:	vpmulld %ymm1,%ymm0,%ymm1
    5453:	vpaddd %ymm1,%ymm2,%ymm1
    5457:	vmovups %ymm1,0x20(%r11,%rax,4)
    545e:	vmovups 0x40(%r11,%rax,4),%ymm1
    5465:	vandps %ymm4,%ymm1,%ymm2
    5469:	vmovups 0x40(%rcx,%rax,4),%ymm1
    546f:	vandps %ymm3,%ymm1,%ymm1
    5473:	vpmulld %ymm1,%ymm0,%ymm1
    5478:	vpaddd %ymm1,%ymm2,%ymm1
    547c:	vmovups %ymm1,0x40(%r11,%rax,4)
    5483:	add    $0x18,%rax
    5487:	cmp    %rdi,%rax
    548a:	jb     5417 <matmul::product+0x1a7>
    548c:	vmovq  %rsi,%xmm0
    5491:	vpunpckldq %xmm0,%xmm0,%xmm0
    5495:	vpbroadcastq %xmm0,%ymm2
    549a:	vmovups (%r11,%rax,4),%ymm0
    54a0:	vandps %ymm4,%ymm0,%ymm1
    54a4:	vmovups (%rcx,%rax,4),%ymm0
    54a9:	vandps %ymm3,%ymm0,%ymm0
    54ad:	vpmulld %ymm0,%ymm2,%ymm0
    54b2:	vpaddd %ymm0,%ymm1,%ymm0
    54b6:	vmovups %ymm0,(%r11,%rax,4)
    54bc:	add    $0x8,%rax
    54c0:	cmp    %r10,%rax
    54c3:	jne    549a <matmul::product+0x22a>
    54c5:	lea    -0x1(%r10),%rax
    54c9:	lea    -0x1(%rdx),%rdi
    54cd:	sub    %rax,%rdi
    54d0:	cmp    %rdx,%r10
    54d3:	jne    5575 <matmul::product+0x305>
    54d9:	mov    %r12,%rax
    54dc:	cmp    $0x100,%r10
    54e3:	jb     5605 <matmul::product+0x395>
    54e9:	cmp    $0x100,%rax
    54f0:	jb     55c6 <matmul::product+0x356>
    54f6:	mov    -0x50(%rsp),%r9
    54fb:	jmp    565e <matmul::product+0x3ee>
    5500:	mov    (%r11,%r10,4),%eax
    5504:	and    $0xffffff,%eax
    550a:	movzbl (%rcx,%r10,4),%edx
    550f:	imul   %rsi,%rdx
    5513:	add    %edx,%eax
    5515:	mov    %eax,(%r11,%r10,4)
    5519:	mov    0x4(%r11,%r10,4),%eax
    551e:	and    $0xffffff,%eax
    5524:	movzbl 0x4(%rcx,%r10,4),%edx
    552a:	imul   %rsi,%rdx
    552e:	add    %edx,%eax
    5530:	mov    %eax,0x4(%r11,%r10,4)
    5535:	mov    0x8(%r11,%r10,4),%eax
    553a:	and    $0xffffff,%eax
    5540:	movzbl 0x8(%rcx,%r10,4),%edx
    5546:	imul   %rsi,%rdx
    554a:	add    %edx,%eax
    554c:	mov    %eax,0x8(%r11,%r10,4)
    5551:	mov    0xc(%r11,%r10,4),%eax
    5556:	and    $0xffffff,%eax
    555c:	movzbl 0xc(%rcx,%r10,4),%edx
    5562:	imul   %rsi,%rdx
    5566:	add    %edx,%eax
    5568:	mov    %eax,0xc(%r11,%r10,4)
    556d:	add    $0x4,%r10
    5571:	add    $0xfffffffffffffffc,%rdi
    5575:	cmp    $0x4,%rdi
    5579:	ja     5500 <matmul::product+0x290>
    557b:	mov    (%r11,%r10,4),%eax
    557f:	and    $0xffffff,%eax
    5585:	movzbl (%rcx,%r10,4),%edx
    558a:	imul   %rsi,%rdx
    558e:	add    %edx,%eax
    5590:	mov    %eax,(%r11,%r10,4)
    5594:	inc    %r10
    5597:	dec    %rdi
    559a:	jne    557b <matmul::product+0x30b>
    559c:	mov    %r12,%rax
    559f:	cmp    $0x100,%r10
    55a6:	jb     5605 <matmul::product+0x395>
    55a8:	cmp    $0x100,%rax
    55af:	jb     55c6 <matmul::product+0x356>
    55b1:	jmp    5659 <matmul::product+0x3e9>
    55b6:	mov    %r12,%rax
    55b9:	cmp    $0x100,%rax
    55c0:	jae    5659 <matmul::product+0x3e9>
    55c6:	lea    0x1(%rax),%r12
    55ca:	lea    (%r9,%rax,1),%r10
    55ce:	cmp    -0x48(%rsp),%r10
    55d3:	jae    56ff <matmul::product+0x48f>
    55d9:	mov    -0x38(%rsp),%rcx
    55de:	movzbl (%rcx,%rax,4),%esi
    55e2:	mov    %rax,%r8
    55e5:	shl    $0x8,%r8
    55e9:	mov    %rbx,%rdx
    55ec:	sub    %r8,%rdx
    55ef:	mov    $0x0,%eax
    55f4:	cmovbe %rax,%rdx
    55f8:	xor    %r10d,%r10d
    55fb:	cmp    $0x4,%rdx
    55ff:	jae    53a0 <matmul::product+0x130>
    5605:	lea    0x0(%r13,%r8,4),%rdx
    560a:	lea    (%r9,%r10,1),%rax
    560e:	cmp    %rbp,%rax
    5611:	jae    5728 <matmul::product+0x4b8>
    5617:	lea    (%r8,%r10,1),%rax
    561b:	cmp    %rbx,%rax
    561e:	jae    5734 <matmul::product+0x4c4>
    5624:	movzbl (%rdx,%r10,4),%ecx
    5629:	imul   %rsi,%rcx
    562d:	mov    (%r11,%r10,4),%eax
    5631:	and    $0xffffff,%eax
    5637:	add    %ecx,%eax
    5639:	mov    %eax,(%r11,%r10,4)
    563d:	inc    %r10
    5640:	cmp    $0x100,%r10
    5647:	jb     560a <matmul::product+0x39a>
    5649:	mov    %r12,%rax
    564c:	cmp    $0x100,%rax
    5653:	jb     55c6 <matmul::product+0x356>
    5659:	mov    -0x50(%rsp),%r9
    565e:	cmp    $0x100,%r9
    5665:	jae    5340 <matmul::product+0xd0>
    566b:	lea    0x1(%r9),%rax
    566f:	mov    %rax,-0x50(%rsp)
    5674:	shl    $0x8,%r9
    5678:	mov    -0x58(%rsp),%rcx
    567d:	lea    (%rcx,%r9,4),%rdx
    5681:	mov    %rdx,-0x38(%rsp)
    5686:	mov    %rbp,%rax
    5689:	sub    %r9,%rax
    568c:	mov    $0x0,%esi
    5691:	cmovbe %rsi,%rax
    5695:	mov    %rax,-0x30(%rsp)
    569a:	xor    %eax,%eax
    569c:	mov    -0x40(%rsp),%rdi
    56a1:	lea    (%rdi,%r9,4),%r11
    56a5:	cmp    $0x100,%rax
    56ac:	jb     55c6 <matmul::product+0x356>
    56b2:	mov    -0x50(%rsp),%r9
    56b7:	jmp    565e <matmul::product+0x3ee>
    56b9:	lea    -0x20(%r11),%r10
    56bd:	cmp    %r10,%rax
    56c0:	jae    52c2 <matmul::product+0x52>
    56c6:	vxorps %ymm0,%ymm0,%ymm0
    56ca:	vmovups %ymm0,(%r8,%rax,4)
    56d0:	vxorps %ymm0,%ymm0,%ymm0
    56d4:	vmovups %ymm0,0x20(%r8,%rax,4)
    56db:	vxorps %ymm0,%ymm0,%ymm0
    56df:	vmovups %ymm0,0x40(%r8,%rax,4)
    56e6:	vxorps %ymm0,%ymm0,%ymm0
    56ea:	vmovups %ymm0,0x60(%r8,%rax,4)
    56f1:	add    $0x20,%rax
    56f5:	cmp    %r10,%rax
    56f8:	jb     56c6 <matmul::product+0x456>
    56fa:	jmp    52c2 <matmul::product+0x52>
    56ff:	movabs $0x800000014,%rsi
    5709:	lea    -0x68(%rsp),%rsp
    570e:	lea    -0x36e5(%rip),%rdi        # 2030 <_table_built_in-0xeb0>
    5715:	vzeroupper
    5718:	cmp    %r15,%rsp
    571b:	jl     163c0 <_overflow>
    5721:	call   13a30 <core::slice::out_of_bounds>
    5726:	ud2
    5728:	movabs $0xb00000018,%rsi
    5732:	jmp    5709 <matmul::product+0x499>
    5734:	movabs $0xb00000038,%rsi
    573e:	jmp    5709 <matmul::product+0x499>
    5740:	(bad)
    5741:	(bad)
    5742:	incl   (%rax)
    5744:	(bad)
    5745:	(bad)
    5746:	incl   (%rax)
	...
    5750:	(bad)
    5751:	(bad)
    5752:	incl   (%rax)
    5754:	(bad)
    5755:	(bad)
    5756:	incl   (%rax)
    5758:	(bad)
    5759:	(bad)
    575a:	incl   (%rax)
    575c:	(bad)
    575d:	(bad)
    575e:	incl   (%rax)
    5760:	incl   (%rax)
    5762:	add    %al,(%rax)
    5764:	incl   (%rax)
	...
    576e:	add    %al,(%rax)
    5770:	incl   (%rax)
    5772:	add    %al,(%rax)
    5774:	incl   (%rax)
    5776:	add    %al,(%rax)
    5778:	incl   (%rax)
    577a:	add    %al,(%rax)
    577c:	incl   (%rax)
	...
