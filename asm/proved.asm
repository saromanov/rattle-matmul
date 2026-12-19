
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
    52bc:	jae    56b3 <matmul::product+0x443>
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
    531a:	vinserti128 $0x1,%xmm0,%ymm0,%ymm5
    5320:	vmovups 0x40(%rax),%xmm0
    5325:	vinserti128 $0x1,%xmm0,%ymm0,%ymm4
    532b:	xor    %r9d,%r9d
    532e:	mov    %r8,-0x40(%rsp)
    5333:	cmp    $0x100,%r9
    533a:	jb     5665 <matmul::product+0x3f5>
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
    53bf:	je     5600 <matmul::product+0x390>
    53c5:	lea    0x0(%r13,%r8,4),%rcx
    53ca:	mov    %rdx,%rdi
    53cd:	cmp    $0x8,%rdx
    53d1:	jb     5571 <matmul::product+0x301>
    53d7:	mov    %r11,%rax
    53da:	sub    %rcx,%rax
    53dd:	dec    %rax
    53e0:	cmp    $0xbf,%rax
    53e7:	jb     5571 <matmul::product+0x301>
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
    541d:	vmovups (%rcx,%rax,4),%ymm2
    5422:	vandps %ymm5,%ymm1,%ymm3
    5426:	vandps %ymm4,%ymm2,%ymm1
    542a:	vpmulld %ymm1,%ymm0,%ymm1
    542f:	vpaddd %ymm1,%ymm3,%ymm1
    5433:	vmovups %ymm1,(%r11,%rax,4)
    5439:	vmovups 0x20(%r11,%rax,4),%ymm1
    5440:	vmovups 0x20(%rcx,%rax,4),%ymm2
    5446:	vandps %ymm5,%ymm1,%ymm3
    544a:	vandps %ymm4,%ymm2,%ymm1
    544e:	vpmulld %ymm1,%ymm0,%ymm1
    5453:	vpaddd %ymm1,%ymm3,%ymm1
    5457:	vmovups %ymm1,0x20(%r11,%rax,4)
    545e:	vmovups 0x40(%r11,%rax,4),%ymm1
    5465:	vmovups 0x40(%rcx,%rax,4),%ymm2
    546b:	vandps %ymm5,%ymm1,%ymm3
    546f:	vandps %ymm4,%ymm2,%ymm1
    5473:	vpmulld %ymm1,%ymm0,%ymm1
    5478:	vpaddd %ymm1,%ymm3,%ymm1
    547c:	vmovups %ymm1,0x40(%r11,%rax,4)
    5483:	add    $0x18,%rax
    5487:	cmp    %rdi,%rax
    548a:	jb     5417 <matmul::product+0x1a7>
    548c:	vmovq  %rsi,%xmm0
    5491:	vpunpckldq %xmm0,%xmm0,%xmm0
    5495:	vpbroadcastq %xmm0,%ymm3
    549a:	vmovups (%r11,%rax,4),%ymm0
    54a0:	vmovups (%rcx,%rax,4),%ymm1
    54a5:	vandps %ymm5,%ymm0,%ymm2
    54a9:	vandps %ymm4,%ymm1,%ymm0
    54ad:	vpmulld %ymm0,%ymm3,%ymm0
    54b2:	vpaddd %ymm0,%ymm2,%ymm0
    54b6:	vmovups %ymm0,(%r11,%rax,4)
    54bc:	add    $0x8,%rax
    54c0:	cmp    %r10,%rax
    54c3:	jne    549a <matmul::product+0x22a>
    54c5:	lea    -0x1(%r10),%rax
    54c9:	lea    -0x1(%rdx),%rdi
    54cd:	sub    %rax,%rdi
    54d0:	cmp    %rdx,%r10
    54d3:	jne    5571 <matmul::product+0x301>
    54d9:	mov    %r12,%rax
    54dc:	cmp    $0x100,%r10
    54e3:	jb     5600 <matmul::product+0x390>
    54e9:	cmp    $0x100,%rax
    54f0:	jb     55c1 <matmul::product+0x351>
    54f6:	mov    -0x50(%rsp),%r9
    54fb:	jmp    5658 <matmul::product+0x3e8>
    5500:	mov    (%r11,%r10,4),%eax
    5504:	and    $0xffffff,%eax
    550a:	movzbl (%rcx,%r10,4),%edx
    550f:	imul   %esi,%edx
    5512:	add    %edx,%eax
    5514:	mov    %eax,(%r11,%r10,4)
    5518:	mov    0x4(%r11,%r10,4),%eax
    551d:	and    $0xffffff,%eax
    5523:	movzbl 0x4(%rcx,%r10,4),%edx
    5529:	imul   %esi,%edx
    552c:	add    %edx,%eax
    552e:	mov    %eax,0x4(%r11,%r10,4)
    5533:	mov    0x8(%r11,%r10,4),%eax
    5538:	and    $0xffffff,%eax
    553e:	movzbl 0x8(%rcx,%r10,4),%edx
    5544:	imul   %esi,%edx
    5547:	add    %edx,%eax
    5549:	mov    %eax,0x8(%r11,%r10,4)
    554e:	mov    0xc(%r11,%r10,4),%eax
    5553:	and    $0xffffff,%eax
    5559:	movzbl 0xc(%rcx,%r10,4),%edx
    555f:	imul   %esi,%edx
    5562:	add    %edx,%eax
    5564:	mov    %eax,0xc(%r11,%r10,4)
    5569:	add    $0x4,%r10
    556d:	add    $0xfffffffffffffffc,%rdi
    5571:	cmp    $0x4,%rdi
    5575:	ja     5500 <matmul::product+0x290>
    5577:	mov    (%r11,%r10,4),%eax
    557b:	and    $0xffffff,%eax
    5581:	movzbl (%rcx,%r10,4),%edx
    5586:	imul   %esi,%edx
    5589:	add    %edx,%eax
    558b:	mov    %eax,(%r11,%r10,4)
    558f:	inc    %r10
    5592:	dec    %rdi
    5595:	jne    5577 <matmul::product+0x307>
    5597:	mov    %r12,%rax
    559a:	cmp    $0x100,%r10
    55a1:	jb     5600 <matmul::product+0x390>
    55a3:	cmp    $0x100,%rax
    55aa:	jb     55c1 <matmul::product+0x351>
    55ac:	jmp    5653 <matmul::product+0x3e3>
    55b1:	mov    %r12,%rax
    55b4:	cmp    $0x100,%rax
    55bb:	jae    5653 <matmul::product+0x3e3>
    55c1:	lea    0x1(%rax),%r12
    55c5:	lea    (%r9,%rax,1),%r10
    55c9:	cmp    -0x48(%rsp),%r10
    55ce:	jae    56f9 <matmul::product+0x489>
    55d4:	mov    %rax,%r8
    55d7:	shl    $0x8,%r8
    55db:	mov    -0x38(%rsp),%rcx
    55e0:	movzbl (%rcx,%rax,4),%esi
    55e4:	mov    %rbx,%rdx
    55e7:	sub    %r8,%rdx
    55ea:	mov    $0x0,%eax
    55ef:	cmovbe %rax,%rdx
    55f3:	xor    %r10d,%r10d
    55f6:	cmp    $0x4,%rdx
    55fa:	jae    53a0 <matmul::product+0x130>
    5600:	lea    0x0(%r13,%r8,4),%rdx
    5605:	lea    (%r9,%r10,1),%rax
    5609:	cmp    %rbp,%rax
    560c:	jae    5722 <matmul::product+0x4b2>
    5612:	lea    (%r8,%r10,1),%rax
    5616:	cmp    %rbx,%rax
    5619:	jae    572e <matmul::product+0x4be>
    561f:	mov    (%r11,%r10,4),%eax
    5623:	and    $0xffffff,%eax
    5629:	movzbl (%rdx,%r10,4),%ecx
    562e:	imul   %esi,%ecx
    5631:	add    %ecx,%eax
    5633:	mov    %eax,(%r11,%r10,4)
    5637:	inc    %r10
    563a:	cmp    $0x100,%r10
    5641:	jb     5605 <matmul::product+0x395>
    5643:	mov    %r12,%rax
    5646:	cmp    $0x100,%rax
    564d:	jb     55c1 <matmul::product+0x351>
    5653:	mov    -0x50(%rsp),%r9
    5658:	cmp    $0x100,%r9
    565f:	jae    5340 <matmul::product+0xd0>
    5665:	lea    0x1(%r9),%rax
    5669:	mov    %rax,-0x50(%rsp)
    566e:	shl    $0x8,%r9
    5672:	mov    -0x58(%rsp),%rcx
    5677:	lea    (%rcx,%r9,4),%rdx
    567b:	mov    %rdx,-0x38(%rsp)
    5680:	mov    %rbp,%rax
    5683:	sub    %r9,%rax
    5686:	mov    $0x0,%esi
    568b:	cmovbe %rsi,%rax
    568f:	mov    %rax,-0x30(%rsp)
    5694:	xor    %eax,%eax
    5696:	mov    -0x40(%rsp),%rdi
    569b:	lea    (%rdi,%r9,4),%r11
    569f:	cmp    $0x100,%rax
    56a6:	jb     55c1 <matmul::product+0x351>
    56ac:	mov    -0x50(%rsp),%r9
    56b1:	jmp    5658 <matmul::product+0x3e8>
    56b3:	lea    -0x20(%r11),%r10
    56b7:	cmp    %r10,%rax
    56ba:	jae    52c2 <matmul::product+0x52>
    56c0:	vxorps %ymm0,%ymm0,%ymm0
    56c4:	vmovups %ymm0,(%r8,%rax,4)
    56ca:	vxorps %ymm0,%ymm0,%ymm0
    56ce:	vmovups %ymm0,0x20(%r8,%rax,4)
    56d5:	vxorps %ymm0,%ymm0,%ymm0
    56d9:	vmovups %ymm0,0x40(%r8,%rax,4)
    56e0:	vxorps %ymm0,%ymm0,%ymm0
    56e4:	vmovups %ymm0,0x60(%r8,%rax,4)
    56eb:	add    $0x20,%rax
    56ef:	cmp    %r10,%rax
    56f2:	jb     56c0 <matmul::product+0x450>
    56f4:	jmp    52c2 <matmul::product+0x52>
    56f9:	movabs $0x900000014,%rsi
    5703:	lea    -0x68(%rsp),%rsp
    5708:	lea    -0x35cf(%rip),%rdi        # 2140 <_table_built_in-0xeb0>
    570f:	vzeroupper
    5712:	cmp    %r15,%rsp
    5715:	jl     163c0 <_overflow>
    571b:	call   13a30 <core::slice::out_of_bounds>
    5720:	ud2
    5722:	movabs $0xc00000024,%rsi
    572c:	jmp    5703 <matmul::product+0x493>
    572e:	movabs $0xc0000002d,%rsi
    5738:	jmp    5703 <matmul::product+0x493>
    573a:	int3
    573b:	int3
    573c:	int3
    573d:	int3
    573e:	int3
    573f:	int3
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
