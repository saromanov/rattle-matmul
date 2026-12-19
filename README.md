# Rattle i32 matrix multiplication

Follow-up to [the discussion](https://github.com/anthropics/rattle/issues/113#issuecomment-7865083397)
and [the reference loop](https://github.com/doxa-labs/rattle-coffee-bench/blob/main/t1/mm.rs).
Fixed 256 x 256 matrices, i-k-j order, i32 storage, entries 0..255, seed 42.
The reference benchmark used runtime N and entries up to 999. Compare within this harness.

## Reproduce

Linux x86-64 AVX2, i7-9750H, unofficial rattleup at upstream 3237c1496, Python 3,
GNU objdump. From this directory:

```sh
export PATH="$HOME/.rattle/bin:$PATH"
python3 build.py
python3 verify_masks.py
python3 bench.py
sh control.sh
```

All five timed executables use Rattle --proved --release and the same crate name.
build.py generates each crate in bin/ and disassembles matmul::product.
The Rust-dialect driver is shared. Only the proved variant uses the plain
Rattle multiply-add in app/src/mac.rt. The name refers to the explicit
arithmetic contract, not the proof mode of the other executables.

bench.py pins one logical CPU and checks every output against independent
Python integer dot products for random and all-255 inputs. Five warmup rounds
precede 31 shuffled rounds. Each sample starts a fresh process. The in-process
timer includes clearing C and computing one product, excluding initialization,
printing and checksum. Every timed checksum is verified. timings.csv is overwritten.
first.csv is an earlier run before adding the two result bounds to exact.

| Implementation | Median ms | Inner loop |
|---|---:|---|
| Rust dialect, checked | 25.693 | scalar imul, jo |
| Rust dialect, wrapping | 1.901 | AVX2 |
| Rust dialect, masked checked | 2.202 | AVX2 |
| Rust dialect, masked wrapping | 2.208 | AVX2 |
| Plain Rattle exact MAC, masked arguments | 2.234 | AVX2 |

See results.txt for quartiles and asm/ for the disassembly. vpmulld and vpaddd
operate on eight i32 lanes per YMM register. Scalar remainder code also exists.
The masked checked control vectorizes even with --unproved (control.sh).
This experiment demonstrates compatibility of proved ordinary arithmetic with
SIMD. It does not show that the optimizer uses proofs to remove checks.

## Scope of verification

AnTT checks totality of exact and bounded, the preconditions of exact at its
call site, and that exact returns the mathematical sum c + a*b in [0,c+65025].
The masks restrict the operands even for arbitrary i32 inputs. Outside this
experiment's domain they can change the answer. They remain in the vector loop.

For valid inputs C starts at zero. After k updates C is at most k*65025,
so all 256 updates fit within 16646400, below the 24-bit mask 16777215.
The input masks preserve 0..255. verify_masks.py checks these finite ranges.
The default tactic did not discharge a stronger mask-identity postcondition.
The induction over the whole matrix, mask identity, and equality to a
mathematical matrix product are not proved in AnTT. See the follow-up below for an unmasked
loop with bounds established by induction.

## Follow-up: unmasked accumulation with loop invariants

Run after the original build.py step, from this directory:

```sh
python3 loops.py
sh negative.sh
python3 compare.py
python3 bench.py --loops
```

The direct/ crate uses ordinary i32 arithmetic in plain Rattle and writes to C
in i,k,j order. Byte stores one i32 and a ghost range invariant. Its constructor
takes a u8 outside the timer. The timed function checks the slice lengths once
and zeros each output row before accumulating it. No bit masks, wrapping
operations, or per-element range tests are needed in the source.

In direct/proofs/Invariants.antt the absolute index n ranges over row i.
At the start of step k every entry is in [0,k*65025]. Inside the j loop
all entries are bounded by (k+1)*65025, and entries at or beyond column j
still satisfy the tighter bound k*65025. The initialization invariant
covers the zeroed prefix. Thus the largest final value is 256*65025 = 16646400.
The compiler verified #[total] and the loop obligations. Replacing 65025
by 65024 fails preservation of the j invariant (negative.sh). This is
a safety and termination proof, not a proof of the complete matrix formula.
The independent Python oracle checks all 65536 outputs on two input pairs.

The direct_* Rust-dialect controls generated in loops.py use the same i32
wrapper layout, row initialization and dimensions. direct_unproved instead
uses the identical plain source without verification. The invariant/ crate
uses a temporary row. Original variants retain their previous initialization
and layout. All timed variants except direct_unproved use --proved.

| Kernel | Median 1, ms | Median 2, ms |
|---|---:|---:|
| direct (plain, proved) | 1.695 | 1.768 |
| direct_unproved | 1.668 | 1.833 |
| direct_checked (Rust dialect) | 22.338 | 24.525 |
| direct_wrapping | 1.913 | 2.005 |
| direct_masked | 2.258 | 2.505 |
| invariant (local row) | 1.707 | 1.821 |
| proved (original masked MAC) | 2.365 | 2.512 |

Each run used 31 timed rounds per variant. See loops-first.csv and loops.csv.
The latter is overwritten on rerun. The direct product symbol contains 32
vpmulld/vpaddd pairs on YMM registers and a scalar fallback for nearby
addresses. Independent, disjoint matrices take the vector path. The matched
checked dialect uses imul and two jo branches. The 1272 bytes of the direct
function match direct_unproved exactly (hashes.txt). Proof checking validates
the bounds; the optimizer emitted SIMD even without running the proof checker.
Timings include initialization of C. They do not measure proof checking time.
