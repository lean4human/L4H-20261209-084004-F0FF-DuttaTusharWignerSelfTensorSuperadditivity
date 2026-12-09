import Mathlib

open scoped ComplexOrder Kronecker

abbrev WignerSelfTensor.QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ
abbrev WignerSelfTensor.TwoQubitMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ
abbrev WignerSelfTensor.PhasePoint := Fin 2 × Fin 2

open WignerSelfTensor (QubitMatrix TwoQubitMatrix PhasePoint)

def WignerSelfTensor.IsDensity (ρ : QubitMatrix) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1

def WignerSelfTensor.pauliX : QubitMatrix := !![0, 1; 1, 0]
def WignerSelfTensor.pauliZ : QubitMatrix := !![1, 0; 0, -1]

/-- Pauli matrices in the order I, X, Y, Z, with Y = i X Z. -/
noncomputable def WignerSelfTensor.pauliMatrix : Fin 4 → QubitMatrix :=
  ![1, pauliX, Complex.I • (pauliX * pauliZ), pauliZ]

noncomputable def WignerSelfTensor.bloch (ρ : QubitMatrix) (p : Fin 4) : ℝ :=
  (ρ * pauliMatrix p).trace.re

noncomputable def WignerSelfTensor.phasePoint (a : PhasePoint) : QubitMatrix :=
  (1 / 2 : ℂ) • (1 + ((-1 : ℂ) ^ (a.2 : ℕ)) • pauliMatrix 1 +
    ((-1 : ℂ) ^ ((a.1 : ℕ) + (a.2 : ℕ))) • pauliMatrix 2 +
    ((-1 : ℂ) ^ (a.1 : ℕ)) • pauliMatrix 3)

noncomputable def WignerSelfTensor.phasePointTwo (a : PhasePoint × PhasePoint) : TwoQubitMatrix :=
  phasePoint a.1 ⊗ₖ phasePoint a.2

noncomputable def WignerSelfTensor.Wigner {ι α : Type*} [Fintype ι]
    (A : α → Matrix ι ι ℂ) (ρ : Matrix ι ι ℂ) : α → ℝ :=
  fun a => (ρ * A a).trace.re / Fintype.card ι

def WignerSelfTensor.pauliOne : Set QubitMatrix :=
  {P | ∃ c ∈ ({1, -1, Complex.I, -Complex.I} : Set ℂ), ∃ p : Fin 4, P = c • pauliMatrix p}

def WignerSelfTensor.pauliTwo : Set TwoQubitMatrix :=
  {P | ∃ c ∈ ({1, -1, Complex.I, -Complex.I} : Set ℂ), ∃ p q : Fin 4,
    P = c • (pauliMatrix p ⊗ₖ pauliMatrix q)}

/-- Rank-one projectors onto the common +1 eigenspaces of abelian Pauli subgroups
of order equal to the Hilbert-space dimension. -/
def WignerSelfTensor.Stab {ι : Type*} [Fintype ι] [DecidableEq ι]
    (P : Set (Matrix ι ι ℂ)) : Set (Matrix ι ι ℂ) :=
  {ρ | ∃ (S : Subgroup (Matrix.unitaryGroup ι ℂ)) (ψ : ι → ℂ),
    (∀ g : S, (g.val.val : Matrix ι ι ℂ) ∈ P) ∧
    Nat.card S = Fintype.card ι ∧
    (∀ g h : S, g * h = h * g) ∧
    (∑ i, ‖ψ i‖ ^ 2) = 1 ∧
    (∀ v : ι → ℂ, (∀ g : S, Matrix.mulVec (g.val.val : Matrix ι ι ℂ) v = v) ↔
      ∃ c : ℂ, v = c • ψ) ∧
    ρ = Matrix.vecMulVec ψ (star ψ)}

def WignerSelfTensor.Wfree {ι α : Type*} [Fintype ι] [DecidableEq ι]
    (A : α → Matrix ι ι ℂ) (P : Set (Matrix ι ι ℂ)) : Set (α → ℝ) :=
  convexHull ℝ (Wigner A '' Stab P)

noncomputable def WignerSelfTensor.COne (ρ : QubitMatrix) : ℝ :=
  Metric.infDist (WithLp.toLp 1 (Wigner phasePoint ρ))
    (WithLp.toLp 1 '' Wfree phasePoint pauliOne)

noncomputable def WignerSelfTensor.CTwo (ρ : TwoQubitMatrix) : ℝ :=
  Metric.infDist (WithLp.toLp 1 (Wigner phasePointTwo ρ))
    (WithLp.toLp 1 '' Wfree phasePointTwo pauliTwo)

/-- Dutta and Tushar, Conjecture 5.7, arXiv:2603.20792v3, p. 8. -/
def wishpool_target_prop : Prop :=
  ∀ ρ : QubitMatrix, WignerSelfTensor.IsDensity ρ →
    WignerSelfTensor.bloch ρ 1 * WignerSelfTensor.bloch ρ 2 * WignerSelfTensor.bloch ρ 3 ≤ 0 →
    WignerSelfTensor.CTwo (ρ ⊗ₖ ρ) ≥ 2 * WignerSelfTensor.COne ρ
