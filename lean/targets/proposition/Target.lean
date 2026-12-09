import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

/-- Yu's skew-information coherence in the given reference basis. -/
noncomputable def yuSkewCoherence {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ρ : Matrix ι ι ℂ) : ℝ :=
  1 - ∑ k, (CFC.sqrt ρ k k).re ^ 2

/-- Trace over the right subsystem, retaining the left subsystem. -/
noncomputable def yuTraceRight {A B : Type*} [Fintype B]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun a c => ∑ b, joint (a, b) (c, b)

/-- Trace over the left subsystem, retaining the right subsystem. -/
noncomputable def yuTraceLeft {A B : Type*} [Fintype A]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun b d => ∑ a, joint (a, b) (a, d)

/-- Yu's conjectured mixed-state inequality in total dimension at least six. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 6 ≤ m * n →
    ∀ ρ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ,
      (ρ.PosSemidef ∧ trace ρ = 1) →
        1 - yuSkewCoherence ρ ≤
          (1 - yuSkewCoherence (yuTraceRight ρ)) *
          (1 - yuSkewCoherence (yuTraceLeft ρ))
