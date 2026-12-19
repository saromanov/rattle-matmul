"""Rebuild proved kernels and matched controls, inspect the product symbol."""
import os
import subprocess
from pathlib import Path

os.chdir(Path(__file__).resolve().parent)
cases = ['direct', 'direct_checked', 'direct_wrapping', 'direct_masked', 'invariant', 'direct_unproved']


def build(name):
    out = Path('bin') / name
    out.mkdir(exist_ok=True, parents=True)
    crate = Path('invariant' if name == 'invariant' else 'direct')
    if name in ['direct_checked','direct_wrapping','direct_masked']:
        src = out / 'src'
        src.mkdir(exist_ok=True)
        (src / 'main.rs').write_text((crate/'src/main.rs').read_text())
        s = (crate/'src/mac.rt').read_text()
        s = s.replace('Copy, Clone, Drop','Copy, Clone').replace('#[total]\n','')
        s = '\n'.join(line for line in s.splitlines() if 'ghost fits:' not in line)+'\n'
        original = 'c[i*256+j] += x * b[k*256+j].value;'
        assert s.count(original)==1
        if name == 'direct_wrapping':
            s = s.replace(original, 'c[i*256+j] = c[i*256+j].wrapping_add(x.wrapping_mul(b[k*256+j].value));')
        elif name == 'direct_masked':
            s = s.replace(original, 'c[i*256+j] = (c[i*256+j] & 16777215) + (x & 255) * (b[k*256+j].value & 255);')
        (src / 'mac.rs').write_text(s)
        crate = out
    mode = '--unproved' if name == 'direct_unproved' else '--proved'
    exe = out/'mm'
    subprocess.run(['rattle-run',mode,'--release','--threads','4','--build-only',
                    '--name','matmul','-o',exe,crate],check=True)
    asm = subprocess.check_output(['objdump','-d','--no-show-raw-insn',
                                   '--disassemble=matmul::mac::product',exe],text=True)
    assert '<matmul::mac::product>:' in asm
    Path('asm').mkdir(exist_ok=True)
    Path('asm',name+'.asm').write_text(asm)
    print(name,{op:asm.count('\t'+op+' ') for op in ('vpmulld','vpaddd','vandps','imul','jo')},flush=True)


if __name__ == '__main__':
    import sys
    for case in sys.argv[1:] or cases:
        build(case)
