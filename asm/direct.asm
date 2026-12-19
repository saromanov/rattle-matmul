
bin/direct/mm:     file format elf64-x86-64


Disassembly of section .text:

0000000000004d30 <matmul::mac::product>:
    4d30:	mov    %rbx,-0x8(%rsp)
    4d35:	mov    %rbp,-0x10(%rsp)
    4d3a:	mov    %rdi,%rbp
    4d3d:	mov    %r8,%rbx
    4d40:	cmp    $0x10000,%rsi
    4d47:	jne    4d6a <matmul::mac::product+0x3a>
    4d49:	cmp    $0x10000,%rcx
    4d50:	jne    4d6a <matmul::mac::product+0x3a>
    4d52:	cmp    $0x10000,%r9
    4d59:	jne    4d6a <matmul::mac::product+0x3a>
    4d5b:	xor    %ecx,%ecx
    4d5d:	cmp    $0x100,%rcx
    4d64:	jb     5103 <matmul::mac::product+0x3d3>
    4d6a:	mov    -0x10(%rsp),%rbp
    4d6f:	mov    -0x8(%rsp),%rbx
    4d74:	vzeroupper
    4d77:	ret
    4d78:	vmovups (%rdx,%rax,4),%ymm1
    4d7d:	vmovss (%rdi,%rsi,4),%xmm0
    4d82:	vpunpckldq %xmm0,%xmm0,%xmm0
    4d86:	vpbroadcastq %xmm0,%ymm0
    4d8b:	vpmulld %ymm1,%ymm0,%ymm1
    4d90:	vpaddd (%r9),%ymm1,%ymm1
    4d95:	vmovups %ymm1,(%r9)
    4d9a:	vpmulld 0x20(%rdx,%rax,4),%ymm0,%ymm1
    4da1:	vpaddd 0x20(%r9),%ymm1,%ymm1
    4da7:	vmovups %ymm1,0x20(%r9)
    4dad:	vpmulld 0x40(%rdx,%rax,4),%ymm0,%ymm1
    4db4:	vpaddd 0x40(%r9),%ymm1,%ymm1
    4dba:	vmovups %ymm1,0x40(%r9)
    4dc0:	vpmulld 0x60(%rdx,%rax,4),%ymm0,%ymm1
    4dc7:	vpaddd 0x60(%r9),%ymm1,%ymm1
    4dcd:	vmovups %ymm1,0x60(%r9)
    4dd3:	vpmulld 0x80(%rdx,%rax,4),%ymm0,%ymm1
    4ddd:	vpaddd 0x80(%r9),%ymm1,%ymm1
    4de6:	vmovups %ymm1,0x80(%r9)
    4def:	vpmulld 0xa0(%rdx,%rax,4),%ymm0,%ymm1
    4df9:	vpaddd 0xa0(%r9),%ymm1,%ymm1
    4e02:	vmovups %ymm1,0xa0(%r9)
    4e0b:	vpmulld 0xc0(%rdx,%rax,4),%ymm0,%ymm1
    4e15:	vpaddd 0xc0(%r9),%ymm1,%ymm1
    4e1e:	vmovups %ymm1,0xc0(%r9)
    4e27:	vpmulld 0xe0(%rdx,%rax,4),%ymm0,%ymm1
    4e31:	vpaddd 0xe0(%r9),%ymm1,%ymm1
    4e3a:	vmovups %ymm1,0xe0(%r9)
    4e43:	vpmulld 0x100(%rdx,%rax,4),%ymm0,%ymm1
    4e4d:	vpaddd 0x100(%r9),%ymm1,%ymm1
    4e56:	vmovups %ymm1,0x100(%r9)
    4e5f:	vpmulld 0x120(%rdx,%rax,4),%ymm0,%ymm1
    4e69:	vpaddd 0x120(%r9),%ymm1,%ymm1
    4e72:	vmovups %ymm1,0x120(%r9)
    4e7b:	vpmulld 0x140(%rdx,%rax,4),%ymm0,%ymm1
    4e85:	vpaddd 0x140(%r9),%ymm1,%ymm1
    4e8e:	vmovups %ymm1,0x140(%r9)
    4e97:	vpmulld 0x160(%rdx,%rax,4),%ymm0,%ymm1
    4ea1:	vpaddd 0x160(%r9),%ymm1,%ymm1
    4eaa:	vmovups %ymm1,0x160(%r9)
    4eb3:	vpmulld 0x180(%rdx,%rax,4),%ymm0,%ymm1
    4ebd:	vpaddd 0x180(%r9),%ymm1,%ymm1
    4ec6:	vmovups %ymm1,0x180(%r9)
    4ecf:	vpmulld 0x1a0(%rdx,%rax,4),%ymm0,%ymm1
    4ed9:	vpaddd 0x1a0(%r9),%ymm1,%ymm1
    4ee2:	vmovups %ymm1,0x1a0(%r9)
    4eeb:	vpmulld 0x1c0(%rdx,%rax,4),%ymm0,%ymm1
    4ef5:	vpaddd 0x1c0(%r9),%ymm1,%ymm1
    4efe:	vmovups %ymm1,0x1c0(%r9)
    4f07:	vpmulld 0x1e0(%rdx,%rax,4),%ymm0,%ymm1
    4f11:	vpaddd 0x1e0(%r9),%ymm1,%ymm1
    4f1a:	vmovups %ymm1,0x1e0(%r9)
    4f23:	vpmulld 0x200(%rdx,%rax,4),%ymm0,%ymm1
    4f2d:	vpaddd 0x200(%r9),%ymm1,%ymm1
    4f36:	vmovups %ymm1,0x200(%r9)
    4f3f:	vpmulld 0x220(%rdx,%rax,4),%ymm0,%ymm1
    4f49:	vpaddd 0x220(%r9),%ymm1,%ymm1
    4f52:	vmovups %ymm1,0x220(%r9)
    4f5b:	vpmulld 0x240(%rdx,%rax,4),%ymm0,%ymm1
    4f65:	vpaddd 0x240(%r9),%ymm1,%ymm1
    4f6e:	vmovups %ymm1,0x240(%r9)
    4f77:	vpmulld 0x260(%rdx,%rax,4),%ymm0,%ymm1
    4f81:	vpaddd 0x260(%r9),%ymm1,%ymm1
    4f8a:	vmovups %ymm1,0x260(%r9)
    4f93:	vpmulld 0x280(%rdx,%rax,4),%ymm0,%ymm1
    4f9d:	vpaddd 0x280(%r9),%ymm1,%ymm1
    4fa6:	vmovups %ymm1,0x280(%r9)
    4faf:	vpmulld 0x2a0(%rdx,%rax,4),%ymm0,%ymm1
    4fb9:	vpaddd 0x2a0(%r9),%ymm1,%ymm1
    4fc2:	vmovups %ymm1,0x2a0(%r9)
    4fcb:	vpmulld 0x2c0(%rdx,%rax,4),%ymm0,%ymm1
    4fd5:	vpaddd 0x2c0(%r9),%ymm1,%ymm1
    4fde:	vmovups %ymm1,0x2c0(%r9)
    4fe7:	vpmulld 0x2e0(%rdx,%rax,4),%ymm0,%ymm1
    4ff1:	vpaddd 0x2e0(%r9),%ymm1,%ymm1
    4ffa:	vmovups %ymm1,0x2e0(%r9)
    5003:	vpmulld 0x300(%rdx,%rax,4),%ymm0,%ymm1
    500d:	vpaddd 0x300(%r9),%ymm1,%ymm1
    5016:	vmovups %ymm1,0x300(%r9)
    501f:	vpmulld 0x320(%rdx,%rax,4),%ymm0,%ymm1
    5029:	vpaddd 0x320(%r9),%ymm1,%ymm1
    5032:	vmovups %ymm1,0x320(%r9)
    503b:	vpmulld 0x340(%rdx,%rax,4),%ymm0,%ymm1
    5045:	vpaddd 0x340(%r9),%ymm1,%ymm1
    504e:	vmovups %ymm1,0x340(%r9)
    5057:	vpmulld 0x360(%rdx,%rax,4),%ymm0,%ymm1
    5061:	vpaddd 0x360(%r9),%ymm1,%ymm1
    506a:	vmovups %ymm1,0x360(%r9)
    5073:	vpmulld 0x380(%rdx,%rax,4),%ymm0,%ymm1
    507d:	vpaddd 0x380(%r9),%ymm1,%ymm1
    5086:	vmovups %ymm1,0x380(%r9)
    508f:	vpmulld 0x3a0(%rdx,%rax,4),%ymm0,%ymm1
    5099:	vpaddd 0x3a0(%r9),%ymm1,%ymm1
    50a2:	vmovups %ymm1,0x3a0(%r9)
    50ab:	vpmulld 0x3c0(%rdx,%rax,4),%ymm0,%ymm1
    50b5:	vpaddd 0x3c0(%r9),%ymm1,%ymm1
    50be:	vmovups %ymm1,0x3c0(%r9)
    50c7:	vpmulld 0x3e0(%rdx,%rax,4),%ymm0,%ymm0
    50d1:	vpaddd 0x3e0(%r9),%ymm0,%ymm0
    50da:	vmovups %ymm0,0x3e0(%r9)
    50e3:	mov    %r11,%rsi
    50e6:	cmp    $0x100,%rsi
    50ed:	jb     51ee <matmul::mac::product+0x4be>
    50f3:	mov    %r8,%rcx
    50f6:	cmp    $0x100,%rcx
    50fd:	jae    4d6a <matmul::mac::product+0x3a>
    5103:	lea    0x1(%rcx),%r8
    5107:	xor    %eax,%eax
    5109:	shl    $0x8,%rcx
    510d:	lea    (%rbx,%rcx,4),%r9
    5111:	cmp    $0xe0,%rax
    5118:	jae    5152 <matmul::mac::product+0x422>
    511a:	vxorps %ymm0,%ymm0,%ymm0
    511e:	vmovups %ymm0,(%r9,%rax,4)
    5124:	vxorps %ymm0,%ymm0,%ymm0
    5128:	vmovups %ymm0,0x20(%r9,%rax,4)
    512f:	vxorps %ymm0,%ymm0,%ymm0
    5133:	vmovups %ymm0,0x40(%r9,%rax,4)
    513a:	vxorps %ymm0,%ymm0,%ymm0
    513e:	vmovups %ymm0,0x60(%r9,%rax,4)
    5145:	add    $0x20,%rax
    5149:	cmp    $0xe0,%rax
    5150:	jb     511a <matmul::mac::product+0x3ea>
    5152:	vxorps %xmm0,%xmm0,%xmm0
    5156:	vmovups %xmm0,(%r9,%rax,4)
    515c:	vmovups %xmm0,0x10(%r9,%rax,4)
    5163:	add    $0x8,%rax
    5167:	cmp    $0x100,%rax
    516e:	jne    5152 <matmul::mac::product+0x422>
    5170:	lea    0x0(%rbp,%rcx,4),%rdi
    5175:	xor    %esi,%esi
    5177:	cmp    $0x100,%rsi
    517e:	jb     51ee <matmul::mac::product+0x4be>
    5180:	mov    %r8,%rcx
    5183:	jmp    50f6 <matmul::mac::product+0x3c6>
    5188:	mov    (%rcx,%rax,4),%esi
    518b:	imul   %r10d,%esi
    518f:	add    %esi,(%r9,%rax,4)
    5193:	mov    0x4(%rcx,%rax,4),%esi
    5197:	imul   %r10d,%esi
    519b:	add    %esi,0x4(%r9,%rax,4)
    51a0:	mov    0x8(%rcx,%rax,4),%esi
    51a4:	imul   %r10d,%esi
    51a8:	add    %esi,0x8(%r9,%rax,4)
    51ad:	mov    0xc(%rcx,%rax,4),%esi
    51b1:	imul   %r10d,%esi
    51b5:	add    %esi,0xc(%r9,%rax,4)
    51ba:	add    $0x4,%rax
    51be:	cmp    $0xfc,%rax
    51c5:	jb     5188 <matmul::mac::product+0x458>
    51c7:	mov    (%rcx,%rax,4),%esi
    51ca:	imul   %r10d,%esi
    51ce:	add    %esi,(%r9,%rax,4)
    51d2:	inc    %rax
    51d5:	cmp    $0x100,%rax
    51dc:	jb     51c7 <matmul::mac::product+0x497>
    51de:	mov    %r11,%rsi
    51e1:	cmp    $0x100,%rsi
    51e8:	jae    50f3 <matmul::mac::product+0x3c3>
    51ee:	lea    0x1(%rsi),%r11
    51f2:	mov    %rsi,%rax
    51f5:	shl    $0x8,%rax
    51f9:	lea    (%rdx,%rax,4),%rcx
    51fd:	mov    %r9,%r10
    5200:	sub    %rcx,%r10
    5203:	dec    %r10
    5206:	cmp    $0xbf,%r10
    520d:	jae    4d78 <matmul::mac::product+0x48>
    5213:	xor    %eax,%eax
    5215:	mov    (%rdi,%rsi,4),%r10d
    5219:	cmp    $0xfc,%rax
    5220:	jb     5188 <matmul::mac::product+0x458>
    5226:	jmp    51c7 <matmul::mac::product+0x497>
