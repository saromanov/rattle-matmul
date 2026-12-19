#!/bin/sh
set -eu
cd "$(dirname "$0")"
for mode in checked masked_checked proved; do
    d=bin/$mode
    rattle-run --unproved --release --build-only --name matmul -o "$d/without-proofs" "$d"
    objdump -d --no-show-raw-insn --disassemble=matmul::product "$d/without-proofs" > "$d/without-proofs.asm"
    printf "%s AVX2 multiplies: " "$mode"
    grep -c 'vpmulld' "$d/without-proofs.asm" || true
done
