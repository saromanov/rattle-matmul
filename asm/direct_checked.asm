
bin/direct_checked/mm:     file format elf64-x86-64


Disassembly of section .text:

0000000000004d30 <matmul::mac::product>:
    4d30:	mov    %rdi,%rax
    4d33:	mov    %rdx,%rdi
    4d36:	cmp    $0x10000,%rsi
    4d3d:	jne    4d66 <matmul::mac::product+0x36>
    4d3f:	cmp    $0x10000,%rcx
    4d46:	jne    4d66 <matmul::mac::product+0x36>
    4d48:	cmp    $0x10000,%r9
    4d4f:	jne    4d66 <matmul::mac::product+0x36>
    4d51:	xor    %ecx,%ecx
    4d53:	mov    %rax,-0x18(%rsp)
    4d58:	mov    %r8,-0x10(%rsp)
    4d5d:	cmp    $0x100,%rcx
    4d64:	jb     4dc9 <matmul::mac::product+0x99>
    4d66:	vzeroupper
    4d69:	ret
    4d6a:	mov    %r11,%rax
    4d6d:	cmp    $0x100,%rax
    4d74:	jae    4dbd <matmul::mac::product+0x8d>
    4d76:	lea    0x1(%rax),%r11
    4d7a:	mov    %rax,%rcx
    4d7d:	shl    $0x8,%rcx
    4d81:	lea    (%rdi,%rcx,4),%r9
    4d85:	xor    %ecx,%ecx
    4d87:	mov    (%rdx,%rax,4),%r10d
    4d8b:	mov    (%r9,%rcx,4),%eax
    4d8f:	imul   %r10d,%eax
    4d93:	jo     4e55 <matmul::mac::product+0x125>
    4d99:	add    (%rsi,%rcx,4),%eax
    4d9c:	jo     4e83 <matmul::mac::product+0x153>
    4da2:	mov    %eax,(%rsi,%rcx,4)
    4da5:	inc    %rcx
    4da8:	cmp    $0x100,%rcx
    4daf:	jb     4d8b <matmul::mac::product+0x5b>
    4db1:	mov    %r11,%rax
    4db4:	cmp    $0x100,%rax
    4dbb:	jb     4d76 <matmul::mac::product+0x46>
    4dbd:	mov    %r8,%rcx
    4dc0:	cmp    $0x100,%rcx
    4dc7:	jae    4d66 <matmul::mac::product+0x36>
    4dc9:	lea    0x1(%rcx),%r8
    4dcd:	xor    %eax,%eax
    4dcf:	shl    $0x8,%rcx
    4dd3:	mov    -0x10(%rsp),%rdx
    4dd8:	lea    (%rdx,%rcx,4),%rsi
    4ddc:	cmp    $0xe0,%rax
    4de3:	jae    4e19 <matmul::mac::product+0xe9>
    4de5:	vxorps %ymm0,%ymm0,%ymm0
    4de9:	vmovups %ymm0,(%rsi,%rax,4)
    4dee:	vxorps %ymm0,%ymm0,%ymm0
    4df2:	vmovups %ymm0,0x20(%rsi,%rax,4)
    4df8:	vxorps %ymm0,%ymm0,%ymm0
    4dfc:	vmovups %ymm0,0x40(%rsi,%rax,4)
    4e02:	vxorps %ymm0,%ymm0,%ymm0
    4e06:	vmovups %ymm0,0x60(%rsi,%rax,4)
    4e0c:	add    $0x20,%rax
    4e10:	cmp    $0xe0,%rax
    4e17:	jb     4de5 <matmul::mac::product+0xb5>
    4e19:	vxorps %xmm0,%xmm0,%xmm0
    4e1d:	vmovups %xmm0,(%rsi,%rax,4)
    4e22:	vmovups %xmm0,0x10(%rsi,%rax,4)
    4e28:	add    $0x8,%rax
    4e2c:	cmp    $0x100,%rax
    4e33:	jne    4e19 <matmul::mac::product+0xe9>
    4e35:	mov    -0x18(%rsp),%rax
    4e3a:	lea    (%rax,%rcx,4),%rdx
    4e3e:	xor    %eax,%eax
    4e40:	cmp    $0x100,%rax
    4e47:	jb     4d76 <matmul::mac::product+0x46>
    4e4d:	mov    %r8,%rcx
    4e50:	jmp    4dc0 <matmul::mac::product+0x90>
    4e55:	mov    $0x2,%edi
    4e5a:	movabs $0x110000001e,%rdx
    4e64:	lea    -0x18(%rsp),%rsp
    4e69:	lea    -0x2e40(%rip),%rsi        # 2030 <_table_built_in-0xfc0>
    4e70:	vzeroupper
    4e73:	cmp    %r15,%rsp
    4e76:	jl     15ae0 <_overflow>
    4e7c:	call   12f60 <core::panicking::failed_operator_at>
    4e81:	ud2
    4e83:	xor    %edi,%edi
    4e85:	movabs $0x1100000010,%rdx
    4e8f:	jmp    4e64 <matmul::mac::product+0x134>
