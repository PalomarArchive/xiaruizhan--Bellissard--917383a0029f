module

public import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
public import Mathlib.Analysis.CStarAlgebra.Spectrum
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDimension

public section

/-!
# Almost-sure constancy for the critical almost Mathieu spectrum

This is the statement for Comparator, separate from the proof in AA_Statement.
The measure is Lebesgue measure restricted to (0,1). The full-measure set of
frequencies works for every real phase. The scalar is chosen before either
parameter. The coordinate formula fixes the continuous complex-linear operator
on the bilateral complex Hilbert space, and the set is its full complex spectrum.
-/

open MeasureTheory Set
open scoped ENNReal

/-- Theorem 1.1 of Xiarui Zhan, *A Proof of Bellissard’s Dimension Conjecture*.
The constant is in [0,1]; its numerical value is not asserted. -/
theorem critical_almostMathieu_dimension :
    ∃ c : ℝ≥0∞, c ≤ 1 ∧
    ∀ᵐ α ∂(volume.restrict (Ioo (0 : ℝ) 1)), ∀ θ : ℝ,
      ∃ A : lp (fun _ : ℤ => ℂ) 2 →L[ℂ] lp (fun _ : ℤ => ℂ) 2,
        (∀ u n, A u n = u (n + 1) + u (n - 1) +
          ((2 * Real.cos (2 * Real.pi * (n * α + θ)) : ℝ) : ℂ) * u n) ∧
        dimH (spectrum ℂ A) = c := by
  sorry
