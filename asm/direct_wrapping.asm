
bin/direct_wrapping/mm:     file format elf64-x86-64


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
    4d64:	jb     5183 <matmul::mac::product+0x453>
    4d6a:	mov    -0x10(%rsp),%rbp
    4d6f:	mov    -0x8(%rsp),%rbx
    4d74:	vzeroupper
    4d77:	ret
    4d78:	vmovups (%r9),%ymm2
    4d7d:	vmovups (%rdx,%rax,4),%ymm1
    4d82:	vmovss (%rdi,%rsi,4),%xmm0
    4d87:	vpunpckldq %xmm0,%xmm0,%xmm0
    4d8b:	vpbroadcastq %xmm0,%ymm0
    4d90:	vpmulld %ymm1,%ymm0,%ymm1
    4d95:	vpaddd %ymm1,%ymm2,%ymm1
    4d99:	vmovups %ymm1,(%r9)
    4d9e:	vmovups 0x20(%r9),%ymm2
    4da4:	vpmulld 0x20(%rdx,%rax,4),%ymm0,%ymm1
    4dab:	vpaddd %ymm1,%ymm2,%ymm1
    4daf:	vmovups %ymm1,0x20(%r9)
    4db5:	vmovups 0x40(%r9),%ymm2
    4dbb:	vpmulld 0x40(%rdx,%rax,4),%ymm0,%ymm1
    4dc2:	vpaddd %ymm1,%ymm2,%ymm1
    4dc6:	vmovups %ymm1,0x40(%r9)
    4dcc:	vmovups 0x60(%r9),%ymm2
    4dd2:	vpmulld 0x60(%rdx,%rax,4),%ymm0,%ymm1
    4dd9:	vpaddd %ymm1,%ymm2,%ymm1
    4ddd:	vmovups %ymm1,0x60(%r9)
    4de3:	vmovups 0x80(%r9),%ymm2
    4dec:	vpmulld 0x80(%rdx,%rax,4),%ymm0,%ymm1
    4df6:	vpaddd %ymm1,%ymm2,%ymm1
    4dfa:	vmovups %ymm1,0x80(%r9)
    4e03:	vmovups 0xa0(%r9),%ymm2
    4e0c:	vpmulld 0xa0(%rdx,%rax,4),%ymm0,%ymm1
    4e16:	vpaddd %ymm1,%ymm2,%ymm1
    4e1a:	vmovups %ymm1,0xa0(%r9)
    4e23:	vmovups 0xc0(%r9),%ymm2
    4e2c:	vpmulld 0xc0(%rdx,%rax,4),%ymm0,%ymm1
    4e36:	vpaddd %ymm1,%ymm2,%ymm1
    4e3a:	vmovups %ymm1,0xc0(%r9)
    4e43:	vmovups 0xe0(%r9),%ymm2
    4e4c:	vpmulld 0xe0(%rdx,%rax,4),%ymm0,%ymm1
    4e56:	vpaddd %ymm1,%ymm2,%ymm1
    4e5a:	vmovups %ymm1,0xe0(%r9)
    4e63:	vmovups 0x100(%r9),%ymm2
    4e6c:	vpmulld 0x100(%rdx,%rax,4),%ymm0,%ymm1
    4e76:	vpaddd %ymm1,%ymm2,%ymm1
    4e7a:	vmovups %ymm1,0x100(%r9)
    4e83:	vmovups 0x120(%r9),%ymm2
    4e8c:	vpmulld 0x120(%rdx,%rax,4),%ymm0,%ymm1
    4e96:	vpaddd %ymm1,%ymm2,%ymm1
    4e9a:	vmovups %ymm1,0x120(%r9)
    4ea3:	vmovups 0x140(%r9),%ymm2
    4eac:	vpmulld 0x140(%rdx,%rax,4),%ymm0,%ymm1
    4eb6:	vpaddd %ymm1,%ymm2,%ymm1
    4eba:	vmovups %ymm1,0x140(%r9)
    4ec3:	vmovups 0x160(%r9),%ymm2
    4ecc:	vpmulld 0x160(%rdx,%rax,4),%ymm0,%ymm1
    4ed6:	vpaddd %ymm1,%ymm2,%ymm1
    4eda:	vmovups %ymm1,0x160(%r9)
    4ee3:	vmovups 0x180(%r9),%ymm2
    4eec:	vpmulld 0x180(%rdx,%rax,4),%ymm0,%ymm1
    4ef6:	vpaddd %ymm1,%ymm2,%ymm1
    4efa:	vmovups %ymm1,0x180(%r9)
    4f03:	vmovups 0x1a0(%r9),%ymm2
    4f0c:	vpmulld 0x1a0(%rdx,%rax,4),%ymm0,%ymm1
    4f16:	vpaddd %ymm1,%ymm2,%ymm1
    4f1a:	vmovups %ymm1,0x1a0(%r9)
    4f23:	vmovups 0x1c0(%r9),%ymm2
    4f2c:	vpmulld 0x1c0(%rdx,%rax,4),%ymm0,%ymm1
    4f36:	vpaddd %ymm1,%ymm2,%ymm1
    4f3a:	vmovups %ymm1,0x1c0(%r9)
    4f43:	vmovups 0x1e0(%r9),%ymm2
    4f4c:	vpmulld 0x1e0(%rdx,%rax,4),%ymm0,%ymm1
    4f56:	vpaddd %ymm1,%ymm2,%ymm1
    4f5a:	vmovups %ymm1,0x1e0(%r9)
    4f63:	vmovups 0x200(%r9),%ymm2
    4f6c:	vpmulld 0x200(%rdx,%rax,4),%ymm0,%ymm1
    4f76:	vpaddd %ymm1,%ymm2,%ymm1
    4f7a:	vmovups %ymm1,0x200(%r9)
    4f83:	vmovups 0x220(%r9),%ymm2
    4f8c:	vpmulld 0x220(%rdx,%rax,4),%ymm0,%ymm1
    4f96:	vpaddd %ymm1,%ymm2,%ymm1
    4f9a:	vmovups %ymm1,0x220(%r9)
    4fa3:	vmovups 0x240(%r9),%ymm2
    4fac:	vpmulld 0x240(%rdx,%rax,4),%ymm0,%ymm1
    4fb6:	vpaddd %ymm1,%ymm2,%ymm1
    4fba:	vmovups %ymm1,0x240(%r9)
    4fc3:	vmovups 0x260(%r9),%ymm2
    4fcc:	vpmulld 0x260(%rdx,%rax,4),%ymm0,%ymm1
    4fd6:	vpaddd %ymm1,%ymm2,%ymm1
    4fda:	vmovups %ymm1,0x260(%r9)
    4fe3:	vmovups 0x280(%r9),%ymm2
    4fec:	vpmulld 0x280(%rdx,%rax,4),%ymm0,%ymm1
    4ff6:	vpaddd %ymm1,%ymm2,%ymm1
    4ffa:	vmovups %ymm1,0x280(%r9)
    5003:	vmovups 0x2a0(%r9),%ymm2
    500c:	vpmulld 0x2a0(%rdx,%rax,4),%ymm0,%ymm1
    5016:	vpaddd %ymm1,%ymm2,%ymm1
    501a:	vmovups %ymm1,0x2a0(%r9)
    5023:	vmovups 0x2c0(%r9),%ymm2
    502c:	vpmulld 0x2c0(%rdx,%rax,4),%ymm0,%ymm1
    5036:	vpaddd %ymm1,%ymm2,%ymm1
    503a:	vmovups %ymm1,0x2c0(%r9)
    5043:	vmovups 0x2e0(%r9),%ymm2
    504c:	vpmulld 0x2e0(%rdx,%rax,4),%ymm0,%ymm1
    5056:	vpaddd %ymm1,%ymm2,%ymm1
    505a:	vmovups %ymm1,0x2e0(%r9)
    5063:	vmovups 0x300(%r9),%ymm2
    506c:	vpmulld 0x300(%rdx,%rax,4),%ymm0,%ymm1
    5076:	vpaddd %ymm1,%ymm2,%ymm1
    507a:	vmovups %ymm1,0x300(%r9)
    5083:	vmovups 0x320(%r9),%ymm2
    508c:	vpmulld 0x320(%rdx,%rax,4),%ymm0,%ymm1
    5096:	vpaddd %ymm1,%ymm2,%ymm1
    509a:	vmovups %ymm1,0x320(%r9)
    50a3:	vmovups 0x340(%r9),%ymm2
    50ac:	vpmulld 0x340(%rdx,%rax,4),%ymm0,%ymm1
    50b6:	vpaddd %ymm1,%ymm2,%ymm1
    50ba:	vmovups %ymm1,0x340(%r9)
    50c3:	vmovups 0x360(%r9),%ymm2
    50cc:	vpmulld 0x360(%rdx,%rax,4),%ymm0,%ymm1
    50d6:	vpaddd %ymm1,%ymm2,%ymm1
    50da:	vmovups %ymm1,0x360(%r9)
    50e3:	vmovups 0x380(%r9),%ymm2
    50ec:	vpmulld 0x380(%rdx,%rax,4),%ymm0,%ymm1
    50f6:	vpaddd %ymm1,%ymm2,%ymm1
    50fa:	vmovups %ymm1,0x380(%r9)
    5103:	vmovups 0x3a0(%r9),%ymm2
    510c:	vpmulld 0x3a0(%rdx,%rax,4),%ymm0,%ymm1
    5116:	vpaddd %ymm1,%ymm2,%ymm1
    511a:	vmovups %ymm1,0x3a0(%r9)
    5123:	vmovups 0x3c0(%r9),%ymm2
    512c:	vpmulld 0x3c0(%rdx,%rax,4),%ymm0,%ymm1
    5136:	vpaddd %ymm1,%ymm2,%ymm1
    513a:	vmovups %ymm1,0x3c0(%r9)
    5143:	vmovups 0x3e0(%r9),%ymm1
    514c:	vpmulld 0x3e0(%rdx,%rax,4),%ymm0,%ymm0
    5156:	vpaddd %ymm0,%ymm1,%ymm0
    515a:	vmovups %ymm0,0x3e0(%r9)
    5163:	mov    %r11,%rsi
    5166:	cmp    $0x100,%rsi
    516d:	jb     526e <matmul::mac::product+0x53e>
    5173:	mov    %r8,%rcx
    5176:	cmp    $0x100,%rcx
    517d:	jae    4d6a <matmul::mac::product+0x3a>
    5183:	lea    0x1(%rcx),%r8
    5187:	xor    %eax,%eax
    5189:	shl    $0x8,%rcx
    518d:	lea    (%rbx,%rcx,4),%r9
    5191:	cmp    $0xe0,%rax
    5198:	jae    51d2 <matmul::mac::product+0x4a2>
    519a:	vxorps %ymm0,%ymm0,%ymm0
    519e:	vmovups %ymm0,(%r9,%rax,4)
    51a4:	vxorps %ymm0,%ymm0,%ymm0
    51a8:	vmovups %ymm0,0x20(%r9,%rax,4)
    51af:	vxorps %ymm0,%ymm0,%ymm0
    51b3:	vmovups %ymm0,0x40(%r9,%rax,4)
    51ba:	vxorps %ymm0,%ymm0,%ymm0
    51be:	vmovups %ymm0,0x60(%r9,%rax,4)
    51c5:	add    $0x20,%rax
    51c9:	cmp    $0xe0,%rax
    51d0:	jb     519a <matmul::mac::product+0x46a>
    51d2:	vxorps %xmm0,%xmm0,%xmm0
    51d6:	vmovups %xmm0,(%r9,%rax,4)
    51dc:	vmovups %xmm0,0x10(%r9,%rax,4)
    51e3:	add    $0x8,%rax
    51e7:	cmp    $0x100,%rax
    51ee:	jne    51d2 <matmul::mac::product+0x4a2>
    51f0:	lea    0x0(%rbp,%rcx,4),%rdi
    51f5:	xor    %esi,%esi
    51f7:	cmp    $0x100,%rsi
    51fe:	jb     526e <matmul::mac::product+0x53e>
    5200:	mov    %r8,%rcx
    5203:	jmp    5176 <matmul::mac::product+0x446>
    5208:	mov    (%rcx,%rax,4),%esi
    520b:	imul   %r10d,%esi
    520f:	add    %esi,(%r9,%rax,4)
    5213:	mov    0x4(%rcx,%rax,4),%esi
    5217:	imul   %r10d,%esi
    521b:	add    %esi,0x4(%r9,%rax,4)
    5220:	mov    0x8(%rcx,%rax,4),%esi
    5224:	imul   %r10d,%esi
    5228:	add    %esi,0x8(%r9,%rax,4)
    522d:	mov    0xc(%rcx,%rax,4),%esi
    5231:	imul   %r10d,%esi
    5235:	add    %esi,0xc(%r9,%rax,4)
    523a:	add    $0x4,%rax
    523e:	cmp    $0xfc,%rax
    5245:	jb     5208 <matmul::mac::product+0x4d8>
    5247:	mov    (%rcx,%rax,4),%esi
    524a:	imul   %r10d,%esi
    524e:	add    %esi,(%r9,%rax,4)
    5252:	inc    %rax
    5255:	cmp    $0x100,%rax
    525c:	jb     5247 <matmul::mac::product+0x517>
    525e:	mov    %r11,%rsi
    5261:	cmp    $0x100,%rsi
    5268:	jae    5173 <matmul::mac::product+0x443>
    526e:	lea    0x1(%rsi),%r11
    5272:	mov    %rsi,%rax
    5275:	shl    $0x8,%rax
    5279:	lea    (%rdx,%rax,4),%rcx
    527d:	mov    %r9,%r10
    5280:	sub    %rcx,%r10
    5283:	dec    %r10
    5286:	cmp    $0xbf,%r10
    528d:	jae    4d78 <matmul::mac::product+0x48>
    5293:	xor    %eax,%eax
    5295:	mov    (%rdi,%rsi,4),%r10d
    5299:	cmp    $0xfc,%rax
    52a0:	jb     5208 <matmul::mac::product+0x4d8>
    52a6:	jmp    5247 <matmul::mac::product+0x517>
