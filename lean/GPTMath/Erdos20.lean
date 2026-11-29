import Std

/-! The six edges of two disjoint triangles give a three-sunflower-free
family. Taking independent copies preserves the obstruction in every rank. -/
namespace GPTMath.Erdos20

/-- Edge i consists of the two other vertices of its triangle. -/
def edge (i x : Fin 6) : Bool :=
  (i.val / 3 == x.val / 3) && (i != x)

/-- Membership of a point in all three pairwise intersections agrees. -/
def equalIntersections (a b c : Bool) : Prop :=
  (a && b) = (a && c) ∧ (a && c) = (b && c)

theorem block_rigid (i j k : Fin 6)
    (h : ∀ x, equalIntersections (edge i x) (edge j x) (edge k x)) :
    i = j ∧ j = k := by
  revert i j k
  unfold equalIntersections
  decide +kernel

/-- Each word chooses one edge per block. -/
def member {m : Nat} (w : Fin m → Fin 6) (p : Fin m × Fin 6) : Bool :=
  edge (w p.1) p.2

theorem product_rigid {m : Nat} (u v w : Fin m → Fin 6)
    (h : ∀ p, equalIntersections (member u p) (member v p) (member w p)) :
    u = v ∧ v = w := by
  have localEq (i : Fin m) : u i = v i ∧ v i = w i :=
    block_rigid _ _ _ (fun x => h (i, x))
  exact ⟨funext (fun i => (localEq i).1), funext (fun i => (localEq i).2)⟩

end GPTMath.Erdos20
