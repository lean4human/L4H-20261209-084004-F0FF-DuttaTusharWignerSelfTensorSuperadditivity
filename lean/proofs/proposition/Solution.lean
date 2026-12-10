-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Quantum.Magic.QubitWignerDistanceTensorRules

open scoped ComplexOrder Kronecker
open D5.S3.Quantum.Information.StabilizerPairLocalUnitaryInequivalence (Pauli pauliMatrix)
open D5.S3.Quantum.Information.BinaryStabilizerLocalInequivalence (pauliSet plab)
open D5.S3.Quantum.Magic

private theorem pauliMatrix_agrees (p : Fin 4) :
    WignerSelfTensor.pauliMatrix p = pauliMatrix (plab p) := by
  fin_cases p <;> rfl

private theorem plab_surjective : Function.Surjective plab := by
  intro p
  cases p
  · exact ⟨0, rfl⟩
  · exact ⟨1, rfl⟩
  · exact ⟨2, rfl⟩
  · exact ⟨3, rfl⟩

private theorem pauliOne_agrees : WignerSelfTensor.pauliOne = pauliSet := by
  unfold WignerSelfTensor.pauliOne pauliSet
  apply Set.ext
  intro P
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨c, hc, p, rfl⟩
    exact ⟨c, hc, plab p, by rw [pauliMatrix_agrees p]⟩
  · rintro ⟨c, hc, p, rfl⟩
    obtain ⟨i, rfl⟩ := plab_surjective p
    exact ⟨c, hc, i, by rw [pauliMatrix_agrees i]⟩

private theorem pauliTwo_agrees : WignerSelfTensor.pauliTwo = WignerDistanceMinimum.pauliTwo := by
  unfold WignerSelfTensor.pauliTwo WignerDistanceMinimum.pauliTwo
  apply Set.ext
  intro P
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨c, hc, p, q, rfl⟩
    exact ⟨c, hc, plab p, plab q, by rw [pauliMatrix_agrees p, pauliMatrix_agrees q]⟩
  · rintro ⟨c, hc, p, q, rfl⟩
    obtain ⟨i, rfl⟩ := plab_surjective p
    obtain ⟨j, rfl⟩ := plab_surjective q
    exact ⟨c, hc, i, j, by rw [pauliMatrix_agrees i, pauliMatrix_agrees j]⟩

private theorem COne_agrees (ρ : WignerSelfTensor.QubitMatrix) :
    WignerSelfTensor.COne ρ = WignerDistanceMinimum.COne ρ := by
  unfold WignerSelfTensor.COne WignerDistanceMinimum.COne
  rw [pauliOne_agrees] <;> rfl

private theorem CTwo_agrees (ρ : WignerSelfTensor.TwoQubitMatrix) :
    WignerSelfTensor.CTwo ρ = WignerDistanceMinimum.CTwo ρ := by
  unfold WignerSelfTensor.CTwo WignerDistanceMinimum.CTwo
  rw [pauliTwo_agrees] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro ρ hρ hs
  rw [COne_agrees, CTwo_agrees]
  exact QubitWignerDistanceTensorRules.resultSelfTensor ρ hρ hs
