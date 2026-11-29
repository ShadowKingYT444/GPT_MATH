# Erdős 30 and 1191 · Compatible Sidon prefixes

For a strictly increasing set of integers, uniqueness of unordered pair sums (allowing repeated summands) is equivalent to uniqueness of positive pair differences. A collision of positive differences rearranges to a collision of sums, and any nontrivial collision of sums rearranges into equal positive differences. This gives a recursive exact enumeration. When adjoining the new largest element, the new differences are distinct from one another. Reject the extension exactly when a new difference already occurs.

In $[1,N]$ for $N=2,4,8,16,32$, the maximum sizes are respectively $2,3,4,5,7$. A single set attains all five maxima at once, namely $\{1,2,4,8,13,21,31\}$. The script enumerates every increasing Sidon subset through 32, computes each maximum independently, and verifies the witness by its pair sums. [Enumeration](prefixes.py)

Compatibility can fail between other endpoints. Meeting the maxima at 2 and 4 forces the prefix $\{1,2,4\}$, whose differences include 1, 2 and 3. Each possible fourth point 5, 6 or 7 repeats a difference with 4. Yet $\{1,2,5,7\}$ is Sidon and has four points through 7. No fifth point is possible there, since five points would need ten distinct positive differences among six values.

This illustrates the separate obligations in the two prize questions. Finite extremizers can change with the endpoint in #30. In #1191 all prefixes must come from the same infinite set, and a loss at finitely many endpoints alone has no bearing on the liminf. [Finite question](https://www.erdosproblems.com/30) · [Infinite questions](https://www.erdosproblems.com/1191)
