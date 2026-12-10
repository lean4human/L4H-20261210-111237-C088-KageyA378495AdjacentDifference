import Mathlib

open Equiv

noncomputable def a378495Derangements (n : ℕ) : Finset (Perm (Fin n)) := by
  classical
  exact Finset.univ.filter (fun p => p ∈ derangements (Fin n))

noncomputable def a378495Count (n k : ℕ) : ℕ := by
  classical
  exact ((a378495Derangements n).filter fun p =>
    ∀ c ∈ p.cycleFactorsFinset, c.support.card ≠ k).card

def a238474Value (m : ℕ) : ℚ :=
  (-1 : ℚ) ^ m * ((m + 3).factorial : ℚ) / (2 * ((m + 1 : ℕ) : ℚ))

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n →
    (a378495Count n (n - 1) : ℚ) - (a378495Count n (n - 2) : ℚ) =
      |a238474Value (n - 4)|
