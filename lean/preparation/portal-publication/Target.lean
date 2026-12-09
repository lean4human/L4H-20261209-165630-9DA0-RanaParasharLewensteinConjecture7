import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/-- The density matrix condition in the fixed orthonormal basis. -/
def ranaIsState {n : ℕ} (ρ : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- The base-two von Neumann entropy, using the function x log₂ x with value zero at zero. -/
noncomputable def ranaVonNeumann2 {n : ℕ} (ρ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  -(Matrix.trace (cfc (fun x : ℝ => x * Real.logb 2 x) ρ)).re

/-- The relative entropy of coherence, expressed as the entropy increase under dephasing. -/
noncomputable def ranaRelativeEntropyCoherence {n : ℕ}
    (ρ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ranaVonNeumann2 (Matrix.diagonal fun i => ρ i i) - ranaVonNeumann2 ρ

/-- The sum of the complex magnitudes of all off-diagonal entries. -/
noncomputable def ranaL1Coherence {n : ℕ} (ρ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ∑ i, ∑ j, if i ≠ j then ‖ρ i j‖ else 0

/-- Rana, Parashar and Lewenstein, Conjecture 7 in arXiv:1511.01854v2. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (ρ : Matrix (Fin n) (Fin n) ℂ),
    ranaIsState ρ → ranaRelativeEntropyCoherence ρ ≤ ranaL1Coherence ρ
