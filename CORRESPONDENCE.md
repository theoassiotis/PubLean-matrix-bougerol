# Correspondence with the paper

The source is [arXiv:1707.09915v2](https://arxiv.org/pdf/1707.09915v2),
16 September 2017, 12 pages. Its PDF SHA-256 is
`a5df67b1488f9cd6eb57917f594bf111cb86bc4c765ae3546df708a20eee4492`.
Page numbers are the printed page numbers. This table covers the paper's
numbered results, remarks, relevant displayed constructions and supporting
assertions. The paper has no appendix and no Remark 1.4.

“Equivalent” includes the representation or proof-route justification below.
“Partial” records the exact proven part. “Conditional” marks a supporting
interface with explicit mathematical inputs; such inputs are supplied by the
main constructions rather than added to the main theorem hypotheses.

| Printed source and target | Lean declaration or closest checked result | Verdict and actual scope |
|---|---|---|
| pp. 1–2, (1), classical scalar Bougerol identity and independent time change | No counterpart in this project | **Missing.** Cited motivation. Matrix dimension one retains a complex entry driver and needs a separate scalar comparison. |
| p. 2, (2)–(3), scalar exponential functional and inverse-gamma law, and Pearson background | No scalar law counterpart | **Missing.** Cited results. The matrix improper integral with Brownian forcing is a different object. |
| p. 2, (4), Hermitian Hua–Pickrell law | [`MatrixBougerol.HuaPickrellMatrix.matrixMeasure_eq_entryDensity`](MatrixBougerol/HuaPickrellMatrixMeasure.lean), [`MatrixBougerol.HuaPickrellMatrix.det_complex_powers_eq_matrixWeight`](MatrixBougerol/HuaPickrellComplexPowers.lean) | **Equivalent.** Independently normalised finite matrix measure for every complex parameter in the printed range. Determinants apply to the separate spectral powers. |
| p. 2, normalisation range for (4) | [`MatrixBougerol.HuaPickrellMatrix.integrable_matrixWeight` and `MatrixBougerol.HuaPickrellMatrix.matrixMeasure_univ`](MatrixBougerol/HuaPickrellMatrixMeasure.lean) | **Partial** if the range sentence is read as a sharp iff. Positive finite normaliser is proved throughout the open range. Divergence at or below the boundary for positive dimension has no endpoint here. |
| p. 2, (5), increasing Weyl chamber and radial law | [`MatrixBougerol.HuaPickrellOrdered.orderedMeasure`](MatrixBougerol/HuaPickrellOrderedMeasure.lean), [`MatrixBougerol.HuaPickrellSpectralTransport.map_matrixMeasure_classStatistic_eq_ordered`](MatrixBougerol/HuaPickrellSpectralTransport.lean), [`MatrixBougerol.HuaPickrellEigenvalueLaw.map_matrixMeasure_ascendingSpectrum`](MatrixBougerol/HuaPickrellEigenvalueLaw.lean) | **Equivalent.** The static normalised weak-chamber density and class-statistic transport use the actual increasing Hermitian eigenvalues in the pushforward. |
| pp. 3–4, `M^(ν)` and its adjoint SDE, start `I` | [`MatrixBougerol.WNaturalVariationConstructionMatrices.exists_W_natural_source_matrices`](MatrixBougerol/WNaturalVariationConstructionMatrices.lean); [`MatrixBougerol.MatrixMultiplicativeUniqueness.matrix_multiplicative_pathwise_unique`](MatrixBougerol/MatrixMultiplicativeUniqueness.lean); [`MatrixBougerol.MatrixProcessAdjoint.matrix_adjoint_sde`](MatrixBougerol/MatrixProcessAdjoint.lean) | **Equivalent.** Actual canonical Itô equations in real coordinates. Right noise, real drift, all finite times and uniqueness up to indistinguishability. Adjoint equation follows by the checked coordinatewise adjoint adapter. |
| p. 3, complex Brownian `W, B, Γ`, `B^(μ)`, symmetrisation and variance | [`MatrixBougerol.IndependentComplexBrownian.quadratic_mean_square_tendsto` and `MatrixBougerol.IndependentComplexBrownian.conjugate_quadratic_mean_square_tendsto`](MatrixBougerol/IndependentComplexBrownian.lean), [`MatrixBougerol.HermitianForcingIntegral.sourceForcingIntegral`](MatrixBougerol/HermitianForcingIntegral.lean), [`MatrixBougerol.MultiplicativeDriverIndependence.multiplicative_indep_additive_driver`](MatrixBougerol/MultiplicativeDriverIndependence.lean) | **Equivalent.** Given measurable independent standard real Brownian coordinates, a complex entry has real and imaginary variance `t`. The tagged path family supplies independent additive and multiplicative matrices. Real drift is added as a time integral. |
| p. 3, (6), literal matrix SDE and well-posedness | [`MatrixBougerol.Equation6L2Construction.exists_equation6_l2_solution_natural`](MatrixBougerol/Equation6L2Construction.lean), [`MatrixBougerol.Equation6LocalUniqueness.natural_equation6_pathwise_unique` and `MatrixBougerol.Equation6LocalUniqueness.equation6_pathwise_unique`](MatrixBougerol/Equation6LocalUniqueness.lean) | **Equivalent.** Arbitrary complex `s`, deterministic Hermitian start, positive square root, actual strong adapted solution and uniqueness in the continuous canonical class with no moment premise. The generic filtration comparison uses the Brownian vector's joint increment conditions. |
| p. 3, Theorem 1.1, (7) | [`MatrixBougerol.Theorem11.matrix_bougerol_infinite_time_law`](MatrixBougerol/Theorem11.lean) | **Faithful.** For `N ≥ 1` and `Re(s) > −1/2`, the actual finite integrals converge almost surely as real time tends to infinity, and the limit has (4). |
| p. 4, Remark 1.2, inverse Wishart comparison | [`MatrixBougerol.RowNormDecayIntegrability.integrableOn_mul_conjTranspose_of_exponential_decay`](MatrixBougerol/RowNormDecayIntegrability.lean) | **Partial.** Ordinary Gram integral integrability follows from the proved envelope in the subcritical growth range. No inverse-Wishart identification. The substitution of Hermitian drifted noise is the actual forcing integral in (7). |
| p. 4, Theorem 1.3, (8) | [`MatrixBougerol.Theorem13.matrix_bougerol_identity`](MatrixBougerol/Theorem13.lean); [`MatrixBougerol.FiniteTimeBougerolConstruction.exists_finite_time_bougerol_identity`](MatrixBougerol/FiniteTimeBougerolConstruction.lean) | **Faithful.** For arbitrary complex `s`, zero start, each fixed `T ≥ 0`, with a single multiplicative witness for all `T`. Time zero extends the printed `T > 0`. This is a marginal identity. |
| p. 4, determinant SDE and exponential | [`MatrixBougerol.MatrixDetDifferential.detDifferential_apply_of_isUnit`](MatrixBougerol/MatrixDetDifferential.lean), [`MatrixBougerol.MatrixLogDetDifferential.logarithmicDifferential_apply`](MatrixBougerol/MatrixLogDetDifferential.lean) | **Partial.** Deterministic derivatives, with invertibility where needed. The stochastic determinant equation and the exponential identity are missing. |
| p. 4, simultaneous invertibility and the inverse / inverse-adjoint equations | [`MatrixBougerol.WNaturalVariationConstructionMatrices.exists_W_natural_source_matrices`](MatrixBougerol/WNaturalVariationConstructionMatrices.lean), [`MatrixBougerol.MultiplicativeRowEnergy.natural_multiplicative_isUnit`](MatrixBougerol/MultiplicativeRowEnergySource.lean) | **Equivalent.** Constructs the inverse alongside the forward solution, identifies it on one almost sure event for all times, and proves the actual ordered left/right noise equations. |
| p. 5, Lemma 2.1 | [`MatrixBougerol.MultiplicativeReversalLaw.exists_multiplicative_reversal`](MatrixBougerol/MultiplicativeReversalLaw.lean), [`MatrixBougerol.MultiplicativeReversalIto.source_multiplicative_reverse_sde`](MatrixBougerol/MultiplicativeReversalItoSource.lean) | **Equivalent.** Fixed deterministic `T ≥ 0`. Prefix of `M_T⁻¹ M_(T−u)` obeys the reverse-driven equation and has the joint finite-horizon evaluation law of the negative-drift solution. |
| p. 5, Lemma 2.2 | [`MatrixBougerol.MultiplicativeRowEnergy.natural_multiplicative_operatorNorm_log_rate`](MatrixBougerol/MultiplicativeRowEnergySource.lean), [`MatrixBougerol.MultiplicativeRowEnergy.natural_multiplicative_squaredSingularValue_log_rate`](MatrixBougerol/MultiplicativeSingularValueRate.lean) | **Equivalent.** The original exact almost-sure operator-norm rate is `(N−1)/2−ν` for every real drift parameter. The singular-value adapter gives the literal squared-singular-value formulation with exact rate `N−1−2ν`. The arbitrary-norm conclusion follows mathematically by finite-dimensional norm equivalence; there is no separate Lean theorem quantified over alternative norm instances. |
| p. 5, Proposition 2.3, (9) | [`MatrixBougerol.UniqueNaturalVariation.exists_unique_natural_normalized_variation_solution`](MatrixBougerol/UniqueNaturalVariation.lean) | **Equivalent.** The literal formula with `M⁻¹, M⁻†` is constructed for each deterministic Hermitian `X₀`, with an actual normalised `Γ`, a `Γ`-natural version indistinguishable from the formula and uniqueness. |
| p. 5, Proposition 2.4, unique invariant probability | [`MatrixBougerol.Equation6TransitionKernel.exists_equation6_transition_kernels`](MatrixBougerol/Equation6TransitionKernel.lean), [`MatrixBougerol.HuaPickrellKernelInvariance.actual_equation6_kernels_invariant`](MatrixBougerol/HuaPickrellKernelInvariance.lean), [`MatrixBougerol.Equation6InvariantIdentification.exists_source_kernels_identifying_invariant_probabilities`](MatrixBougerol/Equation6InvariantIdentification.lean) | **Equivalent in combination.** Actual transition laws, all-real-time invariance and identification of any probability invariant at the integers with the same limit. The invariance leaf is **conditional** on the actual family and its kernels, all supplied by the checked construction. These results apply to the same solution family and kernels; the combined statement has historical exact-type application evidence. |
| pp. 5–6, finite integral reversal, (10) and improper integral convergence | [`MatrixBougerol.SourceForcingReversal.variation_terminal_reversal`](MatrixBougerol/SourceForcingReversal.lean), [`MatrixBougerol.MatrixForcingInfiniteLimit.native_source_forcing_integral_converges`](MatrixBougerol/MatrixForcingInfiniteLimit.lean) | **Equivalent.** Actual Itô and ordinary terms treated separately. Reversal uses both drivers and preserves ordinary drift sign. Infinite-time limit is over all real horizons on one almost sure event. |
| p. 6, convergence in law for each Hermitian start | [`MatrixBougerol.GeneralInitialBougerolLawSource.exists_common_all_start_limit_law`](MatrixBougerol/GeneralInitialBougerolLawSource.lean) | **Faithful.** Every fixed deterministic start and actual solution has the same weak limit. Two probability spaces are allowed. No asserted pathwise convergence of the diffusion or uniformity over starting states. |
| pp. 7–8, matrix Itô covariance, normalisation and Brownian Lévy step | [`MatrixBougerol.GammaBrownian.naturalGammaBrownian_family`](MatrixBougerol/GammaBrownian.lean), [`MatrixBougerol.UniqueNaturalVariation.exists_unique_natural_normalized_variation_solution`](MatrixBougerol/UniqueNaturalVariation.lean) | **Equivalent.** Mixed `W/B` terms cancel and the conjugated same-driver term supplies the trace correction. The normalised real coordinates have the Brownian law and joint independence. |
| p. 8, unitary equivariance of dynamics | [`MatrixBougerol.HuaPickrellMatrix.map_matrixMeasure_conjugate`](MatrixBougerol/HuaPickrellUnitaryInvariance.lean) and matrix coefficient identities | **Partial.** Static law invariance is checked. No named conjugation equivariance of the actual transition family was found. |
| pp. 8–9, tracked eigenvalue diffusion of (6), degenerate starts, noncollision and radial transition kernel | [`MatrixBougerol.ScalarGreen.scalar_green`](MatrixBougerol/ScalarGreen.lean) and static transport | **Missing** for the stochastic assertions. The matrix invariance argument uses a different route. The printed kernel ratio requires correction independently of the Lean result. |
| p. 9, scalar reversible generator and ellipticity alternative | [`MatrixBougerol.ScalarGreen.scalar_generator_symmetry`](MatrixBougerol/ScalarGreen.lean), [`MatrixBougerol.HuaPickrellEllipticity.source_noise_uniform_hs_ellipticity`](MatrixBougerol/HuaPickrellEllipticity.lean) | **Partial.** Exact scalar Green symmetry for compact tests and uniform coefficient ellipticity. No scalar semigroup reversibility, hypoelliptic fundamental solution, or uniqueness deduced from ellipticity here. |
| p. 10, Gram matrix square-root SDE, interacting singular-value/log-gap diffusions and comparison | [`MatrixBougerol.MultiplicativeRowEnergy.multiplicative_row_energy_sde`](MatrixBougerol/MultiplicativeRowEnergy.lean) plus exact norm rate | **Missing** for the displayed stochastic matrix/spectral sequence. Row-energy Itô and martingale strong law replace it and accommodate repeated eigenvalues at `I`. |
| Project forward-equation addendum | [`MatrixBougerol.Equation6ForwardEquation.exists_equation6_forward_kernels`](MatrixBougerol/Equation6ForwardEquation.lean) | **Faithful to its documented scope.** Actual compact `C²` test forward law for arbitrary initial probability, with no moments. This is project-added and supplies no general forward-equation uniqueness claim. |


## Definitions and normalisations

A complex Brownian entry is the sum of a standard real Brownian coordinate
and $i$ times an independent one. Each real coordinate has variance $t$.
Different tagged coordinates are independent as entire paths. The natural
filtration and its future-increment independence are constructed from this
input; cross-variations are proved rather than inferred from scalar variance.
The multiplicative equation has right-noise coefficient $1/\sqrt2$ and real
drift $\nu$. The processes used in the identities have drift $-\nu$, with
$\nu=\mathrm{Re}(s)+N/2$ and $\mu=\sqrt2\,\mathrm{Im}(s)$.

Equation (6) uses the positive Hermitian root
$\sqrt{(I+X^2)/2}$ and drift
$(-N-2\mathrm{Re}(s))X+2\mathrm{Im}(s)I+\mathrm{tr}(X)I$.
[SDECoefficients.lean](MatrixBougerol/SDECoefficients.lean) proves the
agreement between the analytic Gram extension and this formula on Hermitian
states. All daggers mean conjugate transpose.

The forcing term uses the actual local Itô integrals of
$M(dB+dB^\dagger)M^\dagger/\sqrt2$ and the ordinary term
$\sqrt2\mu\int MM^\dagger\,dt$. Both Brownian factors in the printed
symmetrisation carry the same drift. See
[HermitianForcingIntegral.lean](MatrixBougerol/HermitianForcingIntegral.lean).

The Hua–Pickrell matrix law is defined before the stochastic limit, using
independent-entry Lebesgue measure on self-adjoint matrices: real diagonal
coordinates and real and imaginary off-diagonal coordinates. Its spectral
scalar weight is
$(1+x^2)^{-\mathrm{Re}(s)-N}\exp(2\mathrm{Im}(s)\arctan x)$.
The normaliser is positive and finite for the stated strict range. The
ordered eigenvalue law contains the squared Vandermonde and the increasing
chamber factor. The actual ascending spectrum reverses Mathlib's decreasing
`eigenvalues₀`; multiplicities are retained. Determinant powers are interpreted
factor by factor through spectral functional calculus, as explained in
[CORRECTIONS.md](CORRECTIONS.md).

## Probability and convergence scope

Theorem 1.3 constructs its solution on a second prescribed Brownian model,
proves equality in law at each fixed time, and gives same-driver uniqueness
up to indistinguishability in the continuous adapted canonical-local class.
It asserts marginal laws, rather than equality of process laws. Its finite
index type also permits the empty matrix, and time zero extends the paper's
positive-time range.

Theorem 1.1 requires positive dimension and $\mathrm{Re}(s)>-1/2$.
The finite integrals converge almost surely on one event for all real
nonnegative horizons, with a measurable Hermitian limit. The Hermitian
projection in the law statement is the identity on this limit. The
independently defined entry-density is the limiting law. There is no
infinite-time expectation-integrability premise or assumed stationarity.

The diffusion itself converges weakly from each deterministic start. Its
sample paths are not asserted to converge. Matrix Green balance and backward
tests prove invariance at every real time. Integrating the common weak limit
against any invariant probability and applying bounded convergence proves
uniqueness. Invariance alone would not identify the law of the improper
integral without this limiting argument.

The logarithmic growth endpoint uses the L² operator norm and gives rate
$(N-1)/2-\nu$. The squared largest singular value has rate $N-1-2\nu$.
For a different fixed matrix norm, finite-dimensional equivalence bounds its
logarithm by the operator-norm logarithm plus fixed constants, which disappear
after division by time. This last arbitrary-norm implication is mathematical
explanation, not an additional exported theorem.

## Comparator coverage and trust

[Challenge.lean](comparators/Challenge.lean) and
[Solution.lean](comparators/Solution.lean) pair the two main results.
[statements.json](verification/statements.json) records their complete
signatures. [StatementImports.lean](comparators/StatementImports.lean)
imports the equation (6) canonical noise, independent matrix measure and
natural-filtration transfer definitions. Their transitive closure includes
lower-level proofs co-located with these definitions. It excludes both main
theorems and the main source-construction and limiting-law modules.

The small `increment_indep` adapter proves the same natural-filtration
independence property. `projectedState` is definitionally the original
Hermitian projection. The solution applies the unchanged production exports.
There are no definition placeholders. Comparator coverage is the two main
theorems; it does not independently challenge every supporting result in the
table. Missing auxiliary results do not become formalised claims merely by
being cited in the paper or included in this document.
