
Disassembly of section .text:

0000000000005270 <matmul::product>:
    5270:	mov    %rbx,-0x8(%rsp)
    5275:	mov    %rbp,-0x10(%rsp)
    527a:	mov    %r12,-0x18(%rsp)
    527f:	mov    %r13,-0x20(%rsp)
    5284:	mov    %rdi,-0x38(%rsp)
    5289:	mov    %rsi,-0x28(%rsp)
    528e:	mov    %rdx,%r12
    5291:	mov    %rcx,%rbx
    5294:	mov    %r8,%r13
    5297:	test   %r9,%r9
    529a:	je     5310 <matmul::product+0xa0>
    529c:	mov    %r9,%r10
    529f:	mov    %r8,%rax
    52a2:	cmp    $0x8,%r9
    52a6:	jb     535a <matmul::product+0xea>
    52ac:	mov    %r9,%r11
    52af:	and    $0xfffffffffffffff8,%r11
    52b3:	xor    %eax,%eax
    52b5:	cmp    $0xe0,%r11
    52bc:	jae    543f <matmul::product+0x1cf>
    52c2:	vxorps %xmm0,%xmm0,%xmm0
    52c6:	vmovups %xmm0,0x0(%r13,%rax,4)
    52cd:	vmovups %xmm0,0x10(%r13,%rax,4)
    52d4:	add    $0x8,%rax
    52d8:	cmp    %r11,%rax
    52db:	jne    52c2 <matmul::product+0x52>
    52dd:	cmp    %r9,%r11
    52e0:	je     52f7 <matmul::product+0x87>
    52e2:	vxorps %xmm0,%xmm0,%xmm0
    52e6:	vmovups %xmm0,-0x20(%r13,%r9,4)
    52ed:	vmovups %xmm0,-0x10(%r13,%r9,4)
    52f4:	mov    %r9,%r11
    52f7:	lea    -0x1(%r11),%rax
    52fb:	lea    -0x1(%r9),%r10
    52ff:	sub    %rax,%r10
    5302:	lea    0x4(%r13),%rbp
    5306:	lea    0x0(%rbp,%rax,4),%rax
    530b:	cmp    %r9,%r11
    530e:	jne    535a <matmul::product+0xea>
    5310:	xor    %esi,%esi
    5312:	cmp    $0x100,%rsi
    5319:	jb     540d <matmul::product+0x19d>
    531f:	mov    -0x20(%rsp),%r13
    5324:	mov    -0x18(%rsp),%r12
    5329:	mov    -0x10(%rsp),%rbp
    532e:	mov    -0x8(%rsp),%rbx
    5333:	vzeroupper
    5336:	ret
    5337:	movl   $0x0,(%rax)
    533d:	movl   $0x0,0x4(%rax)
    5344:	movl   $0x0,0x8(%rax)
    534b:	add    $0xfffffffffffffffc,%r10
    534f:	movl   $0x0,0xc(%rax)
    5356:	add    $0x10,%rax
    535a:	cmp    $0x4,%r10
    535e:	ja     5337 <matmul::product+0xc7>
    5360:	dec    %r10
    5363:	movl   $0x0,(%rax)
    5369:	je     5310 <matmul::product+0xa0>
    536b:	add    $0x4,%rax
    536f:	dec    %r10
    5372:	movl   $0x0,(%rax)
    5378:	jne    536b <matmul::product+0xfb>
    537a:	jmp    5310 <matmul::product+0xa0>
    537c:	mov    %r8,%r10
    537f:	cmp    $0x100,%r10
    5386:	jae    53fb <matmul::product+0x18b>
    5388:	lea    0x1(%r10),%r8
    538c:	lea    (%rsi,%r10,1),%rax
    5390:	cmp    -0x28(%rsp),%rax
    5395:	jae    5486 <matmul::product+0x216>
    539b:	mov    %r10,%rcx
    539e:	shl    $0x8,%rcx
    53a2:	lea    (%r12,%rcx,4),%rdx
    53a6:	xor    %eax,%eax
    53a8:	mov    0x0(%rbp,%r10,4),%edi
    53ad:	lea    (%rsi,%rax,1),%r10
    53b1:	cmp    %r9,%r10
    53b4:	jae    54af <matmul::product+0x23f>
    53ba:	lea    (%rcx,%rax,1),%r10
    53be:	cmp    %rbx,%r10
    53c1:	jae    54bb <matmul::product+0x24b>
    53c7:	mov    (%rdx,%rax,4),%r10d
    53cb:	imul   %edi,%r10d
    53cf:	jo     54c7 <matmul::product+0x257>
    53d5:	add    (%r11,%rax,4),%r10d
    53d9:	jo     54f5 <matmul::product+0x285>
    53df:	mov    %r10d,(%r11,%rax,4)
    53e3:	inc    %rax
    53e6:	cmp    $0x100,%rax
    53ed:	jb     53ad <matmul::product+0x13d>
    53ef:	mov    %r8,%r10
    53f2:	cmp    $0x100,%r10
    53f9:	jb     5388 <matmul::product+0x118>
    53fb:	mov    -0x30(%rsp),%rsi
    5400:	cmp    $0x100,%rsi
    5407:	jae    531f <matmul::product+0xaf>
    540d:	lea    0x1(%rsi),%rax
    5411:	mov    %rax,-0x30(%rsp)
    5416:	shl    $0x8,%rsi
    541a:	mov    -0x38(%rsp),%rcx
    541f:	lea    (%rcx,%rsi,4),%rbp
    5423:	xor    %r10d,%r10d
    5426:	lea    0x0(%r13,%rsi,4),%r11
    542b:	cmp    $0x100,%r10
    5432:	jb     5388 <matmul::product+0x118>
    5438:	mov    -0x30(%rsp),%rsi
    543d:	jmp    5400 <matmul::product+0x190>
    543f:	lea    -0x20(%r11),%r10
    5443:	cmp    %r10,%rax
    5446:	jae    52c2 <matmul::product+0x52>
    544c:	vxorps %ymm0,%ymm0,%ymm0
    5450:	vmovups %ymm0,0x0(%r13,%rax,4)
    5457:	vxorps %ymm0,%ymm0,%ymm0
    545b:	vmovups %ymm0,0x20(%r13,%rax,4)
    5462:	vxorps %ymm0,%ymm0,%ymm0
    5466:	vmovups %ymm0,0x40(%r13,%rax,4)
    546d:	vxorps %ymm0,%ymm0,%ymm0
    5471:	vmovups %ymm0,0x60(%r13,%rax,4)
    5478:	add    $0x20,%rax
    547c:	cmp    %r10,%rax
    547f:	jb     544c <matmul::product+0x1dc>
    5481:	jmp    52c2 <matmul::product+0x52>
    5486:	movabs $0x800000014,%rsi
    5490:	lea    -0x48(%rsp),%rsp
    5495:	lea    -0x346c(%rip),%rdi        # 2030 <_table_built_in-0xeb0>
    549c:	vzeroupper
    549f:	cmp    %r15,%rsp
    54a2:	jl     16150 <_overflow>
    54a8:	call   137c0 <core::slice::out_of_bounds>
    54ad:	ud2
    54af:	movabs $0xb00000017,%rsi
    54b9:	jmp    5490 <matmul::product+0x220>
    54bb:	movabs $0xb00000022,%rsi
    54c5:	jmp    5490 <matmul::product+0x220>
    54c7:	mov    $0x2,%edi
    54cc:	movabs $0xb0000001e,%rdx
    54d6:	lea    -0x48(%rsp),%rsp
    54db:	lea    -0x34b2(%rip),%rsi        # 2030 <_table_built_in-0xeb0>
    54e2:	vzeroupper
    54e5:	cmp    %r15,%rsp
    54e8:	jl     16150 <_overflow>
    54ee:	call   135d0 <core::panicking::failed_operator_at>
    54f3:	ud2
    54f5:	xor    %edi,%edi
    54f7:	movabs $0xb00000017,%rdx
    5501:	jmp    54d6 <matmul::product+0x266>
