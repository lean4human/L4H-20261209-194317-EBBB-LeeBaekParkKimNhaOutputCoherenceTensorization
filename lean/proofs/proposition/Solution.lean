-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.OutputMaximalCoherenceTensorizationRefutation

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Kronecker
open D5.S3.Quantum.Foundation.FiniteStateChannel (DensityState)
open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf (MatrixMap)
open D5.S3.Quantum.QuantumChannels.OutputMaximalCoherenceTensorizationRefutation

private theorem krausApply_eq {a b κ : Type*} [Fintype a] [DecidableEq a]
    [Fintype κ] (K : κ → Matrix b a ℂ) (ρ : Matrix a a ℂ) :
    LeeBaekParkKimNhaOutputCoherence.krausApply K ρ = krausApply K ρ := by
  simp only [LeeBaekParkKimNhaOutputCoherence.krausApply, krausApply.eq_1, MatrixMap.of_kraus,
    LinearMap.sum_apply, LinearMap.coe_mk, AddHom.coe_mk]

private theorem maxCoherence_krausApply_eq {a b κ : Type*} [Fintype a] [DecidableEq a]
    [Fintype b] [Fintype κ] (K : κ → Matrix b a ℂ) (ρ : Matrix a a ℂ) :
    LeeBaekParkKimNhaOutputCoherence.maxCoherence
        (LeeBaekParkKimNhaOutputCoherence.krausApply K ρ) =
      maxCoherence (krausApply K ρ) := by
  change maxCoherence (LeeBaekParkKimNhaOutputCoherence.krausApply K ρ) =
    maxCoherence (krausApply K ρ)
  exact congrArg (fun σ : Matrix b b ℂ => maxCoherence σ) (krausApply_eq K ρ)

private theorem outputMaxCoherence_eq {a b κ : Type*} [Fintype a] [DecidableEq a]
    [Fintype b] [Fintype κ] (K : κ → Matrix b a ℂ) :
    LeeBaekParkKimNhaOutputCoherence.outputMaxCoherence K = outputMaxCoherence K := by
  classical
  unfold LeeBaekParkKimNhaOutputCoherence.outputMaxCoherence outputMaxCoherence
  apply congrArg sSup
  apply Set.ext
  intro x
  change (∃ ρ : Matrix a a ℂ, ρ.PosSemidef ∧ ρ.trace = 1 ∧
    x = LeeBaekParkKimNhaOutputCoherence.maxCoherence (LeeBaekParkKimNhaOutputCoherence.krausApply K ρ)) ↔
    (∃ ρ : DensityState a, x = maxCoherence (krausApply K ρ.1))
  constructor
  · rintro ⟨ρ, hρ, htrace, hx⟩
    let σ : DensityState a := ⟨CStarMatrix.ofMatrix ρ,
      map_nonneg CStarMatrix.ofMatrixStarAlgEquiv hρ.nonneg,
      by
        change Matrix.trace ρ = 1
        exact htrace⟩
    exact ⟨σ, hx.trans (maxCoherence_krausApply_eq K ρ)⟩
  · rintro ⟨ρ, hx⟩
    exact ⟨ρ.1, (map_nonneg CStarMatrix.ofMatrixStarAlgEquiv.symm ρ.2.1).posSemidef,
      ρ.2.2, hx.trans (maxCoherence_krausApply_eq K ρ.1).symm⟩

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.QuantumChannels.OutputMaximalCoherenceTensorizationRefutation.result
  rw [claim.eq_1]
  intro a b c d κ ι _ _ _ _ _ _ _ _ _ _ K L hK hL
  unfold wishpool_target_prop at h
  have heq := h a b c d κ ι K L hK hL
  simpa only [outputMaxCoherence_eq, LeeBaekParkKimNhaOutputCoherence.krausTensor, krausTensor] using heq
