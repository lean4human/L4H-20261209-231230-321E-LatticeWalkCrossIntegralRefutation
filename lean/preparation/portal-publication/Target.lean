import Mathlib

open Finset

/-- The time-dependent sum in Dhamapurkar–Deng, Eq. (B8). -/
noncomputable def dhamapurkarDengWalkTerm (n : ℕ) (l : ℤ) (t : ℝ) : ℂ :=
  ∑ j ∈ range n, ∑ k ∈ range n,
    if j ≠ k ∧ j + k ≠ n then
      Complex.exp (-(Complex.I * t * Real.sin (Real.pi * (j + k) / n) *
        Real.sin (Real.pi * ((j : ℝ) - k) / n))) *
      Complex.exp (2 * Real.pi * Complex.I * l * ((j : ℂ) - k) / n)
    else 0

/-- Conjecture 1 for two cycles, Eq. (15). -/
def wishpool_target_prop : Prop :=
  ∀ n₁ n₂ : ℕ, Odd n₁ → Odd n₂ → Nat.Coprime n₁ n₂ → n₂ < n₁ →
    ∀ l₁ l₂ : ℕ, l₁ < n₁ → l₂ < n₂ → ∀ T : ℝ, 0 ≤ T →
      ‖∫ t in (0 : ℝ)..T, dhamapurkarDengWalkTerm n₁ l₁ t * dhamapurkarDengWalkTerm n₂ l₂ t‖ ≤
        32 * n₁ * (n₂ * Real.log n₂) ^ 2 + 32 * n₂ * (n₁ * Real.log n₁) ^ 2
