import Mathlib.GroupTheory.Torsion
import Mathlib.Algebra.Group.Pointwise.Finset.Basic

open scoped Pointwise

/-- Every nonidentity element has infinite order. -/
def MohanNeetu62.IsTorsionFreeGroup (G : Type) [Group G] : Prop :=
  ∀ g : G, g ≠ 1 → ¬ IsOfFinOrder g

/-- A subset is abelian when its generated subgroup is abelian. -/
def MohanNeetu62.IsAbelianSet {G : Type} [Group G] (X : Set G) : Prop :=
  ∀ a ∈ Subgroup.closure X, ∀ b ∈ Subgroup.closure X, a * b = b * a

/-- Mohan and Neetu, arXiv:2607.11194v1, Conjecture 6.2. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [DecidableEq G], MohanNeetu62.IsTorsionFreeGroup G →
    ∀ S A B C : Finset G, S.Nonempty → S = A ∪ B ∪ C →
      Disjoint A B → Disjoint A C → Disjoint B C →
      MohanNeetu62.IsAbelianSet (A : Set G) →
      MohanNeetu62.IsAbelianSet (B : Set G) →
      MohanNeetu62.IsAbelianSet (C : Set G) →
      (S * S).card ≤ 3 * S.card - 4 → MohanNeetu62.IsAbelianSet (S : Set G)
