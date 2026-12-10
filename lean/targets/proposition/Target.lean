import Mathlib

open scoped BigOperators Topology

def wishpool_target_prop : Prop :=
  let suffixBudget (n k : ℕ) (p : Equiv.Perm (Fin (2 * n))) : ℤ :=
    ∑ i : Fin (2 * n), if 2 * n - k ≤ i.val then ((p i).val : ℤ) - (n : ℤ) else 0
  let admissible (n : ℕ) (p : Equiv.Perm (Fin (2 * n))) : Prop :=
    (∀ i : Fin (2 * n), i.val = 0 → (p i).val = 0) ∧
      ∀ k ∈ Finset.Ico 1 (2 * n), 0 ≤ suffixBudget n k p
  let phi (n : ℕ) : Finset (Equiv.Perm (Fin (2 * n))) := by
    classical
    exact Finset.univ.filter (admissible n)
  Filter.Tendsto (fun n : ℕ => ((phi n).card : ℝ) / ((2 * n - 2).factorial : ℝ))
    Filter.atTop (nhds 1) ∧
      ∀ n : ℕ, 2 ≤ n → (2 * n - 2).factorial < (phi n).card
