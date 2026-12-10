import Mathlib.NumberTheory.Bernoulli

/-- The rational expression used to define OEIS A090825. -/
def CloitreA090825.F (n : ℕ) : ℚ :=
  (3 / 2) * (1 / (n : ℚ)) * (2 * n + 1) * (3 ^ n + 1) * bernoulli (2 * n)

/-- Membership in OEIS A053176. -/
def CloitreA090825.A053176 (p : ℕ) : Prop :=
  Nat.Prime p ∧ ¬ Nat.Prime (2 * p + 1)

/-- Cloitre's integrality conjecture in the first sentence of A090825 COMMENTS. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 < n → ¬ Nat.Prime n →
    (∀ p : ℕ, Nat.Prime p → p ∣ n → CloitreA090825.A053176 p) →
      ∃ z : ℤ, CloitreA090825.F n = z
