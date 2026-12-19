
bin/invariant/mm:     file format elf64-x86-64


Disassembly of section .text:

0000000000004d30 <matmul::mac::product>:
    4d30:	mov    %rsp,%rax
    4d33:	and    $0xffffffffffffffc0,%rsp
    4d37:	sub    $0x8,%rsp
    4d3b:	mov    %rax,(%rsp)
    4d3f:	sub    $0x478,%rsp
    4d46:	mov    %r12,0x440(%rsp)
    4d4e:	mov    %r13,0x448(%rsp)
    4d56:	mov    %rdi,%r13
    4d59:	mov    %r8,%r12
    4d5c:	cmp    $0x10000,%rsi
    4d63:	jne    4da7 <matmul::mac::product+0x77>
    4d65:	cmp    $0x10000,%rcx
    4d6c:	jne    4da7 <matmul::mac::product+0x77>
    4d6e:	cmp    $0x10000,%r9
    4d75:	jne    4da7 <matmul::mac::product+0x77>
    4d77:	mov    %rbp,0x458(%rsp)
    4d7f:	lea    0x3e0(%rsp),%rbp
    4d87:	lea    (%rsp),%rdi
    4d8b:	xor    %r8d,%r8d
    4d8e:	mov    %rbx,0x70(%rbp)
    4d92:	cmp    $0x100,%r8
    4d99:	jb     5228 <matmul::mac::product+0x4f8>
    4d9f:	mov    0x70(%rbp),%rbx
    4da3:	mov    0x78(%rbp),%rbp
    4da7:	mov    0x440(%rsp),%r12
    4daf:	mov    0x448(%rsp),%r13
    4db7:	vzeroupper
    4dba:	mov    0x478(%rsp),%rsp
    4dc2:	ret
    4dc3:	vmovups (%rdx,%rax,4),%ymm1
    4dc8:	vmovss (%r11,%rsi,4),%xmm0
    4dce:	vpunpckldq %xmm0,%xmm0,%xmm0
    4dd2:	vpbroadcastq %xmm0,%ymm0
    4dd7:	vpmulld %ymm1,%ymm0,%ymm1
    4ddc:	vpaddd (%rsp),%ymm1,%ymm1
    4de1:	vmovups %ymm1,(%rsp)
    4de6:	vpmulld 0x20(%rdx,%rax,4),%ymm0,%ymm1
    4ded:	vpaddd 0x20(%rsp),%ymm1,%ymm1
    4df3:	vmovups %ymm1,0x20(%rsp)
    4df9:	vpmulld 0x40(%rdx,%rax,4),%ymm0,%ymm1
    4e00:	vpaddd 0x40(%rsp),%ymm1,%ymm1
    4e06:	vmovups %ymm1,0x40(%rsp)
    4e0c:	vpmulld 0x60(%rdx,%rax,4),%ymm0,%ymm1
    4e13:	vpaddd 0x60(%rsp),%ymm1,%ymm1
    4e19:	vmovups %ymm1,0x60(%rsp)
    4e1f:	vpmulld 0x80(%rdx,%rax,4),%ymm0,%ymm1
    4e29:	vpaddd 0x80(%rsp),%ymm1,%ymm1
    4e32:	vmovups %ymm1,-0x360(%rbp)
    4e3a:	vpmulld 0xa0(%rdx,%rax,4),%ymm0,%ymm1
    4e44:	vpaddd 0xa0(%rsp),%ymm1,%ymm1
    4e4d:	vmovups %ymm1,-0x340(%rbp)
    4e55:	vpmulld 0xc0(%rdx,%rax,4),%ymm0,%ymm1
    4e5f:	vpaddd 0xc0(%rsp),%ymm1,%ymm1
    4e68:	vmovups %ymm1,-0x320(%rbp)
    4e70:	vpmulld 0xe0(%rdx,%rax,4),%ymm0,%ymm1
    4e7a:	vpaddd 0xe0(%rsp),%ymm1,%ymm1
    4e83:	vmovups %ymm1,-0x300(%rbp)
    4e8b:	vpmulld 0x100(%rdx,%rax,4),%ymm0,%ymm1
    4e95:	vpaddd 0x100(%rsp),%ymm1,%ymm1
    4e9e:	vmovups %ymm1,-0x2e0(%rbp)
    4ea6:	vpmulld 0x120(%rdx,%rax,4),%ymm0,%ymm1
    4eb0:	vpaddd 0x120(%rsp),%ymm1,%ymm1
    4eb9:	vmovups %ymm1,-0x2c0(%rbp)
    4ec1:	vpmulld 0x140(%rdx,%rax,4),%ymm0,%ymm1
    4ecb:	vpaddd 0x140(%rsp),%ymm1,%ymm1
    4ed4:	vmovups %ymm1,-0x2a0(%rbp)
    4edc:	vpmulld 0x160(%rdx,%rax,4),%ymm0,%ymm1
    4ee6:	vpaddd 0x160(%rsp),%ymm1,%ymm1
    4eef:	vmovups %ymm1,-0x280(%rbp)
    4ef7:	vpmulld 0x180(%rdx,%rax,4),%ymm0,%ymm1
    4f01:	vpaddd 0x180(%rsp),%ymm1,%ymm1
    4f0a:	vmovups %ymm1,-0x260(%rbp)
    4f12:	vpmulld 0x1a0(%rdx,%rax,4),%ymm0,%ymm1
    4f1c:	vpaddd 0x1a0(%rsp),%ymm1,%ymm1
    4f25:	vmovups %ymm1,-0x240(%rbp)
    4f2d:	vpmulld 0x1c0(%rdx,%rax,4),%ymm0,%ymm1
    4f37:	vpaddd 0x1c0(%rsp),%ymm1,%ymm1
    4f40:	vmovups %ymm1,-0x220(%rbp)
    4f48:	vpmulld 0x1e0(%rdx,%rax,4),%ymm0,%ymm1
    4f52:	vpaddd 0x1e0(%rsp),%ymm1,%ymm1
    4f5b:	vmovups %ymm1,-0x200(%rbp)
    4f63:	vpmulld 0x200(%rdx,%rax,4),%ymm0,%ymm1
    4f6d:	vpaddd 0x200(%rsp),%ymm1,%ymm1
    4f76:	vmovups %ymm1,-0x1e0(%rbp)
    4f7e:	vpmulld 0x220(%rdx,%rax,4),%ymm0,%ymm1
    4f88:	vpaddd 0x220(%rsp),%ymm1,%ymm1
    4f91:	vmovups %ymm1,-0x1c0(%rbp)
    4f99:	vpmulld 0x240(%rdx,%rax,4),%ymm0,%ymm1
    4fa3:	vpaddd 0x240(%rsp),%ymm1,%ymm1
    4fac:	vmovups %ymm1,-0x1a0(%rbp)
    4fb4:	vpmulld 0x260(%rdx,%rax,4),%ymm0,%ymm1
    4fbe:	vpaddd 0x260(%rsp),%ymm1,%ymm1
    4fc7:	vmovups %ymm1,-0x180(%rbp)
    4fcf:	vpmulld 0x280(%rdx,%rax,4),%ymm0,%ymm1
    4fd9:	vpaddd 0x280(%rsp),%ymm1,%ymm1
    4fe2:	vmovups %ymm1,-0x160(%rbp)
    4fea:	vpmulld 0x2a0(%rdx,%rax,4),%ymm0,%ymm1
    4ff4:	vpaddd 0x2a0(%rsp),%ymm1,%ymm1
    4ffd:	vmovups %ymm1,-0x140(%rbp)
    5005:	vpmulld 0x2c0(%rdx,%rax,4),%ymm0,%ymm1
    500f:	vpaddd 0x2c0(%rsp),%ymm1,%ymm1
    5018:	vmovups %ymm1,-0x120(%rbp)
    5020:	vpmulld 0x2e0(%rdx,%rax,4),%ymm0,%ymm1
    502a:	vpaddd 0x2e0(%rsp),%ymm1,%ymm1
    5033:	vmovups %ymm1,-0x100(%rbp)
    503b:	vpmulld 0x300(%rdx,%rax,4),%ymm0,%ymm1
    5045:	vpaddd 0x300(%rsp),%ymm1,%ymm1
    504e:	vmovups %ymm1,-0xe0(%rbp)
    5056:	vpmulld 0x320(%rdx,%rax,4),%ymm0,%ymm1
    5060:	vpaddd 0x320(%rsp),%ymm1,%ymm1
    5069:	vmovups %ymm1,-0xc0(%rbp)
    5071:	vpmulld 0x340(%rdx,%rax,4),%ymm0,%ymm1
    507b:	vpaddd 0x340(%rsp),%ymm1,%ymm1
    5084:	vmovups %ymm1,-0xa0(%rbp)
    508c:	vpmulld 0x360(%rdx,%rax,4),%ymm0,%ymm1
    5096:	vpaddd 0x360(%rsp),%ymm1,%ymm1
    509f:	vmovups %ymm1,-0x80(%rbp)
    50a4:	vpmulld 0x380(%rdx,%rax,4),%ymm0,%ymm1
    50ae:	vpaddd 0x380(%rsp),%ymm1,%ymm1
    50b7:	vmovups %ymm1,-0x60(%rbp)
    50bc:	vpmulld 0x3a0(%rdx,%rax,4),%ymm0,%ymm1
    50c6:	vpaddd 0x3a0(%rsp),%ymm1,%ymm1
    50cf:	vmovups %ymm1,-0x40(%rbp)
    50d4:	vpmulld 0x3c0(%rdx,%rax,4),%ymm0,%ymm1
    50de:	vpaddd 0x3c0(%rsp),%ymm1,%ymm1
    50e7:	vmovups %ymm1,-0x20(%rbp)
    50ec:	vpmulld 0x3e0(%rdx,%rax,4),%ymm0,%ymm0
    50f6:	vpaddd 0x3e0(%rsp),%ymm0,%ymm0
    50ff:	vmovups %ymm0,0x0(%rbp)
    5104:	mov    %r10,%rsi
    5107:	cmp    $0x100,%rsi
    510e:	jb     5176 <matmul::mac::product+0x446>
    5110:	jmp    5330 <matmul::mac::product+0x600>
    5115:	mov    (%rcx,%rax,4),%esi
    5118:	imul   %r9d,%esi
    511c:	add    %esi,(%rsp,%rax,4)
    511f:	mov    0x4(%rcx,%rax,4),%esi
    5123:	imul   %r9d,%esi
    5127:	add    %esi,0x4(%rsp,%rax,4)
    512b:	mov    0x8(%rcx,%rax,4),%esi
    512f:	imul   %r9d,%esi
    5133:	add    %esi,0x8(%rsp,%rax,4)
    5137:	mov    0xc(%rcx,%rax,4),%esi
    513b:	imul   %r9d,%esi
    513f:	add    %esi,0xc(%rsp,%rax,4)
    5143:	add    $0x4,%rax
    5147:	cmp    $0xfc,%rax
    514e:	jb     5115 <matmul::mac::product+0x3e5>
    5150:	mov    (%rcx,%rax,4),%esi
    5153:	imul   %r9d,%esi
    5157:	add    %esi,(%rsp,%rax,4)
    515a:	inc    %rax
    515d:	cmp    $0x100,%rax
    5164:	jb     5150 <matmul::mac::product+0x420>
    5166:	mov    %r10,%rsi
    5169:	cmp    $0x100,%rsi
    5170:	jae    5330 <matmul::mac::product+0x600>
    5176:	lea    0x1(%rsi),%r10
    517a:	mov    %rsi,%rax
    517d:	shl    $0x8,%rax
    5181:	lea    (%rdx,%rax,4),%rcx
    5185:	mov    %rdi,%r9
    5188:	sub    %rcx,%r9
    518b:	dec    %r9
    518e:	cmp    $0xbf,%r9
    5195:	jae    4dc3 <matmul::mac::product+0x93>
    519b:	xor    %eax,%eax
    519d:	mov    (%r11,%rsi,4),%r9d
    51a1:	cmp    $0xfc,%rax
    51a8:	jb     5115 <matmul::mac::product+0x3e5>
    51ae:	jmp    5150 <matmul::mac::product+0x420>
    51b0:	mov    $0x400,%eax
    51b5:	lea    -0x40(%rax),%rsi
    51b9:	vmovups (%rdi),%ymm5
    51bd:	vmovups 0x20(%rdi),%ymm4
    51c2:	vmovups (%rdi,%rsi,1),%ymm3
    51c7:	vmovups 0x20(%rdi,%rsi,1),%ymm2
    51cd:	cmp    $0x80,%rax
    51d4:	jbe    5204 <matmul::mac::product+0x4d4>
    51d6:	mov    %rcx,%r9
    51d9:	and    $0x1f,%r9d
    51dd:	mov    $0x40,%eax
    51e2:	sub    %r9,%rax
    51e5:	vmovups (%rdi,%rax,1),%ymm1
    51ea:	vmovups 0x20(%rdi,%rax,1),%ymm0
    51f0:	vmovups %ymm1,(%rcx,%rax,1)
    51f5:	vmovups %ymm0,0x20(%rcx,%rax,1)
    51fb:	add    $0x40,%rax
    51ff:	cmp    %rsi,%rax
    5202:	jb     51e5 <matmul::mac::product+0x4b5>
    5204:	vmovups %ymm5,(%rcx)
    5208:	vmovups %ymm4,0x20(%rcx)
    520d:	vmovups %ymm3,(%rcx,%rsi,1)
    5212:	vmovups %ymm2,0x20(%rcx,%rsi,1)
    5218:	mov    %rbx,%r8
    521b:	cmp    $0x100,%r8
    5222:	jae    4d9f <matmul::mac::product+0x6f>
    5228:	lea    0x1(%r8),%rbx
    522c:	vxorps %ymm0,%ymm0,%ymm0
    5230:	vmovups %ymm0,(%rsp)
    5235:	vmovups %ymm0,0x20(%rsp)
    523b:	vmovups %ymm0,0x40(%rsp)
    5241:	vmovups %ymm0,0x60(%rsp)
    5247:	vmovups %ymm0,-0x360(%rbp)
    524f:	vmovups %ymm0,-0x340(%rbp)
    5257:	vmovups %ymm0,-0x320(%rbp)
    525f:	vmovups %ymm0,-0x300(%rbp)
    5267:	vmovups %ymm0,-0x2e0(%rbp)
    526f:	vmovups %ymm0,-0x2c0(%rbp)
    5277:	vmovups %ymm0,-0x2a0(%rbp)
    527f:	vmovups %ymm0,-0x280(%rbp)
    5287:	vmovups %ymm0,-0x260(%rbp)
    528f:	vmovups %ymm0,-0x240(%rbp)
    5297:	vmovups %ymm0,-0x220(%rbp)
    529f:	vmovups %ymm0,-0x200(%rbp)
    52a7:	vmovups %ymm0,-0x1e0(%rbp)
    52af:	vmovups %ymm0,-0x1c0(%rbp)
    52b7:	vmovups %ymm0,-0x1a0(%rbp)
    52bf:	vmovups %ymm0,-0x180(%rbp)
    52c7:	vmovups %ymm0,-0x160(%rbp)
    52cf:	vmovups %ymm0,-0x140(%rbp)
    52d7:	vmovups %ymm0,-0x120(%rbp)
    52df:	vmovups %ymm0,-0x100(%rbp)
    52e7:	vmovups %ymm0,-0xe0(%rbp)
    52ef:	vmovups %ymm0,-0xc0(%rbp)
    52f7:	vmovups %ymm0,-0xa0(%rbp)
    52ff:	vmovups %ymm0,-0x80(%rbp)
    5304:	vmovups %ymm0,-0x60(%rbp)
    5309:	vmovups %ymm0,-0x40(%rbp)
    530e:	vmovups %ymm0,-0x20(%rbp)
    5313:	vmovups %ymm0,0x0(%rbp)
    5318:	shl    $0x8,%r8
    531c:	lea    0x0(%r13,%r8,4),%r11
    5321:	xor    %esi,%esi
    5323:	cmp    $0x100,%rsi
    532a:	jb     5176 <matmul::mac::product+0x446>
    5330:	lea    (%r12,%r8,4),%rcx
    5334:	mov    %rcx,%rax
    5337:	sub    %rdi,%rax
    533a:	cmp    $0x400,%rax
    5341:	jae    51b0 <matmul::mac::product+0x480>
    5347:	xor    %eax,%eax
    5349:	mov    (%rsp,%rax,4),%esi
    534c:	mov    %esi,(%rcx,%rax,4)
    534f:	inc    %rax
    5352:	cmp    $0x100,%rax
    5359:	jb     5349 <matmul::mac::product+0x619>
    535b:	mov    %rbx,%r8
    535e:	cmp    $0x100,%r8
    5365:	jb     5228 <matmul::mac::product+0x4f8>
    536b:	jmp    4d9f <matmul::mac::product+0x6f>
