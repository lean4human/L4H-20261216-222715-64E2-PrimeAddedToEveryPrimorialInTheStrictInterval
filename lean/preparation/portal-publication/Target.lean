import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 < n →
    let P := (Finset.range n).prod (Nat.nth Nat.Prime)
    ∃ p : ℕ, Nat.Prime p ∧ Nat.nth Nat.Prime (n - 1) < p ∧ p < P ∧ Nat.Prime (P + p)
