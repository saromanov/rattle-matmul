"""Compare the product symbol, excluding ELF metadata and other functions."""
from pathlib import Path
import hashlib
import re
import subprocess
from loops import cases

for name in cases:
    path = Path('bin')/name/'mm'
    symbol = 'matmul::mac::product'
    symbols = subprocess.check_output(['nm', '-S',path],text=True)
    addr, size, *_ = next(line.split() for line in symbols.splitlines()
                          if line.endswith(' '+symbol))
    dump = subprocess.check_output(['objdump','-d','-z','--insn-width=16',
                                    '--disassemble='+symbol,path],text=True)
    code = bytes.fromhex(''.join(re.findall(r'^\s*[0-9a-f]+:\s*((?:[0-9a-f]{2} )+)',dump,re.M)))
    assert len(code)==int(size,16), (name,len(code),size)
    print(name,len(code),hashlib.sha256(code).hexdigest())
