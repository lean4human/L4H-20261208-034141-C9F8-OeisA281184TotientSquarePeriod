import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (H C S : PowerSeries ℚ),
    PowerSeries.constantCoeff H = 0 ∧
    PowerSeries.derivative H = C ^ 3 ∧
    C = PowerSeries.C (1 / 2 : ℚ) *
      ((PowerSeries.exp ℚ).subst H + (PowerSeries.exp ℚ).subst (-H)) ∧
    PowerSeries.constantCoeff S = 0 ∧
    PowerSeries.derivative S = (1 + S ^ 2) ^ 2 ∧
    PowerSeries.derivative (PowerSeries.logOf (C + S)) = C ^ 3 ∧
    ∃ a : ℕ → ℤ,
      (∀ n : ℕ, (a n : ℚ) =
        ((2 * n).factorial : ℚ) * PowerSeries.coeff (2 * n) (C ^ 3)) ∧
      ∀ k : ℕ, 1 ≤ k → ∃ N : ℕ,
        ∀ n : ℕ, N ≤ n →
          Int.ModEq (k : ℤ) (a (n + (Nat.totient k) ^ 2)) (a n)
