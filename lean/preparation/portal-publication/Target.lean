import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Kronecker

/-- Maximal coherence in the fixed basis, with unsupported pairs contributing zero. -/
noncomputable def LeeBaekParkKimNhaOutputCoherence.maxCoherence {n : Type*}
    [Fintype n] (ρ : Matrix n n ℂ) : ℝ :=
  open scoped Classical in
  sSup (insert 0 (Set.range (fun p : n × n =>
    if p.1 ≠ p.2 ∧ 0 < (ρ p.1 p.1).re * (ρ p.2 p.2).re then
      ‖ρ p.1 p.2‖ / Real.sqrt ((ρ p.1 p.1).re * (ρ p.2 p.2).re) else 0)))

/-- A finite Kraus family's action on a matrix. -/
noncomputable def LeeBaekParkKimNhaOutputCoherence.krausApply {a b κ : Type*}
    [Fintype a] [DecidableEq a] [Fintype κ]
    (K : κ → Matrix b a ℂ) (ρ : Matrix a a ℂ) : Matrix b b ℂ :=
  ∑ r, K r * ρ * (K r)ᴴ

/-- Trace preservation of a Kraus family. -/
def LeeBaekParkKimNhaOutputCoherence.IsKrausChannel {a b κ : Type*}
    [DecidableEq a] [Fintype b] [Fintype κ] (K : κ → Matrix b a ℂ) : Prop :=
  ∑ r, (K r)ᴴ * K r = 1

/-- Supremum over all density inputs, including correlated inputs. -/
noncomputable def LeeBaekParkKimNhaOutputCoherence.outputMaxCoherence {a b κ : Type*}
    [Fintype a] [DecidableEq a] [Fintype b] [Fintype κ]
    (K : κ → Matrix b a ℂ) : ℝ :=
  sSup {x | ∃ ρ : Matrix a a ℂ, ρ.PosSemidef ∧ ρ.trace = 1 ∧
    x = LeeBaekParkKimNhaOutputCoherence.maxCoherence
      (LeeBaekParkKimNhaOutputCoherence.krausApply K ρ)}

/-- Kraus operators for the product channel in the product basis. -/
noncomputable def LeeBaekParkKimNhaOutputCoherence.krausTensor {a b c d κ ι : Type*}
    (K : κ → Matrix b a ℂ) (L : ι → Matrix d c ℂ) :
    κ × ι → Matrix (b × d) (a × c) ℂ :=
  fun r => K r.1 ⊗ₖ L r.2

/-- Lee, Baek, Park, Kim and Nha, Conjecture 1, Eq. (29). -/
def wishpool_target_prop : Prop :=
  ∀ (a b c d κ ι : Type) [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    [Fintype c] [DecidableEq c] [Fintype d] [DecidableEq d] [Fintype κ] [Fintype ι]
    (K : κ → Matrix b a ℂ) (L : ι → Matrix d c ℂ),
    LeeBaekParkKimNhaOutputCoherence.IsKrausChannel K →
    LeeBaekParkKimNhaOutputCoherence.IsKrausChannel L →
    LeeBaekParkKimNhaOutputCoherence.outputMaxCoherence
      (LeeBaekParkKimNhaOutputCoherence.krausTensor K L) =
    max (LeeBaekParkKimNhaOutputCoherence.outputMaxCoherence K)
      (LeeBaekParkKimNhaOutputCoherence.outputMaxCoherence L)
