import Mathlib

open Filter MeasureTheory Topology
open scoped BigOperators

/-- The Gauss map, using the fractional part of the reciprocal. -/
noncomputable def GRHWWPrimeProducts.gauss (x : ℝ) : ℝ :=
  Int.fract (x⁻¹)

/-- Zero-based indexing of the partial quotients, retaining primes and replacing other values by zero. -/
noncomputable def GRHWWPrimeProducts.selectedDigit (j : ℕ) (x : ℝ) : ℕ :=
  let a := ⌊(GRHWWPrimeProducts.gauss^[j] x)⁻¹⌋₊
  if a.Prime then a else 0

noncomputable def GRHWWPrimeProducts.adjacentProduct (j : ℕ) (x : ℝ) : ℕ :=
  GRHWWPrimeProducts.selectedDigit j x * GRHWWPrimeProducts.selectedDigit (j + 1) x

/-- The sum of the first n adjacent products, using the partial quotient at index n + 1. -/
noncomputable def GRHWWPrimeProducts.productSum (n : ℕ) (x : ℝ) : ℝ :=
  ∑ j ∈ Finset.range n, (GRHWWPrimeProducts.adjacentProduct j x : ℝ)

/-- The maximum of the first n single prime-selected partial quotients. -/
noncomputable def GRHWWPrimeProducts.digitMaximum (n : ℕ) (x : ℝ) : ℝ :=
  ↑((Finset.range n).sup (fun j => GRHWWPrimeProducts.selectedDigit j x))

/-- The rational points are null for Lebesgue measure on the unit interval. -/
noncomputable def GRHWWPrimeProducts.unitLebesgue : Measure ℝ :=
  volume.restrict (Set.Ioo 0 1)

/-- Problem 1 of arXiv:2507.17167v1, with the trim as printed on page 21. -/
def wishpool_target_prop : Prop :=
  ∃ σ : ℕ → ℝ, (∀ n, 0 < σ n) ∧ ∃ d > 0,
    TendstoInMeasure GRHWWPrimeProducts.unitLebesgue
      (fun n x => GRHWWPrimeProducts.productSum n x / σ n) atTop (fun _ => d) ∧
    ∃ κ > 0, ∀ᵐ x ∂GRHWWPrimeProducts.unitLebesgue,
      Tendsto (fun n =>
        (GRHWWPrimeProducts.productSum n x - GRHWWPrimeProducts.digitMaximum n x) / σ n)
        atTop (𝓝 κ)
