-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Words.Compositions.LateGrowingRatioLimit

open scoped BigOperators Topology
open D5.S1.Words.Compositions

theorem wishpool_solution : wishpool_target_prop := by
  classical
  let suffixBudget (n k : ℕ) (p : Equiv.Perm (Fin (2 * n))) : ℤ :=
    ∑ i : Fin (2 * n), if 2 * n - k ≤ i.val then ((p i).val : ℤ) - (n : ℤ) else 0
  let admissible (n : ℕ) (p : Equiv.Perm (Fin (2 * n))) : Prop :=
    (∀ i : Fin (2 * n), i.val = 0 → (p i).val = 0) ∧
      ∀ k ∈ Finset.Ico 1 (2 * n), 0 ≤ suffixBudget n k p
  let phi (n : ℕ) : Finset (Equiv.Perm (Fin (2 * n))) :=
    Finset.univ.filter (admissible n)
  have suffixBudget_eq (n k : ℕ) (p : Equiv.Perm (Fin (2 * n))) :
      PhiTailEncoding.suffixBudget n k p = suffixBudget n k p := by
    simp only [PhiTailEncoding.suffixBudget, suffixBudget, Finset.sum_filter] <;>
      (apply Finset.sum_congr rfl
       intro i _
       have hi := i.isLt
       split_ifs <;> omega)
  have phi_eq (n : ℕ) : PhiTailEncoding.phi n = phi n := by
    apply Finset.ext
    intro p
    have admissible_iff : PhiTailEncoding.admissible n p ↔ admissible n p := by
      simp only [PhiTailEncoding.admissible, admissible, suffixBudget_eq]
    simpa only [PhiTailEncoding.phi, phi, Finset.mem_filter, Finset.mem_univ, true_and]
      using admissible_iff
  change Filter.Tendsto (fun n : ℕ => ((phi n).card : ℝ) / ((2 * n - 2).factorial : ℝ))
    Filter.atTop (nhds 1) ∧
      ∀ n : ℕ, 2 ≤ n → (2 * n - 2).factorial < (phi n).card
  simpa only [LateGrowingRatioLimit.claim, phi_eq] using LateGrowingRatioLimit.result
