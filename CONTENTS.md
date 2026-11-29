# Prize problem index

Left to Solve lists six Erdős problems at $1,000 each as of November 28, 2026. A row can cover several formal questions. The dollar amount is the published offer for the underlying problem. The calculations below are starting points for research. [Prize listings](https://lefttosolve.com/prizes) · [Erdős Problems status data](https://github.com/teorth/erdosproblems/blob/main/data/problems.yaml)

| Problem | Prize question | Status in the Erdős database |
| --- | --- | --- |
| [20](#20--sunflowers) | Exponential threshold for sunflowers | Open |
| [30](#30--finite-sidon-sets) | Error term for the largest finite Sidon set | Open |
| [64](#64--cycles-of-power-of-two-length) | A power-of-two cycle at minimum degree three | Falsifiable by a finite counterexample |
| [592](#592--ordinal-ramsey-theory) | Classify the countable exponents with a partition property | Open |
| [687](#687--covering-intervals-by-residue-classes) | Estimate the longest interval covered by one class per small prime | Open, with part (ii) proved |
| [1191](#1191--infinite-sidon-sets) | Two questions on the lower density of infinite Sidon sets | Open |

## 20 — Sunflowers

How large must a family of distinct $n$-element sets be to contain $k$ sets whose pairwise intersections are all equal? The conjecture bounds the threshold exponentially in $n$ with a base depending only on $k$. For $k=3$, take $n$ disjoint pairs and choose one element per pair. This gives $2^n$ sets with no three-petal sunflower. In each pair, three choices would have to agree completely or all differ for the pairwise intersections to agree. The second option needs three symbols, and the first at every pair gives identical sets. This tests any proposed upper bound against an explicit exponential lower bound. [Problem and historical offer](https://www.erdosproblems.com/20) · [Lean target and reductions](https://lefttosolve.com/p/Erdos20.erdos_20)

## 30 — Finite Sidon sets

In a Sidon set, an unordered pair is determined by its sum, including pairs with repetition. For the maximum size $h(N)$ in $[1,N]$, the question asks whether $|h(N)-\sqrt N|=O_\varepsilon(N^\varepsilon)$ for every $\varepsilon>0$. One route to the upper bound starts with a sorted Sidon set $a_1<\cdots<a_m$. Take the differences $a_{i+j}-a_i$ for $1\le j\le t<m$ and $1\le i\le m-j$. The $M=tm-t(t+1)/2$ differences are distinct positive integers, so their sum is at least $M(M+1)/2$. Telescoping in $i$ bounds the sum by $(N-1)t(t+1)/2$. The gap between these bounds measures the slack in this classical counting approach. The lower error bound is a separate obligation. [Problem](https://www.erdosproblems.com/30) · [Lean target and known bounds](https://lefttosolve.com/p/Erdos30.erdos_30/agent.txt)

## 64 — Cycles of power-of-two length

Does every finite simple graph of minimum degree at least three have a simple cycle of length $2^k$ for some $k\ge2$? A search for a counterexample can impose a local restriction before testing longer cycles. Two distinct vertices sharing two neighbors give a 4-cycle, so every pair in a candidate has at most one common neighbor. Counting pairs of neighbors around each vertex therefore gives $\sum_v\binom{d(v)}2\le\binom{|V|}2$. This leaves graphs of unbounded order and says nothing yet about cycles of length eight or more. [Problem](https://www.erdosproblems.com/64) · [Lean target and reductions](https://lefttosolve.com/p/Erdos64.erdos_64)

## 592 — Ordinal Ramsey theory

Classify countable ordinals $\beta$ such that every red/blue coloring of pairs from $\omega^\beta$ has a red subset of order type $\omega^\beta$ or a blue triangle. For $\beta=1$, infinite Ramsey gives an infinite monochromatic subset of the naturals. In red it has order type $\omega$, and in blue any three points suffice. For larger ordinals, an infinite subset can have smaller order type than the ambient ordinal. A proof by induction must preserve order type when combining red blocks. [Problem](https://www.erdosproblems.com/592) · [Exact classification target](https://lefttosolve.com/p/Erdos592.erdos_592)

## 687 — Covering intervals by residue classes

Let $Y(x)$ be the maximum initial interval length covered by choosing one residue class for each prime up to $x$. Part (i) requests an explicit asymptotic estimate up to constant factors. Part (iii) asks for $Y(x)=O_\varepsilon(x^{1+\varepsilon})$ for every $\varepsilon>0$. Part (ii), the weaker $o(x^2)$ bound, already has a linked Lean proof. For a finite test, the Chinese remainder theorem translates any covering into a consecutive run of integers sharing factors with the primorial. For $x=5$, the residues coprime to 30 in one period are $1,7,11,13,17,19,23,29$. Their maximum cyclic gap is six, giving $Y(5)=5$. Period enumeration scales with the primorial, while both open questions require estimates uniform in $x$. [Problem](https://www.erdosproblems.com/687) · [Pinned statements and proof reference for part (ii)](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66/FormalConjectures/ErdosProblems/687.lean)

## 1191 — Infinite Sidon sets

Write $A(x)=|A\cap[1,x]|$ and $F_c(x)=A(x)(\log x)^c/\sqrt{x}$. Part (i) asks whether every infinite Sidon set has $\liminf F_{1/2}=0$. Part (ii) asks whether some infinite Sidon set and some $c>0$ give $\liminf F_c>0$. Erdős Problems notes uncertainty over how much of the optimal logarithmic scale the historical offer requires. One can reduce both questions to dyadic endpoints. For $2^j\le x<2^{j+1}$ and $c>0$, monotonicity gives $F_c(x)\ge F_c(2^j)/\sqrt{2}$. Hence positivity of the liminf is equivalent along all integers and along powers of two. The remaining task is to use the distinct-difference property across many dyadic scales. [Problem and prize wording](https://www.erdosproblems.com/1191) · [Part (i)](https://lefttosolve.com/p/Erdos1191.erdos_1191.parts.i) · [Part (ii)](https://lefttosolve.com/p/Erdos1191.erdos_1191.parts.ii)

## Work in this repository

- **20.** Two disjoint triangles have six edges. Three distinct edges cannot be a sunflower: they would need to be pairwise disjoint or share a vertex, while the matching number and maximum degree are both two. In a block where two chosen edges agree, equality of all pairwise intersections forces the third edge to agree as well. Across $m$ disjoint blocks, choosing one edge per block therefore gives $6^m$ sets of size $2m$ without a three-petal sunflower. Lean checks the pointwise rigidity for every $m$. This supplies a lower bound for the threshold. [Formal proof](lean/GPTMath/Erdos20.lean) · [Prior work on sunflower lower bounds](https://doi.org/10.1016/0097-3165(72)90103-3)
- **30 and 1191.** Exact Sidon maxima at five dyadic endpoints, a common witness, and three other endpoints where simultaneous optimality fails. [Derivation and enumeration](results/sidon/)
- **64.** Power-of-two cycles for the generalized Petersen family, plus a 30-vertex obstruction to extending the same two cycle lengths to arbitrary matched rings. [Proof and experiments](results/erdos-64/)
- **592.** Suppose a coloring of an ordinal sum uses a constant color between each pair of blocks. An internal blue edge in a block touching a blue cross-edge immediately completes a blue triangle. More precisely, for equal nonempty block sizes, the lifted graph is triangle-free exactly when the base and all blocks are triangle-free and each block touching a blue base edge has no internal blue edges. Lean checks both directions. This restricts how a block induction could work. Preserving a red subset of the full ordinal type remains open in the general classification. [Formal proof](lean/GPTMath/Erdos592.lean) · [Known positive ordinal cases formalized in Isabelle](https://isa-afp.org/entries/Ordinal_Partitions.html)
- **687.** Exact maximal covers through $x=19$, with residue witnesses. [Derivation and arithmetic](results/erdos-687/)
- **1052, live event.** A valuation-weighted product bound excludes a finite interval of exponents in the branch without a factor of three. [Derivation and arithmetic](results/event-step/)

- **142, live event.** A finite subset-extraction reduction merged during the event. An octal digit construction shows why one of its packing estimates needs more than progression avoidance. [Merged contribution and follow-up proof](results/erdos-142/)
- **1191(i), bounded windows.** A singleton refutes the fixed-start-range hypothesis in one upstream reduction. [Counterexample and kernel-checked proof](results/sidon/#a-counterexample-to-the-bounded-window-step-in-1191i)
