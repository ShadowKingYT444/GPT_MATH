# Erdős 687 · Exact residue-covering witnesses

For the primes up to $x$ let $P$ be their product. Given chosen residue classes $r_p$, the Chinese remainder theorem gives a shift $s$ with $s=-r_p\pmod p$ for each prime. An index $i$ is covered precisely when $s+i$ shares a factor with $P$. Conversely every shift supplies a covering. Thus $Y(x)$ equals one less than the largest cyclic gap between residues coprime to $P$.

The script sieves a full period, includes the gap across the boundary, and checks the witness against the original covering definition. At $x=2,3,5,7,11,13,17,19$ it gives $Y(x)=1,3,5,9,13,21,25,33$. For the last case the residue choices in increasing prime order are $(1,2,2,3,6,4,16,18)$. They cover every integer from 1 through 33. Exhausting the period of 9,699,690 proves maximality for this value of $x$.

These finite values calibrate the definition and the gap convention. The open estimates require a bound uniform in $x$, and scanning a full primorial period has increasing cost. [Reproduce](primorial.py) · [Original problem](https://www.erdosproblems.com/687)
