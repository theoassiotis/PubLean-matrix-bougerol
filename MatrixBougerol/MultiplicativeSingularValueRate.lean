module

public import MatrixBougerol.MultiplicativeRowEnergySource

/-! The squared-singular-value formulation of the multiplicative growth rate. -/

@[expose] public section

open Matrix MeasureTheory Filter Set ProbabilityTheory
open scoped Topology NNReal Matrix.Norms.L2Operator ComplexOrder
open LaguerreGeneral.Internal
open MatrixBougerol.FiniteBrownianFiltration MatrixBougerol.MatrixItoProduct
open MatrixBougerol.JointSourceMatrices MatrixBougerol.WNaturalVariationConstructionMatrices

namespace MatrixBougerol.MultiplicativeRowEnergy

/-- The largest squared singular value, read as the first eigenvalue of
the positive Hermitian Gram matrix in Mathlib's decreasing ordering. -/
noncomputable def largestSquaredSingularValue {n : Type*}
    [Fintype n] [DecidableEq n] [Nonempty n] (A : Matrix n n ℂ) : ℝ :=
  (posSemidef_self_mul_conjTranspose A).isHermitian.eigenvalues₀ ⟨0, Fintype.card_pos⟩

theorem largestSquaredSingularValue_eq_sq_opNorm {n : Type*}
    [Fintype n] [DecidableEq n] [Nonempty n] (A : Matrix n n ℂ) :
    largestSquaredSingularValue A = ‖A‖ ^ 2 := by
  let G := A * Aᴴ
  let hp : G.PosSemidef := posSemidef_self_mul_conjTranspose A
  let h := hp.isHermitian
  let e : Fin (Fintype.card n) ≃ n := Fintype.equivOfCardEq (Fintype.card_fin _)
  let i₀ := e ⟨0, Fintype.card_pos⟩
  have htop : h.eigenvalues i₀ = largestSquaredSingularValue A := by
    unfold IsHermitian.eigenvalues i₀ largestSquaredSingularValue
    rw [Equiv.symm_apply_apply]
  have hmax (i : n) : h.eigenvalues i ≤ h.eigenvalues i₀ := by
    unfold IsHermitian.eigenvalues
    exact h.eigenvalues₀_antitone (by
      change e.symm i₀ ≤ e.symm i
      simp [i₀])
  have hdiag : ‖(diagonal (fun i => (h.eigenvalues i : ℂ)) : Matrix n n ℂ)‖ =
      h.eigenvalues i₀ := by
    rw [l2_opNorm_diagonal]
    apply le_antisymm
    · apply (pi_norm_le_iff_of_nonneg (hp.eigenvalues_nonneg i₀)).mpr
      intro i
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ h.eigenvalues i from hp.eigenvalues_nonneg i)]
      exact hmax i
    · have hb := norm_le_pi_norm (fun i => (h.eigenvalues i : ℂ)) i₀
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ h.eigenvalues i₀ from hp.eigenvalues_nonneg i₀)] at hb
      exact hb
  have hn : ‖G‖ = h.eigenvalues i₀ := by
    conv_lhs => rw [h.spectral_theorem]
    simpa only [Unitary.conjStarAlgAut_apply, ← Unitary.coe_star,
      CStarRing.norm_mul_coe_unitary, CStarRing.norm_coe_unitary_mul,
      Function.comp_def, RCLike.ofReal_eq_complex_ofReal] using hdiag
  rw [← htop, ← hn, pow_two]
  exact CStarRing.norm_self_mul_star (x := A)

/-- The first claim of Lemma 2.2, with the exact limit in place of the
paper's upper bound. -/
theorem natural_multiplicative_squaredSingularValue_log_rate
    {Ω n : Type*} {mΩ : MeasurableSpace Ω}
    [Fintype n] [DecidableEq n] [Nonempty n] {P : Measure Ω} [IsProbabilityMeasure P]
    (B : (n × n × Bool) → ℝ≥0 → Ω → ℝ) (hB : ∀ j, IsBrownianReal (B j) P)
    (mB : ∀ j t, Measurable (B j t)) (hpath : iIndepFun (fun j ω t => B j t ω) P)
    (ν : ℝ) (M : ℝ≥0 → Ω → Matrix n n ℂ)
    (hMa : StronglyAdapted (naturalFiltration mB) M)
    (hMc : ∀ᵐ ω ∂P, Continuous (fun t => M t ω))
    (hM0 : ∀ᵐ ω ∂P, M 0 ω = 1)
    (hMI : ∀ r i j T, (fun ω => matrixEntryCoordinate M r i j T ω -
      matrixEntryCoordinate M r i j 0 ω - ∫ u in Ioc (0 : ℝ) (T : ℝ),
        matrixEntryCoordinate (fun t ω => (-ν) • M t ω) r i j u.toNNReal ω) =ᵐ[P]
      matrixIntegralValue B hB (naturalFiltration mB) (stronglyAdapted_coordinate mB)
        (native_increment_indep B hB mB hpath)
        forwardDiffusion continuous_forwardDiffusion M hMa hMc r i j T) :
    ∀ᵐ ω ∂P, Tendsto
      (fun t : ℝ≥0 => Real.log (largestSquaredSingularValue (M t ω)) / (t : ℝ))
      atTop (𝓝 ((Fintype.card n : ℝ) - 1 - 2 * ν)) := by
  filter_upwards [natural_multiplicative_operatorNorm_log_rate B hB mB hpath ν M hMa hMc hM0 hMI]
    with ω hω
  have hr := tendsto_const_nhds.mul hω (a := (2 : ℝ))
  convert hr using 1
  · funext t
    rw [largestSquaredSingularValue_eq_sq_opNorm, Real.log_pow]
    push_cast
    ring
  · ring_nf

end MatrixBougerol.MultiplicativeRowEnergy
