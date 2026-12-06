# Certified Tight Bounds on the Backward-Shift Operator Norm on $`H^6(\mathbb{D})`$ (Palomar Registry Package)

[![CI](https://github.com/syz51/hardy-h6-backward-shift-norm-palomar/actions/workflows/ci.yml/badge.svg)](https://github.com/syz51/hardy-h6-backward-shift-norm-palomar/actions/workflows/ci.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24857837.svg)](https://doi.org/10.5281/zenodo.24857837)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

**[Zenodo Preprint (`v1.0.0`)](https://doi.org/10.5281/zenodo.24857838)** · **[Full 23-Theorem Companion Repository (`v1.0.0`)](https://github.com/syz51/hardy-h6-backward-shift-norm)** · [Yizhe Sun](https://orcid.org/0009-0005-6505-5461) (2026)

This repository is a self-contained, Lean `v4.36.0` `module`-system formalization packaged for submission to the [Palomar Registry](https://palomar-registry.org/) via [`https://submit.palomar-registry.org/`](https://submit.palomar-registry.org/). It exposes **three flagship theorems** on the backward shift operator $`(B f)(z) = (f(z) - f(0))/z`$ in [`Challenge.lean`](Challenge.lean) — stated directly in raw Mathlib primitives with **zero custom definitions** and only three canonical Mathlib imports — paired with zero-`sorry` proofs in [`Solution.lean`](Solution.lean) and [`HardyH6Shift/`](HardyH6Shift/).

## Advertised Flagship Theorems (`Challenge.lean`)

Every declaration in [`Challenge.lean`](Challenge.lean) imports **only** canonical Mathlib (`v4.36.0`) and states its hypotheses and conclusions directly via `DifferentiableOn`, `Real.circleAverage`, `sSup`, `Set.Ico`, `deriv`, `Metric.ball`, and `Real.sqrt`:

| # | Declaration (`HardyH6Shift.Headline.*`) | Mathematical Statement |
| :--- | :--- | :--- |
| 1 | `elementary_h6_upper_bound` | Universal $`H^6(\mathbb{D})`$ upper bound $`\lVert B f \rVert_{H^6}^6 \le \frac{4088731}{1000000} \lVert f \rVert_{H^6}^6`$ for every holomorphic $`f`$ on $`\mathbb{D}`$ with bounded sixth circle means (sixth root: $`\lVert B \rVert_{H^6(\mathbb{D})} \le 1.264536656320`$), proved via a 10-square exact rational degree 6 harmonic SOS certificate and Cauchy's mean-value theorem. |
| 2 | `elementary_h6_lower_bound_and_inner_refutation` | Exhibits a nonzero $`f \in H^6(\mathbb{D})`$ (explicit degree 8 rational polynomial in $`w_{9/10}(z) = (z + 9/10)/(1 + 9z/10)`$) with $`\lVert B f \rVert_{H^6}^6 > \frac{4087914116330}{10^{12}} \lVert f \rVert_{H^6}^6`$ (sixth root: $`> 1.264494546052`$, pinning $`\lVert B \rVert_{H^6(\mathbb{D})}`$ to relative width `< 0.00334%`), and proves that every inner function $`I`$ (holomorphic, $`\lvert I(z) \rvert \le 1`$ on $`\mathbb{D}`$, $`\lVert I \rVert_{H^2}^2 = 1`$) and constant $`c \in \mathbb{C}`$ with $`0 < \lVert I - c \rVert_{H^6}^6`$ satisfy $`\lVert B(I - c) \rVert_{H^6}^6 < \frac{407}{100} \lVert I - c \rVert_{H^6}^6`$ (refuting inner-minus-constant extremizers in $`H^6(\mathbb{D})`$). |
| 3 | `elementary_h4_exact_golden_ratio` | Independent single-square harmonic-SOS proof of the sharp golden-ratio norm $`\lVert B \rVert_{H^4(\mathbb{D})}^4 = \varphi = (1 + \sqrt{5})/2`$ (originally due to Bampouras and Llinares, 2026): universal upper bound $`\lVert B f \rVert_{H^4}^4 \le \varphi \lVert f \rVert_{H^4}^4`$ for all $`f \in H^4(\mathbb{D})`$ plus exact attainment by the explicit nonzero witness $`w_{\sqrt{\varphi/2}}(z) - 1/\sqrt{2\varphi}`$ (does not formalize their uniqueness classification of all $`H^4`$ extremizers). |

### Modeling Notes

- **Radial-supremum Hardy norm & boundedness of $`B f`$:** `Challenge.lean` uses the classical radial supremum $`\lVert f \rVert_{H^p}^p = \sup_{0 \le r < 1} \frac{1}{2\pi}\int_0^{2\pi} \lvert f(r e^{i\theta}) \rvert^p d\theta`$. [`HardyH6Shift/Core.lean`](HardyH6Shift/Core.lean) proves `MemHardyP (2 * m) f → MemHardyP (2 * m) (backwardShift f)`, so the circle-mean set for $`B f`$ is nonempty and bounded above and `Real.sSup` never hits its unbounded-set default `0`.
- **Radial $`H^2`$ inner-function characterization:** Inner functions are stated as holomorphic on $`\mathbb{D}`$ with $`\lvert I(z) \rvert \le 1`$ on $`\mathbb{D}`$ and $`\lVert I \rVert_{H^2}^2 = 1`$. By Fatou's theorem for bounded holomorphic functions, this is mathematically equivalent to $`\lvert I^{\ast}(e^{i\theta}) \rvert = 1`$ almost everywhere on $`\mathbb{T}`$ for all inner functions (including singular inner functions and infinite Blaschke products).
- **Non-degeneracy hypothesis:** Declaration 2 explicitly assumes $`0 < \lVert I - c \rVert_{H^6}^6`$ (equivalently $`I \not\equiv c`$) for the strict inequality $`< (407/100) \lVert I - c \rVert_{H^6}^6`$; when $`I \equiv c`$, both sides vanish and the unconditional non-strict inequality holds (proved in [`HardyH6Shift/Inner.lean`](HardyH6Shift/Inner.lean)).

For the complete LaTeX manuscript, 60-digit FLINT/SymPy cross-check suite, and all **23 comparator-checked theorems** (including sixth/fourth-root norm conversions, the degree 3 Möbius witness, radial monotonicity, boundary evaluation, and Putinar/harmonic-SOS certificates), see the immutable `v1.0.0` companion repository [`syz51/hardy-h6-backward-shift-norm`](https://github.com/syz51/hardy-h6-backward-shift-norm) (`e0da3d424d3252e4fe561dd132c69ae29413bbeb`, Zenodo Version DOI [`10.5281/zenodo.24857838`](https://doi.org/10.5281/zenodo.24857838)).

## Mathematical Context & Sources

- **Companion preprint (`formalizes`):** Y. Sun, *Certified Tight Bounds on the Backward-Shift Operator Norm on* $`H^6(\mathbb{D})`$, Zenodo Preprint (`v1.0.0`, 5 December 2026), [`doi:10.5281/zenodo.24857838`](https://doi.org/10.5281/zenodo.24857838) (Concept DOI [`10.5281/zenodo.24857837`](https://doi.org/10.5281/zenodo.24857837)).
- **Primary source (`independently-proves` for $`H^4`$, background for $`H^6`$):** K. Bampouras and A. Llinares, *The norm of the backward shift on* $`H^4`$ *is* $`\sqrt[4]{\varphi}`$, [`arXiv:2605.10469v1`](https://arxiv.org/abs/2605.10469v1) [math.CV] (11 May 2026).
- **Background:** O. F. Brevig and K. Seip, *The norm of the backward shift on* $`H^1`$ *is* $`2/\sqrt{3}`$, *Pure Appl. Funct. Anal.* **9** (2024), no. 4, 991–994 ([`arXiv:2309.11360v2`](https://arxiv.org/abs/2309.11360v2)).
- **Background:** T. Ferguson, *Bounds on the norm of the backward shift and related operators in Hardy and Bergman spaces*, *Illinois J. Math.* **61** (2017), no. 1–2, 81–96 ([`doi:10.1215/ijm/1520046210`](https://doi.org/10.1215/ijm/1520046210)).
- **Background:** B. Hollenbeck and I. E. Verbitsky, *Best Constants for the Riesz Projection*, *J. Funct. Anal.* **175** (2000), no. 2, 370–392 ([`doi:10.1006/jfan.2000.3616`](https://doi.org/10.1006/jfan.2000.3616)).

## Repository Map

- [`Challenge.lean`](Challenge.lean) — Human-auditable statement surface (3 raw-Mathlib flagship theorems, zero custom definitions, deliberate `by sorry`).
- [`Solution.lean`](Solution.lean) — Zero-`sorry` proofs matching [`Challenge.lean`](Challenge.lean) declaration-for-declaration.
- [`HardyH6Shift/`](HardyH6Shift/) — 6 pure-Mathlib `module`-system proof modules (`Defs`, `HarmonicSOS`, `Core`, `Upper`, `Mobius`, `Inner`) backing `Solution.lean`.
- [`comparator.json`](comparator.json) — Palomar Comparator configuration specifying all 3 compared declarations and standard axioms (`propext`, `Quot.sound`, `Classical.choice`).
- [`formalization.yaml`](formalization.yaml) — `v0.4` structured provenance, authorship, automation, fidelity, and alignment metadata.
- [`scripts/`](scripts/) — PalomarTemplate preflight scripts (`check-lean-sources.py`, `validate-formalization.rb`, `verify-comparator.sh`).
- [`.github/workflows/ci.yml`](.github/workflows/ci.yml) — Full PalomarTemplate CI (`licensee`, `validate-formalization.rb`, `check-lean-sources.py`, `lake build --wfail`, sandboxed `lake comparator` with `nanoda_bin` + `con-ron`) plus 5-kernel, 3-language verification (`leanchecker`, `leanchecker-paranoid`, `con-leche --verified`, and `digama0/lean4lean --fresh Solution`).

## Local Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build --wfail HardyH6Shift Solution
lake env leanchecker Solution
./scripts/verify-comparator.sh   # requires Linux + bwrap
```

## Transparency Disclosure

The author conceived the overarching research program, designed and engineered the automated research, formal-audit, and multi-kernel verification workflow, chose the research direction and publication scope, directed the AI agents, and takes responsibility for the release and its formal-verification pipeline. Large-language-model agents (Gemini 4 Neon via Antigravity) carried out the mathematical derivations, literature and primary-source checks, Lean 4 formalization, Python/FLINT verification scripts, LaTeX manuscript drafting, and isolated adversarial referee audits. The author did not independently hand-verify every mathematical proof step on paper; instead, mathematical soundness rests on end-to-end machine checking of every advertised theorem directly from standard Mathlib definitions across five independent Lean 4 kernels in three languages (Lean C++ kernel, Rust `nanoda_bin`, Rust `con-ron`, Lean `con-leche`, and Lean `digama0/lean4lean`).
