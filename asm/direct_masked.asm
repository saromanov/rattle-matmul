
bin/direct_masked/mm:     file format elf64-x86-64


Disassembly of section .text:

0000000000004d30 <matmul::mac::product>:
    4d30:	mov    %rbx,-0x8(%rsp)
    4d35:	mov    %rbp,-0x10(%rsp)
    4d3a:	mov    %r12,-0x18(%rsp)
    4d3f:	mov    %rdi,%r12
    4d42:	mov    %rdx,%rbx
    4d45:	mov    %r8,%rbp
    4d48:	cmp    $0x10000,%rsi
    4d4f:	jne    4d8f <matmul::mac::product+0x5f>
    4d51:	cmp    $0x10000,%rcx
    4d58:	jne    4d8f <matmul::mac::product+0x5f>
    4d5a:	cmp    $0x10000,%r9
    4d61:	jne    4d8f <matmul::mac::product+0x5f>
    4d63:	lea    0x286(%rip),%rax        # 4ff0 <matmul::mac::product+0x2c0>
    4d6a:	vmovups 0x20(%rax),%xmm0
    4d6f:	vinserti128 $0x1,%xmm0,%ymm0,%ymm4
    4d75:	vmovups 0x40(%rax),%xmm0
    4d7a:	vinserti128 $0x1,%xmm0,%ymm0,%ymm3
    4d80:	xor    %esi,%esi
    4d82:	cmp    $0x100,%rsi
    4d89:	jb     4f76 <matmul::mac::product+0x246>
    4d8f:	mov    -0x18(%rsp),%r12
    4d94:	mov    -0x10(%rsp),%rbp
    4d99:	mov    -0x8(%rsp),%rbx
    4d9e:	vzeroupper
    4da1:	ret
    4da2:	movzbl (%rdi,%r9,4),%r11d
    4da7:	vmovq  %r11,%xmm0
    4dac:	vpunpckldq %xmm0,%xmm0,%xmm0
    4db0:	vpbroadcastq %xmm0,%ymm0
    4db5:	xor    %eax,%eax
    4db7:	cmp    $0xe8,%rax
    4dbe:	jae    4e33 <matmul::mac::product+0x103>
    4dc0:	vmovups (%rcx,%rax,4),%ymm1
    4dc5:	vandps %ymm4,%ymm1,%ymm2
    4dc9:	vmovups (%rsi,%rax,4),%ymm1
    4dce:	vandps %ymm3,%ymm1,%ymm1
    4dd2:	vpmulld %ymm1,%ymm0,%ymm1
    4dd7:	vpaddd %ymm1,%ymm2,%ymm1
    4ddb:	vmovups %ymm1,(%rcx,%rax,4)
    4de0:	vmovups 0x20(%rcx,%rax,4),%ymm1
    4de6:	vandps %ymm4,%ymm1,%ymm2
    4dea:	vmovups 0x20(%rsi,%rax,4),%ymm1
    4df0:	vandps %ymm3,%ymm1,%ymm1
    4df4:	vpmulld %ymm1,%ymm0,%ymm1
    4df9:	vpaddd %ymm1,%ymm2,%ymm1
    4dfd:	vmovups %ymm1,0x20(%rcx,%rax,4)
    4e03:	vmovups 0x40(%rcx,%rax,4),%ymm1
    4e09:	vandps %ymm4,%ymm1,%ymm2
    4e0d:	vmovups 0x40(%rsi,%rax,4),%ymm1
    4e13:	vandps %ymm3,%ymm1,%ymm1
    4e17:	vpmulld %ymm1,%ymm0,%ymm1
    4e1c:	vpaddd %ymm1,%ymm2,%ymm1
    4e20:	vmovups %ymm1,0x40(%rcx,%rax,4)
    4e26:	add    $0x18,%rax
    4e2a:	cmp    $0xe8,%rax
    4e31:	jb     4dc0 <matmul::mac::product+0x90>
    4e33:	vmovups (%rcx,%rax,4),%ymm1
    4e38:	vandps %ymm4,%ymm1,%ymm2
    4e3c:	vmovups (%rsi,%rax,4),%ymm1
    4e41:	vandps %ymm3,%ymm1,%ymm1
    4e45:	vpmulld %ymm1,%ymm0,%ymm1
    4e4a:	vpaddd %ymm1,%ymm2,%ymm1
    4e4e:	vmovups %ymm1,(%rcx,%rax,4)
    4e53:	add    $0x8,%rax
    4e57:	cmp    $0x100,%rax
    4e5e:	jne    4e33 <matmul::mac::product+0x103>
    4e60:	mov    %rdx,%r9
    4e63:	cmp    $0x100,%r9
    4e6a:	jae    4f66 <matmul::mac::product+0x236>
    4e70:	lea    0x1(%r9),%rdx
    4e74:	mov    %r9,%rax
    4e77:	shl    $0x8,%rax
    4e7b:	lea    (%rbx,%rax,4),%rsi
    4e7f:	mov    %rcx,%rax
    4e82:	sub    %rsi,%rax
    4e85:	dec    %rax
    4e88:	cmp    $0xbf,%rax
    4e8f:	jae    4da2 <matmul::mac::product+0x72>
    4e95:	xor    %eax,%eax
    4e97:	movzbl (%rdi,%r9,4),%r11d
    4e9c:	cmp    $0xfc,%rax
    4ea3:	jae    4f2f <matmul::mac::product+0x1ff>
    4ea9:	mov    (%rcx,%rax,4),%r9d
    4ead:	and    $0xffffff,%r9d
    4eb4:	movzbl (%rsi,%rax,4),%r10d
    4eb9:	imul   %r11,%r10
    4ebd:	add    %r10d,%r9d
    4ec0:	mov    %r9d,(%rcx,%rax,4)
    4ec4:	mov    0x4(%rcx,%rax,4),%r9d
    4ec9:	and    $0xffffff,%r9d
    4ed0:	movzbl 0x4(%rsi,%rax,4),%r10d
    4ed6:	imul   %r11,%r10
    4eda:	add    %r10d,%r9d
    4edd:	mov    %r9d,0x4(%rcx,%rax,4)
    4ee2:	mov    0x8(%rcx,%rax,4),%r9d
    4ee7:	and    $0xffffff,%r9d
    4eee:	movzbl 0x8(%rsi,%rax,4),%r10d
    4ef4:	imul   %r11,%r10
    4ef8:	add    %r10d,%r9d
    4efb:	mov    %r9d,0x8(%rcx,%rax,4)
    4f00:	mov    0xc(%rcx,%rax,4),%r9d
    4f05:	and    $0xffffff,%r9d
    4f0c:	movzbl 0xc(%rsi,%rax,4),%r10d
    4f12:	imul   %r11,%r10
    4f16:	add    %r10d,%r9d
    4f19:	mov    %r9d,0xc(%rcx,%rax,4)
    4f1e:	add    $0x4,%rax
    4f22:	cmp    $0xfc,%rax
    4f29:	jb     4ea9 <matmul::mac::product+0x179>
    4f2f:	mov    (%rcx,%rax,4),%r9d
    4f33:	and    $0xffffff,%r9d
    4f3a:	movzbl (%rsi,%rax,4),%r10d
    4f3f:	imul   %r11,%r10
    4f43:	add    %r10d,%r9d
    4f46:	mov    %r9d,(%rcx,%rax,4)
    4f4a:	inc    %rax
    4f4d:	cmp    $0x100,%rax
    4f54:	jb     4f2f <matmul::mac::product+0x1ff>
    4f56:	mov    %rdx,%r9
    4f59:	cmp    $0x100,%r9
    4f60:	jb     4e70 <matmul::mac::product+0x140>
    4f66:	mov    %r8,%rsi
    4f69:	cmp    $0x100,%rsi
    4f70:	jae    4d8f <matmul::mac::product+0x5f>
    4f76:	lea    0x1(%rsi),%r8
    4f7a:	xor    %eax,%eax
    4f7c:	shl    $0x8,%rsi
    4f80:	lea    0x0(%rbp,%rsi,4),%rcx
    4f85:	cmp    $0xe0,%rax
    4f8c:	jae    4fc2 <matmul::mac::product+0x292>
    4f8e:	vxorps %ymm0,%ymm0,%ymm0
    4f92:	vmovups %ymm0,(%rcx,%rax,4)
    4f97:	vxorps %ymm0,%ymm0,%ymm0
    4f9b:	vmovups %ymm0,0x20(%rcx,%rax,4)
    4fa1:	vxorps %ymm0,%ymm0,%ymm0
    4fa5:	vmovups %ymm0,0x40(%rcx,%rax,4)
    4fab:	vxorps %ymm0,%ymm0,%ymm0
    4faf:	vmovups %ymm0,0x60(%rcx,%rax,4)
    4fb5:	add    $0x20,%rax
    4fb9:	cmp    $0xe0,%rax
    4fc0:	jb     4f8e <matmul::mac::product+0x25e>
    4fc2:	vxorps %xmm0,%xmm0,%xmm0
    4fc6:	vmovups %xmm0,(%rcx,%rax,4)
    4fcb:	vmovups %xmm0,0x10(%rcx,%rax,4)
    4fd1:	add    $0x8,%rax
    4fd5:	cmp    $0x100,%rax
    4fdc:	jne    4fc2 <matmul::mac::product+0x292>
    4fde:	lea    (%r12,%rsi,4),%rdi
    4fe2:	xor    %r9d,%r9d
    4fe5:	cmp    $0x100,%r9
    4fec:	jb     4e70 <matmul::mac::product+0x140>
    4ff2:	mov    %r8,%rsi
    4ff5:	jmp    4f69 <matmul::mac::product+0x239>
    4ffa:	int3
    4ffb:	int3
    4ffc:	int3
    4ffd:	int3
    4ffe:	int3
    4fff:	int3
    5000:	(bad)
    5001:	(bad)
    5002:	incl   (%rax)
    5004:	(bad)
    5005:	(bad)
    5006:	incl   (%rax)
	...
    5010:	(bad)
    5011:	(bad)
    5012:	incl   (%rax)
    5014:	(bad)
    5015:	(bad)
    5016:	incl   (%rax)
    5018:	(bad)
    5019:	(bad)
    501a:	incl   (%rax)
    501c:	(bad)
    501d:	(bad)
    501e:	incl   (%rax)
    5020:	incl   (%rax)
    5022:	add    %al,(%rax)
    5024:	incl   (%rax)
	...
    502e:	add    %al,(%rax)
    5030:	incl   (%rax)
    5032:	add    %al,(%rax)
    5034:	incl   (%rax)
    5036:	add    %al,(%rax)
    5038:	incl   (%rax)
    503a:	add    %al,(%rax)
    503c:	incl   (%rax)
	...
