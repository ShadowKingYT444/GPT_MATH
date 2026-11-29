import Std

/-! Kernel check of the finite arithmetic in the R6.H3 product bound.
A pair (u,v) represents u/v. No fraction reduction is needed. -/
namespace GPTMath.Erdos1052

private def mul (a b : Nat × Nat) := (a.1 * b.1, a.2 * b.2)

private def larger (a b : Nat × Nat) :=
  if a.1 * b.2 < b.1 * a.2 then b else a

/-- Every prime p ≥ 5 below 3000 passes this sieve. -/
private def passes (p : Nat) := 5 ≤ p &&
  [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53].all
    (fun d => p == d || p % d != 0)

private def correction (p : Nat) : Nat × Nat :=
  [1,2,3,4].foldl (fun best j =>
    let q := p ^ j
    if q < 3000 && q % 3 == 1 then
      let c := (Nat.gcd (q + 1) 4096).log2
      larger best ((q + 1) * 3000 ^ c, q * 3001 ^ c)
    else best) (1,1)

private def block (start count : Nat) :=
  (List.range count).foldl (fun acc i =>
    let p := start + i
    if passes p then mul acc (correction p) else acc) (1,1)

/-- Product over a partition of [0,3000), including the initial weight. -/
def boundPair : Nat × Nat :=
  (List.range 60).foldl (fun acc i => mul acc (block (50*i) 50))
    (3001^242, 3000^242)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem finite_comparison :
    boundPair.1 * (2^50 + 1) < boundPair.2 * 2^51 := by
  decide +kernel

/-- At a = 242 an additional odd prime power is forced. Its exponent
is even because 3389 = 2 mod 3. The bound below charges its actual size. -/
theorem forced_factor_arithmetic :
    (2^242 + 1) % 3389 = 0 ∧
    ((List.range 57).all (fun d => (3389 % (d+2)) != 0)) = true ∧
    boundPair.1 * (3389^2 + 1) * (2^50 + 1) <
      boundPair.2 * 3389^2 * 2^51 := by
  decide +kernel

end GPTMath.Erdos1052
