# GPT MATH

Lean proofs and reproducible experiments on open prize problems. Each entry links to its precise claim and evidence. The catalogue currently covers all six Erdős problems listed at $1,000 on November 28, 2026, plus Erdős #142 and #1052 from the Left to Solve event. [Prize catalogue](CONTENTS.md) · [Reproduce the checks](docs/verification.md) · [Live prize board](https://lefttosolve.com/prizes)

| Problem | Result here | Verification |
| --- | --- | --- |
| [20 · Sunflowers](CONTENTS.md#20--sunflowers) | A product construction with six choices per block excludes three-petal sunflowers at every rank $2m$ | Lean |
| [30 and 1191 · Sidon sets](results/sidon/) | One set attains all five dyadic maxima through 32. Three other endpoints are incompatible | Exact enumeration and argument |
| [64 · Power-of-two cycles](results/erdos-64/) | Explicit cycles for generalized Petersen graphs. A 30-vertex example defeats the square-or-octagon test for arbitrary matched rings | Lean for the family, independent cycle search for the example |
| [592 · Ordinal Ramsey theory](CONTENTS.md#592--ordinal-ramsey-theory) | Exact blue-triangle criterion for colorings that are constant between blocks | Lean |
| [687 · Residue coverings](results/erdos-687/) | Maximum covers and witnessing residue classes for every prime cutoff through 19 | Exact period sieve |
| [142 · Arithmetic progressions](results/erdos-142/) | Merged reduction to short- and long-spacing packing estimates, with a family testing the density premise | Upstream Lean checker and local Lean proof |
| [1052 · Unitary perfect numbers](results/event-step/) | Every candidate in reduction R6.H3 must have a 2-adic exponent of at least 244 | Written argument, Lean arithmetic certificate and exact Python check |

All entries are partial results or checks on known constructions. The full prize questions remain open. The layout follows the result catalogue, verification notes and Lean tree of the reference collection. [Reference repository](https://github.com/1337isnot1337/solved-conjectures)
