import Mathlib.Combinatorics.SimpleGraph.Clique

/-- Adjacent mixed-alphabet words differ in exactly one coordinate. -/
def ahmedKunjwalHammingGraph {n : ℕ} (d : Fin n → ℕ) :
    SimpleGraph ((i : Fin n) → Fin (d i)) where
  Adj x y := ∃ i, x i ≠ y i ∧ ∀ j, j ≠ i → x j = y j
  symm := ⟨by
    rintro x y ⟨i, hne, heq⟩
    exact ⟨i, hne.symm, fun j hj => (heq j hj).symm⟩⟩
  loopless := ⟨by
    rintro x ⟨i, hi, _⟩
    exact hi rfl⟩

/-- The full line through `x` in direction `i` fixes all other coordinates. -/
def ahmedKunjwalHammingLine {n : ℕ} {d : Fin n → ℕ} (i : Fin n)
    (x : (j : Fin n) → Fin (d j)) : Set ((j : Fin n) → Fin (d j)) :=
  {y | ∀ j, j ≠ i → y j = x j}

/-- Ahmed–Kunjwal Conjecture V.1, arXiv:2610.00579v1. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 4 ≤ n → ∀ (d : Fin n → ℕ), (∀ i, 2 ≤ d i) →
    ∃ P : Set (Set ((i : Fin n) → Fin (d i))),
      (∀ S ∈ P, S.Nonempty ∧ (∃ i x, S = ahmedKunjwalHammingLine i x) ∧
        Maximal (ahmedKunjwalHammingGraph d).IsClique S) ∧
      (∀ x : (i : Fin n) → Fin (d i), ∃! S, S ∈ P ∧ x ∈ S) ∧
      (∀ i : Fin n, ∃ x : (j : Fin n) → Fin (d j), ahmedKunjwalHammingLine i x ∈ P)
