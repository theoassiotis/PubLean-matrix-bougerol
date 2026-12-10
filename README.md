# Matrix Bougerol identity and Hua–Pickrell measures

Lean 4 formalisation of the two main results of *A matrix Bougerol identity
and the Hua–Pickrell measures*, [arXiv:1707.09915v2](https://arxiv.org/abs/1707.09915v2)
(16 September 2017).

- **Theorem 1.3:** the zero-start Hermitian diffusion (6) has, at each fixed
  nonnegative time, the law of the matrix Bougerol forcing integral (8), for
  every complex parameter. The construction includes strong existence and
  uniqueness up to indistinguishability for the prescribed Brownian driver.
- **Theorem 1.1:** in positive dimension and for $\mathrm{Re}(s)>-1/2$,
  that improper matrix integral converges almost surely over all real time
  horizons and its limit has the independently normalised Hua–Pickrell
  density (4).

The production exports are
`MatrixBougerol.Theorem13.matrix_bougerol_identity` and
`MatrixBougerol.Theorem11.matrix_bougerol_infinite_time_law`.
The root module is [MatrixBougerol.lean](MatrixBougerol.lean).

[Correspondence and scope](CORRESPONDENCE.md) ·
[Corrections and alternative proofs](CORRECTIONS.md) ·
[Verification instructions](VERIFICATION.md) ·
[Verification report](VERIFICATION_REPORT.md)

The proof constructs canonical stochastic integrals and matrix solutions from
independent standard real Brownian coordinate paths. Hua–Pickrell invariance
is established directly on matrices; the spectral diffusion proof in the
paper is outside the formalised scope. The two main exports have no assumed
literature theorem, solution, stationarity or limiting-law hypothesis.

## Build and checks

Install the toolchain in `lean-toolchain` using Elan. Python 3.11 or later is
needed for the source checks. From this directory:

```sh
lake exe cache get $(cat verification/cache-roots.txt)
lake build
python3 verification/check.py
bash scripts/verify.sh
```

The first command obtains caches for the pinned public modules listed in
`verification/cache-roots.txt`, covering the production and solution import
closures. Omitting the module list requests the full Mathlib cache. Both companion libraries
are included as source in `vendor/`; no private repository access is needed.
Lean is pinned to **4.35.0** and all public dependency revisions are fixed.
See [DEPENDENCIES.md](DEPENDENCIES.md).

Comparator checks require Linux and Bubblewrap with functioning user
namespaces. Using the same toolchain:

```sh
bash scripts/verify-comparator.sh standard
bash scripts/verify-comparator.sh independent
```

The independent mode also uses Lean4Lean bundled with this toolchain.
The only intentional proof placeholders are the two comparator challenges;
production proofs and comparator solutions have none. The scripts above
perform builds and proof checks; the Python source check alone is lightweight.
Historical acceptance and the checks completed for this source package are
reported separately in [VERIFICATION_REPORT.md](VERIFICATION_REPORT.md).

## Licence and citation

The release source is licensed under [Apache License 2.0](LICENSE), including
the bundled companion source. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)
for dependency licences and [CITATION.cff](CITATION.cff) for citation metadata.
The mathematical paper is cited rather than redistributed.
