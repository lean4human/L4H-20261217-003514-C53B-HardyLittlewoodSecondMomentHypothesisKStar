import Mathlib

open scoped BigOperators

/-- Ordered tuples of positive bases. Each base is at most the represented integer. -/
noncomputable def erdos322RepresentationCount (k n : ℕ) : ℕ :=
  ((Finset.univ : Finset (Fin k → Fin (n + 1))).filter
    (fun a => (∀ i, 0 < (a i : ℕ)) ∧ (∑ i, (a i : ℕ) ^ k) = n)).card

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
    ∀ N : ℕ, 0 < N →
      (∑ n ∈ Finset.Icc 1 N, (erdos322RepresentationCount k n : ℝ) ^ (2 : ℕ)) ≤
        C * (N : ℝ) ^ (1 + ε)
