#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p bin/negative/src bin/negative/proofs
cp direct/src/* bin/negative/src/
cp direct/proofs/Lib.antt bin/negative/proofs/
sed 's/65025/65024/g' direct/proofs/Invariants.antt >bin/negative/proofs/Invariants.antt
if rattle-run --proved --release --threads 4 --build-only --name matmul -o bin/negative/mm bin/negative >bin/negative.log 2>&1; then
    echo "Unexpected verdict for the false bound" >&2
    exit 1
fi
grep -m1 'goal loop-j-preserved' bin/negative.log | cut -c1-90
grep -q 'goal loop-j-preserved' bin/negative.log
