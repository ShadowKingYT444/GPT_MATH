import Mathlib.Combinatorics.SimpleGraph.Paths

/-! A power-of-two cycle in a generalized Petersen graph, or any supergraph
on the same vertices. Only non-wrapping edges of the two layers are needed. -/

namespace GPTMath.Erdos64

/-- These edges occur in the standard two-layer presentation of G(n,k). -/
structure PetersenEdges {n : ℕ} (G : SimpleGraph (Bool × Fin n)) (k : ℕ) : Prop where
  spoke (i : Fin n) : G.Adj (false, i) (true, i)
  outer (i j : Fin n) (h : i.val + 1 = j.val) : G.Adj (false, i) (false, j)
  inner (i j : Fin n) (h : i.val + k = j.val) : G.Adj (true, i) (true, j)

/-- For k = 1 the first two spokes bound a square. For k > 1 the four
spokes indexed by 0, 1, k and k+1 bound an octagon. -/
theorem petersen_power_cycle {n k : ℕ} {G : SimpleGraph (Bool × Fin n)}
    (E : PetersenEdges G k) (hk : 0 < k) (hn : k + 1 < n) :
    ∃ (e : ℕ) (v : Bool × Fin n) (c : G.Walk v v),
      2 ≤ e ∧ c.IsCycle ∧ c.length = 2 ^ e := by
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  by_cases h : k = 1
  · subst k
    let c : G.Walk (false, a) (false, a) :=
      .cons (E.outer a b rfl) (.cons (E.spoke b)
        (.cons (E.inner a b rfl).symm (.cons (E.spoke a).symm .nil)))
    refine ⟨2, _, c, by decide, ?_, rfl⟩
    apply SimpleGraph.Walk.isCycle_iff_isPath_tail_and_le_length.mpr
    refine ⟨?_, by change 3 ≤ 4; decide⟩
    rw [SimpleGraph.Walk.isPath_def]
    change [(false, b), (true, b), (true, a), (false, a)].Nodup
    simp [a, b]
  · let d : Fin n := ⟨k, by omega⟩
    let f : Fin n := ⟨k + 1, hn⟩
    let c : G.Walk (false, a) (false, a) :=
      .cons (E.outer a b rfl) (.cons (E.spoke b)
        (.cons (E.inner b f (by change 1 + k = k + 1; omega))
          (.cons (E.spoke f).symm (.cons (E.outer d f rfl).symm
            (.cons (E.spoke d) (.cons (E.inner a d (by simp [a, d])).symm
              (.cons (E.spoke a).symm .nil)))))))
    refine ⟨3, _, c, by decide, ?_, rfl⟩
    apply SimpleGraph.Walk.isCycle_iff_isPath_tail_and_le_length.mpr
    refine ⟨?_, by change 3 ≤ 8; decide⟩
    rw [SimpleGraph.Walk.isPath_def]
    change [(false, b), (true, b), (true, f), (false, f),
      (false, d), (true, d), (true, a), (false, a)].Nodup
    simp [a, b, d, f, Fin.ext_iff]
    omega

end GPTMath.Erdos64
