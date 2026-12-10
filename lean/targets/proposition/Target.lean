import Mathlib.Algebra.Polynomial.BigOperators

open Finset Polynomial
open scoped BigOperators Polynomial

/-- The q-Bell row polynomials of OEIS A126347. -/
noncomputable def kurkovA126347QBell : ℕ → Polynomial ℤ
  | 0 => 1
  | n + 1 =>
      ∑ k : Fin (n + 1),
        C (n.choose k : ℤ) * kurkovA126347QBell k * X ^ (k : ℕ)
termination_by n => n
decreasing_by omega

/-- Kurkov's recurrence with zero in the extra columns of row zero. -/
noncomputable def kurkovA126347R : ℕ → ℕ → Polynomial ℤ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k =>
      kurkovA126347R n n + X ^ (n + 1) * ∑ j ∈ range k, kurkovA126347R n j

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, kurkovA126347R n n = (kurkovA126347QBell (n + 1)).reverse
