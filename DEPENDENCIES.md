# Dependencies

Lean is `leanprover/lean4:v4.35.0`, compiler
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. The TOML Lake configuration
and all public Git dependency revisions are preserved. The complete lockfile
is [lake-manifest.json](lake-manifest.json).

| Public package | Revision |
|---|---|
| `mathlib` | `56a005855ea17e0b0958f73ec801ae140b0a1679` |
| `plausible` | `dfa4f38190d07c37e315953e08b90fe2d95b3c24` |
| `LeanSearchClient` | `d6b4c7be5be75ec4917c873ac50c756dc1436372` |
| `importGraph` | `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93` |
| `proofwidgets` | `df72b022e558978a1c50264cfc4d7fec86fa8e04` |
| `aesop` | `4a174c490d8707121c4a9290800489f105d85e07` |
| `Qq` | `dce0ad79c486cb1fb504af04f953c3466b0c6db8` |
| `batteries` | `66e469188fe07963e5cf666c7d4433f45b8131c5` |
| `Cli` | `c24fe6078c630e89b489bffe59b3e20ac30d12c8` |

## Bundled companion libraries

- [vendor/laguerrePilot](vendor/laguerrePilot/lakefile.toml): the complete
  `LaguerreEvolution`, `LaguerreGeneral` and `LaguerrePilot` source libraries.
  They supply scalar Brownian quadratic variation, predictable Itô L²
  construction and isometry, bounded calculus, localisation and vector
  construction interfaces. Filtration adaptation and future-increment
  independence are explicit at their interfaces. Matrix mixed covariations,
  unbounded matrix SDE construction, reversal and law transport are established
  by the receiving library.
- [vendor/cauchyMoments](vendor/cauchyMoments/lakefile.toml): the complete
  `CauchyMoments` source library. Finite real-parameter generalized Cauchy
  integrability, independent-entry Weyl integration and Hermitian spectral
  coefficients supply the static matrix-law ingredients. The present library
  extends integrability to complex parameters through the bounded positive
  arctangent tilt. No infinite-array law or limit assumption is imported.

Both companion packages require only the same pinned Mathlib, with matching
public transitive locks and the same Lean toolchain. All their local imports
are bundled. Their identities in the package are the executable source hashes
in [lean-sources.json](verification/lean-sources.json), rather than external
Git locations. No additional companion source is needed. The Random entire
functions project is outside the compiled dependency graph.

Source-level lexical checks verify the bundled mathematical content. The
full packaged build, when run, compiles from these sources and public pinned
dependencies without private credentials or prebuilt companion artifacts.
The package contains no toolchain, build cache, Git metadata or dependency
credential. [source.json](verification/source.json) records the public pins
and content identifier.

The bundled comparator is the one supplied by Lean 4.35.0. Its independent
configuration uses the bundled `lean4lean --import` executable. Bubblewrap
and functioning Linux user namespaces are required for its sandbox; no
sandbox-disabling option is used.
