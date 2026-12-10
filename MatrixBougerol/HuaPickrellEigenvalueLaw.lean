module

public import MatrixBougerol.HuaPickrellSpectralTransport
public import CauchyMoments.HermitianSpectralCoefficients
import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-! The increasing spectral pushforward in equation (5), including repeated roots. -/

@[expose] public section

open Matrix MeasureTheory CauchyMoments Set
open MatrixBougerol.ChamberDensity MatrixBougerol.HuaPickrellMatrix
open MatrixBougerol.HuaPickrellOrdered MatrixBougerol.HuaPickrellSpectralTransport

namespace MatrixBougerol.HuaPickrellEigenvalueLaw

/-- The Hermitian eigenvalues in increasing order, with multiplicity. -/
noncomputable def ascendingSpectrum {N : ℕ} (H : HermitianMatrix N) (i : Fin N) : ℝ :=
  H.isHermitian.eigenvalues₀ (Fin.cast (Fintype.card_fin N).symm i.rev)

theorem monotone_ascendingSpectrum {N : ℕ} (H : HermitianMatrix N) :
    Monotone (ascendingSpectrum H) :=
  fun _ _ h => H.isHermitian.eigenvalues₀_antitone
    ((Fin.castOrderIso (Fintype.card_fin N).symm).monotone (Fin.rev_anti h))

theorem roots_map_re_diagonal {N : ℕ} (x : Fin N → ℝ) :
    ((hermitianDiagonal x : HermitianMatrix N) : Matrix (Fin N) (Fin N) ℂ).charpoly.roots.map
      Complex.re = Finset.univ.val.map x := by
  change (Matrix.diagonal (fun i : Fin N => (x i : ℂ))).charpoly.roots.map Complex.re = _
  rw [Matrix.charpoly_diagonal, Polynomial.roots_prod]
  · simp [Function.comp_def]
  · simp [Finset.prod_ne_zero_iff, Polynomial.X_sub_C_ne_zero]

theorem roots_map_re_spectrum {N : ℕ} (H : HermitianMatrix N) :
    (H : Matrix (Fin N) (Fin N) ℂ).charpoly.roots.map Complex.re =
      Finset.univ.val.map (ascendingSpectrum H) := by
  rw [H.isHermitian.roots_charpoly_eq_eigenvalues₀]
  simp only [Multiset.map_map, Function.comp_def, RCLike.ofReal_eq_complex_ofReal, Complex.ofReal_re]
  let e : Fin N ≃ Fin (Fintype.card (Fin N)) :=
    Fin.revPerm.trans (Fin.castOrderIso (Fintype.card_fin N).symm).toEquiv
  change Finset.univ.val.map H.isHermitian.eigenvalues₀ =
    Finset.univ.val.map (H.isHermitian.eigenvalues₀ ∘ e)
  rw [← Multiset.map_map, Multiset.map_univ_val_equiv]

theorem monotone_eq_of_multiset {N : ℕ} {x y : Fin N → ℝ}
    (hx : Monotone x) (hy : Monotone y)
    (h : Finset.univ.val.map x = Finset.univ.val.map y) : x = y := by
  have hp : (List.ofFn x).Perm (List.ofFn y) := by simpa using h
  exact List.ofFn_inj.mp (hp.eq_of_sortedLE hx.sortedLE_ofFn hy.sortedLE_ofFn)

theorem ascendingSpectrum_diagonal {N : ℕ} {x : Fin N → ℝ} (hx : Monotone x) :
    ascendingSpectrum (hermitianDiagonal x) = x := by
  apply monotone_eq_of_multiset (monotone_ascendingSpectrum _) hx
  rw [← roots_map_re_diagonal x, roots_map_re_spectrum]

theorem ascendingSpectrum_classFunction (N : ℕ) :
    HermitianClassFunction (ascendingSpectrum (N := N)) := by
  intro U H
  apply monotone_eq_of_multiset (monotone_ascendingSpectrum _) (monotone_ascendingSpectrum _)
  rw [← roots_map_re_spectrum, ← roots_map_re_spectrum, charpoly_hermitianConjugate]

theorem measurable_ascendingSpectrum (N : ℕ) :
    Measurable (ascendingSpectrum (N := N)) := by
  let f : (Fin N → ℝ) → Fin N → ℂ :=
    hermitianSpectralCoefficients N ∘ hermitianDiagonal
  let g : HermitianMatrix N → increasingChamber N :=
    fun H => ⟨ascendingSpectrum H, monotone_ascendingSpectrum H⟩
  have hf : MeasurableEmbedding ((increasingChamber N).domRestrict f) := by
    apply ContinuousOn.measurableEmbedding (measurableSet_increasingChamber N)
      ((continuous_hermitianSpectralCoefficients N).comp (continuous_hermitianDiagonal N)).continuousOn
    intro x hx y hy h
    have hp := (hermitianSpectralCoefficients_eq_iff_charpoly_eq
      (hermitianDiagonal x) (hermitianDiagonal y)).mp h
    apply monotone_eq_of_multiset hx hy
    rw [← roots_map_re_diagonal x, ← roots_map_re_diagonal y, hp]
  have hcomp : (increasingChamber N).domRestrict f ∘ g = hermitianSpectralCoefficients N := by
    funext H
    apply (hermitianSpectralCoefficients_eq_iff_charpoly_eq
      (hermitianDiagonal (ascendingSpectrum H)) H).mpr
    have he : (hermitianDiagonal (ascendingSpectrum H)).isHermitian.eigenvalues =
        H.isHermitian.eigenvalues := by
      -- Compare the ordered eigenvalues through the common finite index.
      have hs := ascendingSpectrum_diagonal (monotone_ascendingSpectrum H)
      unfold ascendingSpectrum at hs
      have h₀ := (Fin.revPerm.trans (Fin.castOrderIso (Fintype.card_fin N).symm).toEquiv).surjective
      funext i
      unfold IsHermitian.eigenvalues
      obtain ⟨j,hj⟩ := h₀ ((Fintype.equivOfCardEq (Fintype.card_fin _)).symm i)
      have h := congrFun hs j
      change Fin.cast (Fintype.card_fin N).symm j.rev = _ at hj
      rw [hj] at h
      exact h
    exact ((hermitianDiagonal (ascendingSpectrum H)).isHermitian.eigenvalues_eq_eigenvalues_iff
      H.isHermitian).mp he
  -- The coefficients give a measurable embedding on the increasing chamber.
  have hg : Measurable g := by
    intro S hS
    rw [← hf.injective.preimage_image S, ← Set.preimage_comp, hcomp]
    exact measurable_hermitianSpectralCoefficients N (hf.measurableSet_image.mpr hS)
  exact measurable_subtype_coe.comp hg

theorem map_matrixMeasure_ascendingSpectrum (s : ℂ) (N : ℕ)
    (hs : (-1 / 2 : ℝ) < s.re) :
    (matrixMeasure s N hs).map ascendingSpectrum = orderedMeasure s N hs := by
  rw [map_matrixMeasure_classStatistic_eq_ordered s N hs ascendingSpectrum
    (measurable_ascendingSpectrum N) (ascendingSpectrum_classFunction N)]
  have ha : ∀ᵐ x ∂orderedMeasure s N hs, x ∈ increasingChamber N :=
    ae_iff.mpr (orderedMeasure_compl_increasingChamber s N hs)
  exact (Measure.map_congr (ha.mono fun _ hx => ascendingSpectrum_diagonal hx)).trans
    Measure.map_id

end MatrixBougerol.HuaPickrellEigenvalueLaw
