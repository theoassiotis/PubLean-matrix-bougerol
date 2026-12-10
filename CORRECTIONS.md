# Corrections, interpretations and alternative proofs

Locations refer to arXiv:1707.09915v2. Neither main theorem statement is
changed. The entries distinguish printed proof issues from conventions and
from limitations of the formalised scope.

## MB-C01 — Dagger convention (p. 3)

**Printed issue.** The prose describes the dagger as complex conjugation.
**Formulation.** It denotes conjugate transpose. Entrywise conjugation would
not produce the stated Hermitian sandwiches or adjoint product equations.
**Justification and implementation.** Matrix products, adjoint SDEs and
Hermitian covariance use `Matrix.conjTranspose`, including
`MatrixBougerol.MatrixProcessAdjoint.matrix_adjoint_sde` in
[MatrixProcessAdjoint.lean](MatrixBougerol/MatrixProcessAdjoint.lean).
**Effect.** Fixes the operation used throughout both identities.

## MB-C02 — Determinant powers (p. 2, equation (4))

**Interpretation issue.** A principal complex power of the entire determinant
can differ from the product of the eigenvalue powers when the sum of the
individual arguments crosses a branch cut.
**Formulation.** Take determinants of the separately defined spectral powers
of $I+iX$ and $I-iX$, with each eigenvalue using its individual principal
argument. **Justification.** Each individual argument is in
$(-\pi/2,\pi/2)$; the product is exactly the positive weight in equation (5).
`MatrixBougerol.HuaPickrellMatrix.det_complex_powers_eq_matrixWeight`
in [HuaPickrellComplexPowers.lean](MatrixBougerol/HuaPickrellComplexPowers.lean)
proves this equality. **Effect.** Specifies the density for complex parameters;
it does not impose a real-parameter restriction.

## MB-C03 — Adjoint and conjugation in the covariance calculation (pp. 7–8)

**Printed issue.** In the calculation for Proposition 2.3, the second
square-root noise factor needs the adjoint of the rotated differential.
The second factor of the sesquilinear Brownian covariance also requires
complex conjugation. **Formulation.** Use the adjoint noise and $dB\,d\bar B$.
**Justification and implementation.** The real-coordinate mixed covariance
calculation and the symmetrised square-root coefficient give the required
Hermitian matrix covariance; see
[GammaBrownian.lean](MatrixBougerol/GammaBrownian.lean) and
[UniqueNaturalVariation.lean](MatrixBougerol/UniqueNaturalVariation.lean).
**Effect.** Corrects intermediate proof displays. Equations (6) and (9) and
the main identities retain their printed mathematical statements.

## MB-C04 — Radial transition-kernel ratio (pp. 8–9)

**Printed issue.** The Karlin–McGregor transform displays
$\Delta(x)/\Delta(y)$. **Formulation.** The positive-repulsion Doob transform
has $\Delta(y)/\Delta(x)$, using $h(y)/h(x)$ with $h=\Delta$.
**Justification.** For $L=\sum_i a_i\partial_{ii}+\sum_i b_i\partial_i$, the $h$-transform
adds $2a_i\partial_i\log h$ to the $i$th drift, equivalently the covariance
matrix times $\nabla\log h$. The reciprocal ratio reverses that contribution. The cited diffusion source,
[arXiv:1703.01813v3, §4](https://arxiv.org/abs/1703.01813v3), gives the
latter orientation. Its compared PDF SHA-256 is
`70a2871a3ecdb9afe0af0a50f151ef4e01b6fd9e27b5c5214a81099b4912c5dc`.
**Alternative proof and effect.** No spectral transition kernel is imported
here. [HuaPickrellKernelInvariance.lean](MatrixBougerol/HuaPickrellKernelInvariance.lean)
proves matrix invariance from Green balance and backward tests;
[Equation6InvariantIdentification.lean](MatrixBougerol/Equation6InvariantIdentification.lean)
identifies invariant probabilities by the common weak limit. Unitary
equivariance alone would not establish angular uniqueness. Proposition 2.4
and both main statements are preserved.

## MB-C05 — Reverse-time proof factors and filtration (p. 9)

**Printed issue.** The finite-interval expansion in the proof of Lemma 2.1
omits $1/\sqrt2$. With reverse driver $W(T-u)-W(T)$, the forward-integral
minus sign cancels the reversal minus sign. Absolute forward levels cannot
be substituted for the centred reverse-increment filtration.
**Formulation.** Retain the coefficient $1/\sqrt2$ with positive reverse-noise
sign and the actual reverse increment filtration.
**Justification and implementation.** Reflected mesh sums, vanishing
unconjugated complex covariation and relative measurable null augmentation
establish the reverse SDE in
[MultiplicativeReversalItoSource.lean](MatrixBougerol/MultiplicativeReversalItoSource.lean)
and [MultiplicativeReversalLaw.lean](MatrixBougerol/MultiplicativeReversalLaw.lean).
**Effect.** Lemma 2.1 and Theorem 1.3 retain their printed statements.

## MB-A01 — Exact growth rate by row energies (p. 10, Lemma 2.2)

**Printed proof issue.** The final comparison supplies a limsup bound by
itself, rather than existence of the limit written there.
**Alternative proof.** Actual row-energy Itô equations and a martingale
strong law yield the exact operator-norm limit, then the squared-singular-value
rate. See [MultiplicativeRowEnergySource.lean](MatrixBougerol/MultiplicativeRowEnergySource.lean)
and [MultiplicativeSingularValueRate.lean](MatrixBougerol/MultiplicativeSingularValueRate.lean).
**Effect.** Establishes the stated decay without the paper's interacting
spectral diffusion construction. An arbitrary-norm exported corollary is
outside the current Lean interface.

## MB-S01 — Auxiliary results outside the formalised scope

The stochastic determinant exponential, inverse-Wishart identification in
Remark 1.2, necessity of the strict normalisability boundary, dynamic spectral
noncollision and radial kernels, scalar background identities (1)–(3), and
the paper's spectral proof of Lemma 2.2 are not formalised here. Some have
partial ingredients listed in [CORRESPONDENCE.md](CORRESPONDENCE.md).
These are scope limitations, rather than changes to either main theorem.

## MB-N01 — Equation (8) is retained

The PDF places the drift superscript on both Brownian terms and uses the
negative-drift multiplicative process on both sides of the sandwich.
No correction to equation (8) is made. The formalised result additionally
includes time zero. A separate forward-equation result in the library is
an implementation addendum; the paper has no appendix.
