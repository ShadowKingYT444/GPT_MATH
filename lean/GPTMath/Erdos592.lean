import Std

/-! A restriction on block-constant cross colors in an ordinal Ramsey
construction. Blue edges are symmetric and irreflexive in the intended use. -/
namespace GPTMath.Erdos592

def TriangleFree {V : Type _} (blue : V → V → Prop) : Prop :=
  ∀ x y z, blue x y → blue y z → blue z x → False

/-- Lift a base coloring to equal-size nonempty blocks. -/
def lift {I X : Type _} [DecidableEq I] (base : I → I → Prop)
    (inside : I → X → X → Prop) (u v : I × X) : Prop :=
  if u.1 = v.1 then inside u.1 u.2 v.2 else base u.1 v.1

/-- A blue edge across two blocks makes every internal blue edge at
either endpoint complete a blue triangle. This is the only mixed obstruction. -/
theorem lift_triangleFree_iff {I X : Type _} [DecidableEq I] [Nonempty X]
    (base : I → I → Prop) (inside : I → X → X → Prop)
    (symm : ∀ i j, base i j → base j i) (irrefl : ∀ i, ¬ base i i) :
    TriangleFree (lift base inside) ↔
      TriangleFree base ∧ (∀ i, TriangleFree (inside i)) ∧
        (∀ i j, base i j → ∀ x y, ¬ inside i x y) := by
  classical
  obtain ⟨w⟩ := ‹Nonempty X›
  constructor
  · intro ht
    refine ⟨?_, ?_, ?_⟩
    · intro i j k hij hjk hki
      have ne {a b} (h : base a b) : a ≠ b := fun e => irrefl b (e ▸ h)
      exact ht (i,w) (j,w) (k,w) (by simpa [lift, ne hij] using hij)
        (by simpa [lift, ne hjk] using hjk) (by simpa [lift, ne hki] using hki)
    · intro i x y z hxy hyz hzx
      exact ht (i,x) (i,y) (i,z) (by simpa [lift] using hxy)
        (by simpa [lift] using hyz) (by simpa [lift] using hzx)
    · intro i j hb x y hin
      have h : i ≠ j := fun e => irrefl j (e ▸ hb)
      exact ht (i,x) (i,y) (j,w) (by simpa [lift] using hin)
        (by simpa [lift, h] using hb) (by simpa [lift, Ne.symm h] using symm i j hb)
  · rintro ⟨hb, hi, hm⟩ ⟨i,x⟩ ⟨j,y⟩ ⟨k,z⟩
    by_cases hij : i = j <;> by_cases hjk : j = k <;> by_cases hki : k = i <;>
      simp_all [lift, TriangleFree] <;> grind

end GPTMath.Erdos592
