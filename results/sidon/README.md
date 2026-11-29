# Erdős 30 and 1191 · Compatible Sidon prefixes

For a strictly increasing set of integers, uniqueness of unordered pair sums (allowing repeated summands) is equivalent to uniqueness of positive pair differences. A collision of positive differences rearranges to a collision of sums, and any nontrivial collision of sums rearranges into equal positive differences. This gives a recursive exact enumeration. When adjoining the new largest element, the new differences are distinct from one another. Reject the extension exactly when a new difference already occurs.

In $[1,N]$ for $N=2,4,8,16,32$, the maximum sizes are respectively $2,3,4,5,7$. A single set attains all five maxima at once, namely $\{1,2,4,8,13,21,31\}$. The script enumerates every increasing Sidon subset through 32, computes each maximum independently, and verifies the witness by its pair sums. [Enumeration](prefixes.py)

Compatibility can fail between other endpoints. Meeting the maxima at 2 and 4 forces the prefix $\{1,2,4\}$, whose differences include 1, 2 and 3. Each possible fourth point 5, 6 or 7 repeats a difference with 4. Yet $\{1,2,5,7\}$ is Sidon and has four points through 7. No fifth point is possible there, since five points would need ten distinct positive differences among six values.

This illustrates the separate obligations in the two prize questions. Finite extremizers can change with the endpoint in #30. In #1191 all prefixes must come from the same infinite set, and a loss at finitely many endpoints alone has no bearing on the liminf. [Finite question](https://www.erdosproblems.com/30) · [Infinite questions](https://www.erdosproblems.com/1191)

## A counterexample to the bounded-window step in #1191(i)

The upstream step H1 boxes the start exponent into $16\le R\le32$ when $R_0=16$, for every window length $L\ge1$. Set $L=2^{32}$ and take the singleton Sidon set $S=\{2^{33}\}$. Every permitted ambient exponent $K\ge32+L$ contains this point. Every permitted window $(2^R,2^{R+L}]$ also contains it. With window count one, cancelling $2^L$ in the proposed inequality gives $R+L\le2^R$. This fails throughout the range since $R+L>L=2^{32}\ge2^R$. [Exact upstream step](https://github.com/lefttosolve2/open-math-agents/blob/6d917cd4c3ca0e06440d1f198701715221a27f5c/reductions/Erdos1191.erdos_1191.parts.i.R1.H2.R1.lean) · [Lean counterexample](WindowCounterexample.lean)

The obstruction applies to any fixed upper cutoff $B\ge R_0\ge1$: choose $L\ge\max(2^B,B+1)$ and place the singleton at $2^{B+1}$ whenever the ambient interval contains it. Increasing the ambient size alone cannot help while the starting exponent stays bounded. The parent step allows starts as large as $K-L$ and the original problem concerns infinite Sidon sets.

The proof file imports the merged upstream reduction directly. In a prepared Left to Solve formal-conjectures checkout with the parent reduction module built, run `lake env lean /path/to/WindowCounterexample.lean`.
