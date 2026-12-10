import Solution

open Set Filter MeasureTheory ProbabilityTheory Matrix CauchyMoments
open scoped NNReal ENNReal BigOperators Topology ProbabilityTheory
open scoped Matrix.Norms.L2Operator MatrixOrder ComplexOrder
open LaguerreGeneral.Internal
open MatrixBougerol
open MatrixBougerol.FiniteBrownianFiltration MatrixBougerol.MatrixItoProduct
open MatrixBougerol.JointSourceMatrices MatrixBougerol.NaturalFiltrationItoTransfer
open MatrixBougerol.HermitianForcingIntegral MatrixBougerol.Equation6L2Construction
open MatrixBougerol.Equation6L2Uniqueness MatrixBougerol.HuaPickrellMatrix

namespace BougerolComparator.ReleaseChecks

example
    {Ω Ω' n : Type*} [Fintype n] [DecidableEq n]
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {P : Measure Ω} {Q : Measure Ω'} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    (B : (Bool × (n × n × Bool)) → ℝ≥0 → Ω → ℝ)
    (hB : ∀ a, IsBrownianReal (B a) P) (mB : ∀ a t, Measurable (B a t))
    (hpath : iIndepFun (fun a ω t => B a t ω) P) (s : ℂ)
    (C : (n × n × Bool) → ℝ≥0 → Ω' → ℝ)
    (hC : ∀ a, IsBrownianReal (C a) Q) (mC : ∀ a t, Measurable (C a t))
    (hCi : iIndepFun (fun a ω t => C a t ω) Q) :
    let ν := s.re + (Fintype.card n : ℝ) / 2
    let μ := Real.sqrt 2 * s.im
    let ℱ := naturalFiltration mB
    let hBa := stronglyAdapted_coordinate mB
    let hind := increment_indep B hB mB hpath
    let 𝒢 := naturalFiltration mC
    let hCa := stronglyAdapted_coordinate mC
    let hinc := increment_indep C hC mC hCi
    ∃ L : ℝ≥0 → Ω → Matrix n n ℂ,
    ∃ hLW : StronglyAdapted (naturalFiltration (fun a t => mB (true,a) t)) L,
    ∃ hLa : StronglyAdapted ℱ L,
    ∃ hLc : ∀ᵐ ω ∂P, Continuous (fun t => L t ω),
    ∃ Y : ℝ≥0 → Ω' → Matrix n n ℂ,
    ∃ hYa : StronglyAdapted 𝒢 Y,
    ∃ hYc : ∀ᵐ ω ∂Q, Continuous (fun t => Y t ω),
    ∃ hσa : ∀ a r i j, StronglyAdapted 𝒢
      (matrixEntryCoordinate (fun t ω => paperDiffusion a (Y t ω)) r i j),
    ∃ hσc : ∀ a r i j, ∀ᵐ ω ∂Q, Continuous (fun t =>
      matrixEntryCoordinate (fun t ω => paperDiffusion a (Y t ω)) r i j t ω),
      (L 0 =ᵐ[P] fun _ => 1) ∧
      (∀ r i j T, (fun ω => matrixEntryCoordinate L r i j T ω -
        matrixEntryCoordinate L r i j 0 ω - ∫ u in Ioc (0 : ℝ) (T : ℝ),
          matrixEntryCoordinate (fun t ω => (-ν) • L t ω) r i j u.toNNReal ω) =ᵐ[P]
        matrixIntegralValue (fun a => B (true,a)) (fun a => hB (true,a))
          (naturalFiltration (fun a t => mB (true,a) t))
          (stronglyAdapted_coordinate (fun a t => mB (true,a) t))
          (increment_indep (fun a => B (true,a)) (fun a => hB (true,a))
            (fun a t => mB (true,a) t) (hpath.precomp
              (show Function.Injective (fun a : n × n × Bool => (true,a)) from
                fun _ _ h => congrArg Prod.snd h)))
          forwardDiffusion continuous_forwardDiffusion L hLW hLc r i j T) ∧
      (∀ t ω, (Y t ω).IsHermitian) ∧ (Y 0 =ᵐ[Q] fun _ => 0) ∧
      (∀ᵐ ω ∂Q, ∀ T r i j,
        matrixEntryCoordinate Y r i j T ω - matrixEntryCoordinate Y r i j 0 ω -
        (∫ u in Ioc (0 : ℝ) (T : ℝ), matrixEntryCoordinate
          (fun t ω => SDECoefficients.drift s (Y t ω)) r i j u.toNNReal ω) =
        ∑ a, continuousLocalIto (hC a) 𝒢 (hCa a) (hinc a)
          (matrixEntryCoordinate (fun t ω => paperDiffusion a (Y t ω)) r i j)
          (hσa a r i j) (hσc a r i j) T ω) ∧
      (∀ᵐ ω ∂Q, ∀ T r i j,
        matrixEntryCoordinate Y r i j T ω - matrixEntryCoordinate Y r i j 0 ω -
        (∫ u in Ioc (0 : ℝ) (T : ℝ), matrixEntryCoordinate
          (fun t ω => SDECoefficients.drift s (Y t ω)) r i j u.toNNReal ω) =
        equation6ItoSum hC 𝒢 hCa hinc Y hYa hYc r i j T ω) ∧
      (∀ T, IdentDistrib (Y T)
        (sourceForcingIntegral (fun a => hB (false,a)) ℱ (fun a => hBa (false,a))
          (fun a => hind (false,a)) L μ hLa hLc T) Q P) ∧
      (∀ (Z : ℝ≥0 → Ω' → Matrix n n ℂ) (hZa : StronglyAdapted 𝒢 Z)
        (hZc : ∀ᵐ ω ∂Q, Continuous (fun t => Z t ω))
        (_hZH : ∀ᵐ ω ∂Q, ∀ t, (Z t ω).IsHermitian) (_hZ0 : Z 0 =ᵐ[Q] fun _ => 0)
        (_hZI : ∀ r i j T, (fun ω => matrixEntryCoordinate Z r i j T ω -
          matrixEntryCoordinate Z r i j 0 ω - ∫ u in Ioc (0 : ℝ) (T : ℝ),
            matrixEntryCoordinate (fun t ω => SDECoefficients.drift s (Z t ω)) r i j u.toNNReal ω) =ᵐ[Q]
          equation6ItoSum hC 𝒢 hCa hinc Z hZa hZc r i j T),
        ∀ᵐ ω ∂Q, ∀ t, Z t ω=Y t ω) :=
  MatrixBougerol.Theorem13.matrix_bougerol_identity B hB mB hpath s C hC mC hCi

example
    {N : ℕ} [NeZero N] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {P : Measure Ω} [IsProbabilityMeasure P]
    (B : (Bool × (Fin N × Fin N × Bool)) → ℝ≥0 → Ω → ℝ)
    (hB : ∀ a, IsBrownianReal (B a) P) (mB : ∀ a t, Measurable (B a t))
    (hpath : iIndepFun (fun a ω t => B a t ω) P)
    (s : ℂ) (hs : (-1/2 : ℝ) < s.re) :
    let ν := s.re+(Fintype.card (Fin N) : ℝ)/2
    let μ := Real.sqrt 2*s.im
    let ℱ := naturalFiltration mB
    let hBa := stronglyAdapted_coordinate mB
    let hind := increment_indep B hB mB hpath
    ∃ L : ℝ≥0 → Ω → Matrix (Fin N) (Fin N) ℂ,
    ∃ hLW : StronglyAdapted (naturalFiltration (fun a t => mB (true,a) t)) L,
    ∃ hLc : ∀ᵐ ω ∂P, Continuous (fun t => L t ω),
    let hLa := stronglyAdapted_transfer (fun a t => mB (true,a) t) ℱ (W_adapted mB) L hLW
    (L 0 =ᵐ[P] fun _ => 1) ∧
    (∀ r i j T, (fun ω => matrixEntryCoordinate L r i j T ω -
      matrixEntryCoordinate L r i j 0 ω - ∫ u in Ioc (0 : ℝ) (T : ℝ),
        matrixEntryCoordinate (fun t ω => (-ν) • L t ω) r i j u.toNNReal ω) =ᵐ[P]
      matrixIntegralValue (fun a => B (true,a)) (fun a => hB (true,a))
        (naturalFiltration (fun a t => mB (true,a) t))
        (stronglyAdapted_coordinate (fun a t => mB (true,a) t))
        (increment_indep (fun a => B (true,a)) (fun a => hB (true,a))
          (fun a t => mB (true,a) t) (hpath.precomp
            (show Function.Injective (fun a : Fin N × Fin N × Bool => (true,a)) from
              fun _ _ h => congrArg Prod.snd h)))
        forwardDiffusion continuous_forwardDiffusion L hLW hLc r i j T) ∧
    ∃ Z : Ω → Matrix (Fin N) (Fin N) ℂ, Measurable Z ∧ (∀ ω, (Z ω).IsHermitian) ∧
      (∀ᵐ ω ∂P, Tendsto (fun t => sourceForcingIntegral (fun a => hB (false,a)) ℱ
        (fun a => hBa (false,a)) (fun a => hind (false,a)) L μ hLa hLc t ω) atTop (nhds (Z ω))) ∧
      P.map (fun ω => projectedState (Z ω)) = matrixMeasure s N hs ∧
      P.map (fun ω => projectedState (Z ω)) =
        (hermitianEntryMeasure N).withDensity
          (fun H => ENNReal.ofReal
            ((∏ i : Fin N, scalarWeight s N (H.isHermitian.eigenvalues i)) / matrixNormalizer s N)) :=
  MatrixBougerol.Theorem11.matrix_bougerol_infinite_time_law B hB mB hpath s hs

end BougerolComparator.ReleaseChecks

#print axioms MatrixBougerol.Theorem13.matrix_bougerol_identity
#print axioms BougerolComparator.matrix_bougerol_identity
#print axioms MatrixBougerol.Theorem11.matrix_bougerol_infinite_time_law
#print axioms BougerolComparator.matrix_bougerol_infinite_time_law
