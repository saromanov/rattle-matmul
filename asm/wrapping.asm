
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
    52a6:	jb     535e <matmul::product+0xee>
    52ac:	mov    %r9,%r11
    52af:	and    $0xfffffffffffffff8,%r11
    52b3:	xor    %eax,%eax
    52b5:	cmp    $0xe0,%r11
    52bc:	jae    5622 <matmul::product+0x3b2>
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
    530c:	jne    535e <matmul::product+0xee>
    530e:	xor    %r9d,%r9d
    5311:	mov    %r8,-0x40(%rsp)
    5316:	cmp    $0x100,%r9
    531d:	jb     55d4 <matmul::product+0x364>
    5323:	mov    -0x20(%rsp),%r13
    5328:	mov    -0x18(%rsp),%r12
    532d:	mov    -0x10(%rsp),%rbp
    5332:	mov    -0x8(%rsp),%rbx
    5337:	vzeroupper
    533a:	ret
    533b:	movl   $0x0,(%rax)
    5341:	movl   $0x0,0x4(%rax)
    5348:	movl   $0x0,0x8(%rax)
    534f:	add    $0xfffffffffffffffc,%r10
    5353:	movl   $0x0,0xc(%rax)
    535a:	add    $0x10,%rax
    535e:	cmp    $0x4,%r10
    5362:	ja     533b <matmul::product+0xcb>
    5364:	dec    %r10
    5367:	movl   $0x0,(%rax)
    536d:	je     530e <matmul::product+0x9e>
    536f:	add    $0x4,%rax
    5373:	dec    %r10
    5376:	movl   $0x0,(%rax)
    537c:	jne    536f <matmul::product+0xff>
    537e:	jmp    530e <matmul::product+0x9e>
    5380:	mov    -0x30(%rsp),%rax
    5385:	cmp    %rax,%rdi
    5388:	cmovae %rax,%rdi
    538c:	cmp    $0x101,%rdi
    5393:	mov    $0x100,%esi
    5398:	cmovae %rsi,%rdi
    539c:	test   %rdi,%rdi
    539f:	je     5580 <matmul::product+0x310>
    53a5:	lea    0x0(%r13,%r8,4),%rcx
    53aa:	mov    %rdi,%rsi
    53ad:	cmp    $0x8,%rdi
    53b1:	jb     54ff <matmul::product+0x28f>
    53b7:	mov    %r11,%rax
    53ba:	sub    %rcx,%rax
    53bd:	dec    %rax
    53c0:	cmp    $0xbf,%rax
    53c7:	jb     54ff <matmul::product+0x28f>
    53cd:	mov    %rdi,%r10
    53d0:	and    $0xfffffffffffffff8,%r10
    53d4:	xor    %eax,%eax
    53d6:	cmp    $0x60,%r10
    53da:	jb     5461 <matmul::product+0x1f1>
    53e0:	lea    -0x20(%r10),%rsi
    53e4:	vmovq  %rdx,%xmm0
    53e9:	vpunpckldq %xmm0,%xmm0,%xmm0
    53ed:	vpbroadcastq %xmm0,%ymm0
    53f2:	cmp    %rsi,%rax
    53f5:	jae    5461 <matmul::product+0x1f1>
    53f7:	vmovups (%r11,%rax,4),%ymm2
    53fd:	vpmulld (%rcx,%rax,4),%ymm0,%ymm1
    5403:	vpaddd %ymm1,%ymm2,%ymm1
    5407:	vmovups %ymm1,(%r11,%rax,4)
    540d:	vmovups 0x20(%r11,%rax,4),%ymm2
    5414:	vpmulld 0x20(%rcx,%rax,4),%ymm0,%ymm1
    541b:	vpaddd %ymm1,%ymm2,%ymm1
    541f:	vmovups %ymm1,0x20(%r11,%rax,4)
    5426:	vmovups 0x40(%r11,%rax,4),%ymm2
    542d:	vpmulld 0x40(%rcx,%rax,4),%ymm0,%ymm1
    5434:	vpaddd %ymm1,%ymm2,%ymm1
    5438:	vmovups %ymm1,0x40(%r11,%rax,4)
    543f:	vmovups 0x60(%r11,%rax,4),%ymm2
    5446:	vpmulld 0x60(%rcx,%rax,4),%ymm0,%ymm1
    544d:	vpaddd %ymm1,%ymm2,%ymm1
    5451:	vmovups %ymm1,0x60(%r11,%rax,4)
    5458:	add    $0x20,%rax
    545c:	cmp    %rsi,%rax
    545f:	jb     53f7 <matmul::product+0x187>
    5461:	vmovq  %rdx,%xmm0
    5466:	vpunpckldq %xmm0,%xmm0,%xmm0
    546a:	vpbroadcastq %xmm0,%ymm2
    546f:	vmovups (%r11,%rax,4),%ymm1
    5475:	vpmulld (%rcx,%rax,4),%ymm2,%ymm0
    547b:	vpaddd %ymm0,%ymm1,%ymm0
    547f:	vmovups %ymm0,(%r11,%rax,4)
    5485:	add    $0x8,%rax
    5489:	cmp    %r10,%rax
    548c:	jne    546f <matmul::product+0x1ff>
    548e:	lea    -0x1(%r10),%rax
    5492:	lea    -0x1(%rdi),%rsi
    5496:	sub    %rax,%rsi
    5499:	cmp    %rdi,%r10
    549c:	jne    54ff <matmul::product+0x28f>
    549e:	mov    %r12,%rax
    54a1:	cmp    $0x100,%r10
    54a8:	jb     5580 <matmul::product+0x310>
    54ae:	cmp    $0x100,%rax
    54b5:	jb     5542 <matmul::product+0x2d2>
    54bb:	mov    -0x50(%rsp),%r9
    54c0:	jmp    55c7 <matmul::product+0x357>
    54c5:	mov    (%rcx,%r10,4),%eax
    54c9:	imul   %edx,%eax
    54cc:	add    %eax,(%r11,%r10,4)
    54d0:	mov    0x4(%rcx,%r10,4),%eax
    54d5:	imul   %edx,%eax
    54d8:	add    %eax,0x4(%r11,%r10,4)
    54dd:	mov    0x8(%rcx,%r10,4),%eax
    54e2:	imul   %edx,%eax
    54e5:	add    %eax,0x8(%r11,%r10,4)
    54ea:	mov    0xc(%rcx,%r10,4),%eax
    54ef:	imul   %edx,%eax
    54f2:	add    %eax,0xc(%r11,%r10,4)
    54f7:	add    $0x4,%r10
    54fb:	add    $0xfffffffffffffffc,%rsi
    54ff:	cmp    $0x4,%rsi
    5503:	ja     54c5 <matmul::product+0x255>
    5505:	mov    (%rcx,%r10,4),%eax
    5509:	imul   %edx,%eax
    550c:	add    %eax,(%r11,%r10,4)
    5510:	inc    %r10
    5513:	dec    %rsi
    5516:	jne    5505 <matmul::product+0x295>
    5518:	mov    %r12,%rax
    551b:	cmp    $0x100,%r10
    5522:	jb     5580 <matmul::product+0x310>
    5524:	cmp    $0x100,%rax
    552b:	jb     5542 <matmul::product+0x2d2>
    552d:	jmp    55c2 <matmul::product+0x352>
    5532:	mov    %r12,%rax
    5535:	cmp    $0x100,%rax
    553c:	jae    55c2 <matmul::product+0x352>
    5542:	lea    0x1(%rax),%r12
    5546:	lea    (%r9,%rax,1),%r10
    554a:	cmp    -0x48(%rsp),%r10
    554f:	jae    5668 <matmul::product+0x3f8>
    5555:	mov    -0x38(%rsp),%rcx
    555a:	mov    (%rcx,%rax,4),%edx
    555d:	mov    %rax,%r8
    5560:	shl    $0x8,%r8
    5564:	mov    %rbx,%rdi
    5567:	sub    %r8,%rdi
    556a:	mov    $0x0,%eax
    556f:	cmovbe %rax,%rdi
    5573:	xor    %r10d,%r10d
    5576:	cmp    $0x4,%rdi
    557a:	jae    5380 <matmul::product+0x110>
    5580:	lea    0x0(%r13,%r8,4),%rcx
    5585:	lea    (%r9,%r10,1),%rax
    5589:	cmp    %rbp,%rax
    558c:	jae    5691 <matmul::product+0x421>
    5592:	lea    (%r8,%r10,1),%rax
    5596:	cmp    %rbx,%rax
    5599:	jae    569d <matmul::product+0x42d>
    559f:	mov    (%rcx,%r10,4),%eax
    55a3:	imul   %edx,%eax
    55a6:	add    %eax,(%r11,%r10,4)
    55aa:	inc    %r10
    55ad:	cmp    $0x100,%r10
    55b4:	jb     5585 <matmul::product+0x315>
    55b6:	mov    %r12,%rax
    55b9:	cmp    $0x100,%rax
    55c0:	jb     5542 <matmul::product+0x2d2>
    55c2:	mov    -0x50(%rsp),%r9
    55c7:	cmp    $0x100,%r9
    55ce:	jae    5323 <matmul::product+0xb3>
    55d4:	lea    0x1(%r9),%rax
    55d8:	mov    %rax,-0x50(%rsp)
    55dd:	shl    $0x8,%r9
    55e1:	mov    -0x58(%rsp),%rcx
    55e6:	lea    (%rcx,%r9,4),%rdx
    55ea:	mov    %rdx,-0x38(%rsp)
    55ef:	mov    %rbp,%rax
    55f2:	sub    %r9,%rax
    55f5:	mov    $0x0,%esi
    55fa:	cmovbe %rsi,%rax
    55fe:	mov    %rax,-0x30(%rsp)
    5603:	xor    %eax,%eax
    5605:	mov    -0x40(%rsp),%rdi
    560a:	lea    (%rdi,%r9,4),%r11
    560e:	cmp    $0x100,%rax
    5615:	jb     5542 <matmul::product+0x2d2>
    561b:	mov    -0x50(%rsp),%r9
    5620:	jmp    55c7 <matmul::product+0x357>
    5622:	lea    -0x20(%r11),%r10
    5626:	cmp    %r10,%rax
    5629:	jae    52c2 <matmul::product+0x52>
    562f:	vxorps %ymm0,%ymm0,%ymm0
    5633:	vmovups %ymm0,(%r8,%rax,4)
    5639:	vxorps %ymm0,%ymm0,%ymm0
    563d:	vmovups %ymm0,0x20(%r8,%rax,4)
    5644:	vxorps %ymm0,%ymm0,%ymm0
    5648:	vmovups %ymm0,0x40(%r8,%rax,4)
    564f:	vxorps %ymm0,%ymm0,%ymm0
    5653:	vmovups %ymm0,0x60(%r8,%rax,4)
    565a:	add    $0x20,%rax
    565e:	cmp    %r10,%rax
    5661:	jb     562f <matmul::product+0x3bf>
    5663:	jmp    52c2 <matmul::product+0x52>
    5668:	movabs $0x800000014,%rsi
    5672:	lea    -0x68(%rsp),%rsp
    5677:	lea    -0x364e(%rip),%rdi        # 2030 <_table_built_in-0xeb0>
    567e:	vzeroupper
    5681:	cmp    %r15,%rsp
    5684:	jl     162f0 <_overflow>
    568a:	call   13960 <core::slice::out_of_bounds>
    568f:	ud2
    5691:	movabs $0xb00000017,%rsi
    569b:	jmp    5672 <matmul::product+0x402>
    569d:	movabs $0xb00000038,%rsi
    56a7:	jmp    5672 <matmul::product+0x402>
