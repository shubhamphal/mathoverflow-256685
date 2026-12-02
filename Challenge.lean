module

public import Mathlib.NumberTheory.ModularForms.DedekindEta

@[expose] public section

namespace Mathoverflow256685

/-- The primitive cube root of unity `ζ₃ = exp(2πi / 3)`. -/
noncomputable def zeta3 : ℂ := Complex.exp (2 * Real.pi * Complex.I / 3)

/-- The auxiliary Dedekind eta quotient
`u(τ) = η((τ + 2) / 6) η((τ - 3) / 6) / (η(τ / 6) η((τ - 1) / 6))`. -/
noncomputable def etaQuotU (τ : ℂ) : ℂ :=
  ModularForm.eta ((τ + 2) / 6) * ModularForm.eta ((τ - 3) / 6) /
    (ModularForm.eta (τ / 6) * ModularForm.eta ((τ - 1) / 6))

/-- The eta quotient `α(τ) = u(τ) + u(τ)⁻¹`. -/
noncomputable def alpha (τ : ℂ) : ℂ :=
  let u := ModularForm.eta ((τ + 2) / 6) * ModularForm.eta ((τ - 3) / 6) /
    (ModularForm.eta (τ / 6) * ModularForm.eta ((τ - 1) / 6))
  u + u⁻¹

/-- The Somos--McKay--Thompson eta quotient `β(τ)` (cf. OEIS A227587). -/
noncomputable def beta (τ : ℂ) : ℂ :=
  -1 - (ModularForm.eta (2 * τ / 3) * ModularForm.eta τ ^ 4 * ModularForm.eta (6 * τ) /
    (ModularForm.eta (τ / 3) ^ 2 * ModularForm.eta (2 * τ) ^ 2 * ModularForm.eta (3 * τ) ^ 2)) ^ 2

/-- Unconditional global nonvanishing `β(τ)² ≠ 4` on the upper half-plane. -/
theorem beta_sq_ne_four {τ : ℂ} (hτ : 0 < τ.im) : beta τ ^ 2 ≠ 4 := by
  sorry

/-- Direct Dedekind eta-quotient identity for `β(τ)` on the upper half-plane. -/
theorem beta_eta_identity {τ : ℂ} (hτ : 0 < τ.im) :
    (beta τ + 1) / (beta τ ^ 2 - 4) =
      -(1 / 16) * (ModularForm.eta τ / ModularForm.eta (2 * τ)) ^ 8 := by
  sorry

/-- Unconditional shift-bilinear duality `(α(τ) + 1)(β(τ + 1) + 1) = -3` on the upper half-plane. -/
theorem alpha_beta_shift_duality {τ : ℂ} (hτ : 0 < τ.im) :
    (alpha τ + 1) * (beta (τ + 1) + 1) = -3 := by
  sorry

/-- Unconditional global nonvanishing `α(τ)² ≠ 4` on the upper half-plane. -/
theorem alpha_sq_ne_four {τ : ℂ} (hτ : 0 < τ.im) : alpha τ ^ 2 ≠ 4 := by
  sorry

/-- Unconditional resolution of MathOverflow 256685 across the entire upper half-plane. -/
theorem mathoverflow_256685_unconditional :
    ∀ τ : ℂ, 0 < τ.im →
      -(1 / (16 * zeta3)) * (ModularForm.eta τ / ModularForm.eta (2 * τ)) ^ 8 =
          (alpha τ + 1) / (alpha τ ^ 2 - 4) ∧
        (alpha τ + 1) / (alpha τ ^ 2 - 4) = (beta τ + 1) / (zeta3 * (beta τ ^ 2 - 4)) := by
  sorry

/-- Resolution of MathOverflow 256685 (Tito Piezas III, December 8, 2016). -/
theorem mathoverflow_256685 :
    ∀ τ : ℂ, 0 < τ.im → alpha τ ^ 2 ≠ 4 → beta τ ^ 2 ≠ 4 →
      -(1 / (16 * zeta3)) * (ModularForm.eta τ / ModularForm.eta (2 * τ)) ^ 8 =
          (alpha τ + 1) / (alpha τ ^ 2 - 4) ∧
        (alpha τ + 1) / (alpha τ ^ 2 - 4) = (beta τ + 1) / (zeta3 * (beta τ ^ 2 - 4)) := by
  sorry

end Mathoverflow256685

end
