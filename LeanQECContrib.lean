import Mathlib.Data.ZMod.Basic
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Matrix.ToLin

/-! Public proof goals for the LeanQEC Zoo. These are propositions, not axioms or proofs. -/

namespace LeanQECContrib

/-- Both Iceberg checks have one row, with a 1 at every position. -/
def icebergCheck (m : ℕ) : Matrix (Fin 1) (Fin (2 * m)) (ZMod 2) := fun _ _ => 1

/-- The two all-ones CSS checks are orthogonal for every Iceberg block length. -/
def IcebergOrthogonalityGoal : Prop :=
  ∀ m : ℕ, 2 ≤ m → icebergCheck m * (icebergCheck m).transpose = 0

-- BB288 from Bravyi et al., arXiv:2308.07915. Index a 12×12 block by 12*x+y;
-- the entry in row i and column j is one when j is i shifted by (dx, dy).
private def shift (dx dy : ℕ) : Matrix (Fin 144) (Fin 144) (ZMod 2) :=
  fun i j =>
    if j.val / 12 = (i.val / 12 + dx) % 12 ∧ j.val % 12 = (i.val % 12 + dy) % 12
    then 1 else 0

private def leftBlock := shift 3 0 + shift 0 2 + shift 0 7
private def rightBlock := shift 0 3 + shift 1 0 + shift 2 0

private def joinBlocks (left right : Matrix (Fin 144) (Fin 144) (ZMod 2)) :
    Matrix (Fin 144) (Fin 288) (ZMod 2) :=
  fun i j => j.addCases (left i) (right i)

def bb288XCheck : Matrix (Fin 144) (Fin 288) (ZMod 2) := joinBlocks leftBlock rightBlock

def bb288ZCheck : Matrix (Fin 144) (Fin 288) (ZMod 2) :=
  joinBlocks rightBlock.transpose leftBlock.transpose

/-- A Z logical must have weight at least 18. -/
def BB288ZGoal : Prop :=
  ∀ v : Fin 288 → ZMod 2, v ∈ LinearMap.ker bb288XCheck.toLin' →
    v ∉ Submodule.span (ZMod 2) (Set.range bb288ZCheck) → 18 ≤ hammingNorm v

/-- An X logical must have weight at least 18. -/
def BB288XGoal : Prop :=
  ∀ v : Fin 288 → ZMod 2, v ∈ LinearMap.ker bb288ZCheck.toLin' →
    v ∉ Submodule.span (ZMod 2) (Set.range bb288XCheck) → 18 ≤ hammingNorm v

end LeanQECContrib
