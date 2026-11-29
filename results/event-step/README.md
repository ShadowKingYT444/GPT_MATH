# An exponent bound for the 3-free branch of Erdős 1052

**Partial result.** Every number in the set of step `Erdos1052.erdos_1052.R6.H3` has $v_2(n)\ge244$. The step asks for finiteness of that entire set. The calculation below leaves every even exponent from 244 onward to investigate. [Exact reduction, by Hankyone](https://github.com/lefttosolve2/open-math-agents/blob/04021994e69bb1a79cb7c9f55d332e3d19aa806d/reductions/Erdos1052.erdos_1052.R6.lean)

The target set consists of unitary perfect numbers $n$ for which $a=v_2(n)$ is even, $a\ge50$, and every odd prime power $q=p^{v_p(n)}$ for $p\mid n$ satisfies $q\equiv1\pmod3$. Each prime contributes just its highest power dividing $n$. The target set excludes multiples of 3. The original problem asks whether there are only finitely many unitary perfect numbers across all branches. [Original problem](https://www.erdosproblems.com/1052)

## Charging each factor for its power of two

A unitary divisor takes each full prime power or omits it. Summing over those choices shows that the sum of all unitary divisors is $(2^a+1)\prod_q(q+1)$. Unitary perfection sets this equal to $2n$. Dividing by $n$ and, separately, comparing the powers of two on both sides gives

$$
\prod_q (1+1/q)=\frac{2^{a+1}}{2^a+1},\qquad
\sum_q c(q)=a+1,\qquad c(q)=v_2(q+1).
$$

Thus an odd prime power with $8\mid q+1$, for example, uses at least three units of the available $a+1$. Treating every factor as costing just one discards that constraint. The product identity is classical. [Subbarao and Warren, *Unitary perfect numbers*](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/741FD190AF22FFAC67645BCB29324531/S000843950005267Xa.pdf/div-class-title-unitary-perfect-numbers-div.pdf)

Set $D=3000$ and $w=1+1/D$. For each odd prime $p\ge5$ below $D$, let $B_p$ be the maximum of 1 and the numbers

$$
(1+p^{-j})/w^{c(p^j)}
$$

over integers $j\ge1$ with $p^j<D$ and $p^j\equiv1\pmod3$. For $q\ge D$, the same ratio is at most 1 because $1+1/q\le w$ and $c(q)\ge1$. For $q<D$ its ratio is at most the corresponding $B_p$. Each prime appears at most once, and unused primes have $B_p\ge1$. Multiplication gives

$$
\prod_q(1+1/q)\le w^{a+1}\prod_{5\le p<D,\ p\ \mathrm{prime}} B_p.
$$

For $50\le a\le241$, use $w^{242}$ on the right. Exact rational multiplication bounds the result by $199996360/100000000$. The required product is increasing in $a$ and is at least $2^{51}/(2^{50}+1)$, strictly larger than that upper bound. This contradiction excludes the interval.

## Excluding exponent 242

The prime 3389 divides $2^{242}+1$, so the product identity forces $3389\mid n$. Since $3389\equiv2\pmod3$, its full power $q$ in $n$ has even exponent and $q\ge3389^2$. Remove that factor before applying the product bound. The remaining factors have total cost at most 242, and the removed factor contributes at most $1+1/3389^2$. Multiplying our previous upper bound by this factor still leaves it below $2^{51}/(2^{50}+1)$. Thus $a=242$ is impossible. Evenness now gives $a\ge244$.

## Reproduce the comparison

Run `python3 results/event-step/check_bound.py` from the repository root. The script uses trial division for primality, enumerates all admissible powers below 3000, and compares rational numbers by integer arithmetic. Only the displayed upper bound is rounded, upward. Lean independently checks both final integer inequalities and the divisor calculation. Its sieve tests prime divisors through 53, sufficient below 3000, and every candidate prime power below 3000 has exponent at most four because $5^5>3000$. For primality of 3389 it tests divisors through 58. The passage from unitary perfection to those finite comparisons is the written proof above. Novelty relative to the literature remains unestablished. [Python certificate](check_bound.py) · [Lean arithmetic certificate](../../lean/GPTMath/Erdos1052.lean)
