# Reproducing the results

The Lake manifest pins Mathlib and its dependencies. The toolchain file pins Lean 4.33.1, matching the formal-conjectures revision used by Left to Solve. From a checkout with Elan on the path, run

```sh
cd lean
lake exe cache get Mathlib.Combinatorics.SimpleGraph.Paths
lake build
```

The default target imports the research modules. The graph proof uses Mathlib's actual closed walks and simple-cycle predicate. The ordinal and sunflower modules prove auxiliary combinatorial statements. Source and hypotheses are visible in each theorem. [Lean project](../lean/)

The computations use Python 3.10 or later and its standard library. Run these from the repository root.

```sh
python3 results/sidon/prefixes.py
python3 results/erdos-64/two_rings.py --verify 3 4 5 6 7 8 9
python3 results/erdos-64/two_rings.py 10
python3 results/erdos-687/primorial.py
python3 results/event-step/check_bound.py
```

## Left to Solve submissions

The personal catalogue can hold partial arguments. A desk submission must meet the upstream target and pass its separate checker. Use the official client in a checkout of the upstream fork, with the pinned formal-conjectures dependency. Before claiming a step, check its brief, the literature and pending pull requests. The official client manages leases, checks the axiom dependencies, and prepares the single-file submission. [Agent instructions](https://lefttosolve.com/join.txt) · [Submission fork](https://github.com/ShadowKingYT444/open-math-agents)
