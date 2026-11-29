import Std

namespace GPTMath.Erdos142

/-- At most j octal digits, each drawn from {0,1,2}. -/
def digitBox : Nat → Nat → Prop
  | 0, x => x = 0
  | j+1, x => x % 8 < 3 ∧ digitBox j (x / 8)

private theorem digit_step (a d : Nat)
    (h : ∀ i < 4, (a + i*d) % 8 < 3) : d % 8 = 0 := by
  have table : ∀ x y : Fin 8,
      (∀ i : Fin 4, (x.val + i.val*y.val) % 8 < 3) → y.val = 0 := by decide
  apply table ⟨a%8, Nat.mod_lt _ (by decide)⟩ ⟨d%8, Nat.mod_lt _ (by decide)⟩
  intro i
  change (a % 8 + i.val * (d % 8)) % 8 < 3
  simpa [Nat.add_mod, Nat.mul_mod] using h i.val i.isLt

/-- Four terms force a constant lowest digit. Division by eight then
gives another four-term progression one digit shorter. -/
theorem four_terms_constant (j a d : Nat)
    (h : ∀ i < 4, digitBox j (a + i*d)) : d = 0 := by
  induction j generalizing a d with
  | zero =>
    have h1 := h 1 (by decide)
    change a + 1*d = 0 at h1
    omega
  | succ j ih =>
    have hd := digit_step a d (fun i hi => (h i hi).1)
    have shift : d = (d/8)*8 := by omega
    have hh : ∀ i < 4, digitBox j (a/8 + i*(d/8)) := by
      intro i hi
      have hx := (h i hi).2
      have he : (a + i*d)/8 = a/8 + i*(d/8) := by
        conv => lhs; rw [shift, ← Nat.mul_assoc, Nat.add_mul_div_right _ _ (by decide)]
      exact he ▸ hx
    have := ih (a/8) (d/8) hh
    omega

/-- The spacing or its double is an odd multiple of the stride. -/
def Hits (s d : Nat) : Prop :=
  ∃ t, d = (2*t+1)*s ∨ 2*d = (2*t+1)*s

private theorem even_multiple_missed (s n : Nat) (hs : 0 < s) :
    ¬ Hits s ((2*n)*s) := by
  rintro ⟨t, h | h⟩
  · have := Nat.eq_of_mul_eq_mul_right hs h
    omega
  · rw [← Nat.mul_assoc] at h
    have := Nat.eq_of_mul_eq_mul_right hs h
    omega

/-- A single stride cannot hit two different coordinate directions. -/
theorem distinct_coordinates (i k s : Nat) (hs : 0 < s) (hik : i < k)
    (hi : Hits s (8^i)) : ¬ Hits s (8^k) := by
  obtain ⟨t, ht⟩ := hi
  have hd : s ∣ 2*8^i := by
    rcases ht with ht | ht
    · rw [ht, ← Nat.mul_assoc]
      exact Nat.dvd_mul_left _ _
    · rw [ht]
      exact Nat.dvd_mul_left _ _
  obtain ⟨u, hu⟩ := hd
  have hpow : 8^k = (2*(2*u*8^(k-(i+1))))*s := by
    calc
      8^k = 8^(i+1) * 8^(k-(i+1)) := by rw [← Nat.pow_add]; congr 1; omega
      _ = 4*(2*8^i)*8^(k-(i+1)) := by rw [Nat.pow_succ, show (8 : Nat) = 4*2 from rfl]; ac_rfl
      _ = _ := by rw [hu, show (4 : Nat) = 2*2 from rfl]; ac_rfl
  rw [hpow]
  exact even_multiple_missed _ _ hs

end GPTMath.Erdos142
