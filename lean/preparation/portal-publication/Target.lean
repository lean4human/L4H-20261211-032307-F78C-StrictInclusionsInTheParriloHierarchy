import Mathlib

open scoped BigOperators
open MvPolynomial Matrix

def wishpool_target_prop : Prop :=
  ∀ (n r : ℕ), 5 ≤ n → 1 ≤ r →
    let cone (k : ℕ) : Set (Matrix (Fin n) (Fin n) ℝ) :=
      {M | M.IsSymm ∧ IsSumSq
        (expand 2 ((∑ i : Fin n, X i) ^ k *
          ∑ i : Fin n, ∑ j : Fin n, C (M i j) * X i * X j))}
    cone r ⊂ cone (r + 1)
