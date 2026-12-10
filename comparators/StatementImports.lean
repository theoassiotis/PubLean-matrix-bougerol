module

public import MatrixBougerol.Equation6L2Uniqueness
public import MatrixBougerol.HuaPickrellMatrixMeasure
public import MatrixBougerol.NaturalFiltrationItoTransfer

/-! The meaning-carrying imports and small representation adapters for the
two audited challenge statements. -/

@[expose] public section

open Set Filter MeasureTheory ProbabilityTheory Matrix CauchyMoments
open scoped NNReal ENNReal BigOperators Topology ProbabilityTheory
open scoped Matrix.Norms.L2Operator MatrixOrder ComplexOrder
open LaguerreGeneral.Internal
open MatrixBougerol.FiniteBrownianFiltration MatrixBougerol.Equation6CoordinateLipschitz

namespace BougerolComparator

/-- Independence from the past in the literal natural filtration, for either
of the two finite index sets in the source statements. -/
theorem increment_indep {ι Ω : Type*} [Fintype ι] [DecidableEq ι]
    {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsProbabilityMeasure P]
    (B : ι → ℝ≥0 → Ω → ℝ) (hB : ∀ a, IsBrownianReal (B a) P)
    (mB : ∀ a t, Measurable (B a t)) (hpath : iIndepFun (fun a ω t => B a t ω) P)
    (a : ι) (s t : ℝ≥0) (hst : s ≤ t) :
    Indep (MeasurableSpace.comap (fun ω => B a t ω - B a s ω) inferInstance)
      (naturalFiltration mB s) P :=
  coordinate_increment_indep_past (fun a => (hB a).toIsPreBrownianReal) mB hpath a hst

/-- The standard projection into the intrinsic Hermitian state space. On the
Hermitian limit asserted by the challenge its value is the limit itself. -/
noncomputable def projectedState {N : ℕ} (A : Matrix (Fin N) (Fin N) ℂ) :
    HermitianMatrix N :=
  ⟨hermitianProjection A, (hermitianProjection_isHermitian A).isSelfAdjoint⟩

end BougerolComparator
