import OMAReductions.R_Erdos1191_erdos_1191_parts_i_R1_H2_R1

/-! A singleton obstructs a uniformly bounded range of dyadic window starts. -/

namespace GPTMath.Erdos1191

/-- A fixed singleton lies in every eligible window. Cancellation makes
the requested upper bound smaller than one point for this choice of L. -/
theorem small_base_window_false :
    ¬ OMA.R_Erdos1191_erdos_1191_parts_i_R1_H2_R1.H1 := by
  intro h
  let L : ℕ := 2^32
  obtain ⟨K, hK, claim⟩ := h L 16 (by decide) (by decide) (by decide)
  let x : ℕ := 2^33
  let S : Finset ℕ := {x}
  have hL : 33 ≤ L := by decide
  have sub : (S : Set ℕ) ⊆ Set.Icc 1 (2^K) := by
    intro a ha
    have eq : a = x := by simpa [S] using ha
    subst a
    exact ⟨by decide, Nat.pow_le_pow_right (by decide) (by omega : 33 ≤ K)⟩
  have sidon : IsSidon (S : Set ℕ) := by
    intro a ha b hb c hc d hd _
    simp [S] at ha hb hc hd
    exact Or.inl ⟨ha.trans hb.symm, hc.trans hd.symm⟩
  obtain ⟨R, hR, bound⟩ := claim S sub sidon
  obtain ⟨lo, hi⟩ := hR
  have left : 2^R < x := Nat.pow_lt_pow_right (by decide) (by omega : R < 33)
  have right : x ≤ 2^(R+L) := Nat.pow_le_pow_right (by decide) (by omega : 33 ≤ R+L)
  simp only [S, Finset.filter_singleton, if_pos (And.intro left right),
    Finset.card_singleton, one_pow, Nat.mul_one] at bound
  rw [Nat.pow_add, Nat.mul_comm (2^R)] at bound
  have small : R+L ≤ 2^R := Nat.le_of_mul_le_mul_left bound (by positivity)
  have cap : 2^R ≤ L := Nat.pow_le_pow_right (by decide) hi
  omega

end GPTMath.Erdos1191
