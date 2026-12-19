"""Generate controlled variants. All executables go through the Rattle verdict."""
from pathlib import Path
import subprocess
import sys

variants = {
    'checked': 'c[t] + x * b[k*N+j]',
    'wrapping': 'c[t].wrapping_add(x.wrapping_mul(b[k*N+j]))',
    'masked_checked': '(c[t] & 16777215) + (x & 255) * (b[k*N+j] & 255)',
    'masked_wrapping': '(c[t] & 16777215).wrapping_add((x & 255).wrapping_mul(b[k*N+j] & 255))',
    'proved': 'mac::bounded(c[t], x, b[k*N+j])',
}

if __name__ == '__main__':
    root = Path(__file__).resolve().parent
    template = (root/'app/src/main.rs').read_text()
    for name in sys.argv[1:] or variants:
        directory = root/'bin'/name
        (directory/'src').mkdir(exist_ok=True, parents=True)
        s = template.replace(variants['proved'], variants[name])
        if name != 'proved':
            s = s.replace('mod mac;\n', '')
        else:
            (directory/'proofs').mkdir(exist_ok=True)
            for path in ['proofs/Lib.antt','src/mac.rt']:
                (directory/path).write_text((root/'app'/path).read_text())
        (directory/'src/main.rs').write_text(s)
        exe = directory/'mm'
        subprocess.run(['rattle-run','--proved','--release','--build-only','--name','matmul','-o',exe,directory],check=True)
        asm = subprocess.check_output(['objdump','-d','--no-show-raw-insn','--disassemble=matmul::product',exe],text=True)
        (directory/'product.asm').write_text(asm)
        print(name, {op:asm.count('\t'+op+' ') for op in ('vpmulld','vpaddd','imul','jo')},flush=True)
