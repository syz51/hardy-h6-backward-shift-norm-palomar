module

public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.MeasureTheory.Integral.CircleAverage

public section

/-!
# Certified Tight Bounds on the Backward-Shift Operator Norm on $H^6(\mathbb{D})$ (`Challenge.lean`)

Three self-contained flagship theorems stated **directly in raw Mathlib primitives**
(`DifferentiableOn`, `Real.circleAverage`, `sSup`, `Set.Ico`, `deriv`, `Metric.ball`, `Real.sqrt`)
with **zero custom definitions** in the statement surface.

## Modeling Conventions

- **Classical Hardy norm:** For holomorphic `f : ℂ → ℂ` on the open unit disk
  `𝔻 = Metric.ball 0 1`, `‖f‖_{H^p}^p` is the classical radial supremum
  `sSup ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ p) 0 r) '' Set.Ico (0 : ℝ) 1)`.
  The backing library (`HardyH6Shift/Core.lean`) proves that `f ∈ H^{2m}(𝔻)` implies
  `Bf ∈ H^{2m}(𝔻)` (so the circle-mean set for `Bf` is nonempty and bounded above, and
  `sSup` never evaluates to Lean's unbounded-set default `0`), and that `Bf` is holomorphic on `𝔻`
  with removable singularity filled by `Bf 0 := deriv f 0`.
- **Inner functions:** Expressed via the equivalent radial-`H²` characterization: holomorphic on `𝔻`,
  `‖I z‖ ≤ 1` for all `z ∈ 𝔻`, and `‖I‖_{H²}² = 1`. By Fatou's theorem for bounded holomorphic
  functions, this holds if and only if the radial boundary values satisfy `|I*(e^{iθ})| = 1`
  almost everywhere on `𝕋`.
- **Exact power-form constants:** All three statements use exact rational or radical `p`-th-power
  constants (`4088731 / 1000000`, `4087914116330 / 10^12`, `407 / 100`, `φ = (1 + √5) / 2`).
  Taking sixth or fourth roots yields the operator-norm bounds cited in the companion preprint
  (and those root conversions are also proved in `HardyH6Shift/`).

## Sources

- Y. Sun, *Certified Tight Bounds on the Backward-Shift Operator Norm on $H^6(\mathbb{D})$*,
  Zenodo Preprint (2026), `doi:10.5281/zenodo.24857838` (Concept DOI `10.5281/zenodo.24857837`).
- K. Bampouras and A. Llinares, *The norm of the backward shift on $H^4$ is $\sqrt[4]{\varphi}$*,
  `arXiv:2605.10469v1` [math.CV] (11 May 2026).
-/

set_option autoImplicit false

namespace HardyH6Shift.Headline

/-- **Theorem 1 (Certified Upper Bound on `‖B‖_{H^6(𝔻)}^6`):**
For every holomorphic function `f : ℂ → ℂ` on the open unit disk `𝔻 = Metric.ball 0 1`
with bounded sixth circle means `r ↦ (2π)⁻¹ ∫_0^{2π} ‖f(r e^{iθ})‖^6 dθ` on `[0, 1)`,
the backward shift `(B f)(z) = (f z - f 0) / z` (`(B f)(0) = f'(0)`) satisfies
`‖B f‖_{H^6}^6 ≤ (4088731 / 1000000) * ‖f‖_{H^6}^6`
(taking sixth roots yields `‖B f‖_{H^6} ≤ 1.264536656320 * ‖f‖_{H^6}`, also proved in
`HardyH6Shift/Upper.lean`). -/
theorem elementary_h6_upper_bound (f : ℂ → ℂ)
    (hholo : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hbdd : BddAbove ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1)) :
    let Bf : ℂ → ℂ := fun z => if z = 0 then deriv f 0 else (f z - f 0) / z
    sSup ((fun r => Real.circleAverage (fun z => ‖Bf z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1) ≤
      ((4088731 : ℝ) / 1000000) *
        sSup ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1) := by
  sorry

/-- **Theorem 2 (Certified Lower Bound & Refutation of Inner-Minus-Constant Extremizers in `H^6(𝔻)`):**
(i) There exists a concrete nonzero function `f ∈ H^6(𝔻)` (explicitly a degree-8 rational polynomial
in the disk automorphism `w_{9/10}(z) = (z + 9/10)/(1 + 9z/10)`) with
`‖B f‖_{H^6}^6 > (4087914116330 / 1000000000000) * ‖f‖_{H^6}^6`
(taking sixth roots yields `‖B f‖_{H^6} > 1.264494546052 * ‖f‖_{H^6}`, pinning
`‖B‖_{H^6(𝔻)}` to relative width `< 0.00334%`).
(ii) Conversely, every inner function `I` on `𝔻` (holomorphic, `‖I z‖ ≤ 1` on `𝔻`, `‖I‖_{H^2}^2 = 1`)
and every constant `c ∈ ℂ` satisfying the non-degeneracy hypothesis `0 < ‖I - c‖_{H^6}^6`
(equivalently `I ≢ c`; when `I ≡ c` both sides vanish and the non-strict bound holds trivially) obey
`‖B(I - c)‖_{H^6}^6 < (407 / 100) * ‖I - c‖_{H^6}^6`.
Since `407 / 100 < 4087914116330 / 1000000000000`, no inner-minus-constant function attains
`‖B‖_{H^6(𝔻)}`. -/
theorem elementary_h6_lower_bound_and_inner_refutation :
    (∃ f : ℂ → ℂ,
      let Bf : ℂ → ℂ := fun z => if z = 0 then deriv f 0 else (f z - f 0) / z
      DifferentiableOn ℂ f (Metric.ball 0 1) ∧
      BddAbove ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1) ∧
      0 < sSup ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1) ∧
      ((4087914116330 : ℝ) / 1000000000000) *
        sSup ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1) <
        sSup ((fun r => Real.circleAverage (fun z => ‖Bf z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1)) ∧
    (∀ (I : ℂ → ℂ) (c : ℂ),
      DifferentiableOn ℂ I (Metric.ball 0 1) →
      (∀ z ∈ Metric.ball (0 : ℂ) 1, ‖I z‖ ≤ 1) →
      sSup ((fun r => Real.circleAverage (fun z => ‖I z‖ ^ 2) 0 r) '' Set.Ico (0 : ℝ) 1) = 1 →
      let g : ℂ → ℂ := fun z => I z - c
      let Bg : ℂ → ℂ := fun z => if z = 0 then deriv g 0 else (g z - g 0) / z
      0 < sSup ((fun r => Real.circleAverage (fun z => ‖g z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1) →
      sSup ((fun r => Real.circleAverage (fun z => ‖Bg z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1) <
        ((407 : ℝ) / 100) *
          sSup ((fun r => Real.circleAverage (fun z => ‖g z‖ ^ 6) 0 r) '' Set.Ico (0 : ℝ) 1)) := by
  sorry

/-- **Theorem 3 (Exact Golden-Ratio Norm `‖B‖_{H^4(𝔻)}^4 = φ` — Upper Bound & Attainment):**
For `φ = (1 + √5) / 2`, every `f ∈ H^4(𝔻)` obeys `‖B f‖_{H^4}^4 ≤ φ * ‖f‖_{H^4}^4`, and equality is
attained by an explicit nonzero function `f ∈ H^4(𝔻)` (`w_{√(φ/2)}(z) - 1/√(2φ)`).
This gives an independent single-square harmonic-SOS proof of the sharp `H^4` norm evaluation in
Bampouras–Llinares (`arXiv:2605.10469v1`, Theorem 1.1) paired with an explicit attainment witness
from their extremizer family (it does not formalize their uniqueness classification of all
`H^4` extremizers). -/
theorem elementary_h4_exact_golden_ratio :
    let φ : ℝ := (1 + Real.sqrt 5) / 2
    (∀ f : ℂ → ℂ,
      DifferentiableOn ℂ f (Metric.ball 0 1) →
      BddAbove ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 4) 0 r) '' Set.Ico (0 : ℝ) 1) →
      let Bf : ℂ → ℂ := fun z => if z = 0 then deriv f 0 else (f z - f 0) / z
      sSup ((fun r => Real.circleAverage (fun z => ‖Bf z‖ ^ 4) 0 r) '' Set.Ico (0 : ℝ) 1) ≤
        φ * sSup ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 4) 0 r) '' Set.Ico (0 : ℝ) 1)) ∧
    (∃ f : ℂ → ℂ,
      let Bf : ℂ → ℂ := fun z => if z = 0 then deriv f 0 else (f z - f 0) / z
      DifferentiableOn ℂ f (Metric.ball 0 1) ∧
      BddAbove ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 4) 0 r) '' Set.Ico (0 : ℝ) 1) ∧
      0 < sSup ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 4) 0 r) '' Set.Ico (0 : ℝ) 1) ∧
      sSup ((fun r => Real.circleAverage (fun z => ‖Bf z‖ ^ 4) 0 r) '' Set.Ico (0 : ℝ) 1) =
        φ * sSup ((fun r => Real.circleAverage (fun z => ‖f z‖ ^ 4) 0 r) '' Set.Ico (0 : ℝ) 1)) := by
  sorry

end HardyH6Shift.Headline
