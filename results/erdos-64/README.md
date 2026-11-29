# Erdős 64 · Two cycles joined by a matching

Erdős and Gyárfás asked whether every finite simple graph of minimum degree three contains a simple cycle of length 4, 8, 16, or a higher power of two. The cubic case alone is an open branch of the project. [Prize problem](https://www.erdosproblems.com/64) · [Cubic reduction H1](https://github.com/lefttosolve2/open-math-agents/blob/dca1875b9fcb9286845e73d3f2fb0ae66ca9c4b0/reductions/Erdos64.erdos_64.R1.lean)

## An infinite family with explicit witnesses

In a generalized Petersen graph $G(n,k)$ with $1\le k<n/2$, write $O_i$ and $I_i$ for the outer and inner vertices. Outer edges advance one index, inner edges advance $k$, and a spoke joins vertices of equal index. For $k=1$, the two spokes at indices 0 and 1 form a square with the two corresponding ring edges. For $k>1$, follow

$$
O_0, O_1, I_1, I_{k+1}, O_{k+1}, O_k, I_k, I_0, O_0.
$$

The four indices are distinct, so the walk is a simple octagon. The Lean theorem uses Mathlib's graph, walk, cycle, and length definitions. It also applies when extra edges are present, or when the wraparound edges are absent. These cycles are known in the generalized Petersen literature. The contribution here is an explicit formal proof for this family. [Lean source](../../lean/GPTMath/Erdos64.lean) · [Prior classification of eight-cycles](https://doi.org/10.1016/j.dam.2020.03.007)

## How far the construction extends

Replace the inner ring by an arbitrary cyclic ordering of the same labels. A cycle changes layers every time it crosses a spoke, so the spoke count is even. Each pair of consecutive spokes along a simple cycle is separated by at least one ring edge. This gives a short complete test for lengths 4 and 8.

- **Zero spokes.** A whole ring gives the target when its size is 4 or 8.
- **Two spokes.** For each pair of labels, pick one of the two connecting arcs in each ring. A square requires total arc length 2 and an octagon requires total arc length 6.
- **Four spokes.** An octagon has exactly four remaining edges, alternating between outer and inner edges on four distinct labels. It suffices to find an alternating square after contracting the spokes.

The script enumerates undirected inner orders fixing 0 at the start and identifying reversal, giving $(n-1)!/2$ orders for each fixed labeled outer ring. Every order at $3\le n\le10$ contains a square or an octagon. At $n=10$, 166,477 orders have a square and the other 14,963 have a two-spoke octagon. The independent depth-first traversal checks all orders through $n=9$ and two targeted cases at larger orders. [Enumerator and independent cycle test](two_rings.py)

**A limit of the approach.** For two rings of size 15, use the following inner order with the outer order $0,1,\ldots,14$.

```text
0 4 13 2 5 3 7 1 10 14 8 11 9 6 12
```

This 30-vertex cubic graph has neither a square nor an octagon. A cycle of length 16 goes from $O_0$ along the outer ring to $O_{11}$, then through $I_{11},I_8,I_{14},O_{14}$ and back to $O_0$. This example rules out extending the square-or-octagon argument to all matched pairs of rings. The full conjecture allows the 16-cycle. Prior work treats much larger classes of small graphs. [Computational results for the full problem](https://arxiv.org/abs/2609.28594)

```sh
python3 results/erdos-64/two_rings.py --verify 3 4 5 6 7 8 9
python3 results/erdos-64/two_rings.py 10
```
