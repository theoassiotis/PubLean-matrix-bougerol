# Verification report

This package targets arXiv:1707.09915v2 and Lean 4.35.0. Its mathematical
source content identifier is recorded in [source.json](verification/source.json).
The exact main signatures and trusted imports are in
[statements.json](verification/statements.json).

## Historical proof checks

The following checks completed on the source implementation before packaging.
They apply to the preserved mathematical content with the historical Git
companion arrangement and singular `comparator/` directory, rather than to a
fresh build of this packaged layout.

| Check | Recorded outcome | Scope |
|---|---|---|
| Ordinary project build | Passed, 4,485 jobs | Full production root |
| Production recursive axiom audit | Passed | 1,889 public declarations, including both main results; only `propext`, `Classical.choice`, `Quot.sound` |
| Ordinary module kernel replay | Passed | 297 project modules, 2,729 local constants including private helpers |
| Malformed-proof mutation | Valid proof accepted; malformed proof rejected | Historical kernel-replay check |
| Sandboxed comparator, standard mode | Accepted, exit 0 | Two main solution statements, imported meanings, recursive axiom closure and Lean export kernel |
| Sandboxed comparator, independent mode | Accepted, exit 0 | Both statements; Lean default kernel and Lean4Lean; 71,915 declarations checked by Lean4Lean |
| Explicit solution `#print axioms` | Passed | Both solution exports use exactly the three permitted foundational axioms |

Suitable historical excerpts are in [verification/evidence](verification/evidence/historical-source-contract.json).
`production-axioms.log` is a byte-identical copy. The build, module replay and
comparator files contain unchanged terminal excerpts; preceding build progress,
host paths and development material are excluded. Original raw evidence is
not overwritten. The source-contract file associates the historical source
hashes with the packaged executable-token hashes for every copied Lean file.
It is an identity ledger, not a new checker result or a proof certificate.

The definitive comparator runs used Linux, rootless Docker, Bubblewrap 0.12.0
and Lean's supported sandbox. Earlier native Bubblewrap setup failed to write
its UID map (exit 1). Initial container launchers also failed through mount
access or namespace/proc setup. Those attempts received no passing verification
verdict. Subsequent correctly configured sandboxed runs produced the acceptance
above. The retained Dockerfile gives the pinned base image; operating-system
package versions fetched by it are not independently locked.

## Checks performed for this package

The preparation checks compare all 843 copied Lean files, including both
companion libraries and the three comparator modules, against fixed source
objects. Lexical comparison preserves strings, quoted identifiers and nested
comments and finds identical executable token streams. Mathematical comments
and scope qualifications are retained while process commentary is removed.
The additional `verification/Check.lean` contains literal applications of the
two main solution types and four axiom probes; it is a new checking file.

The lightweight checks validate source inventory and hashes, local import
completeness, public dependency pins, bundled companion configuration,
statement contracts, paired challenge/solution types, the two designated
challenge placeholders, documentation links and excluded private content.
Python syntax checks and shell syntax checks also pass. Detailed preparation
records and source mappings are outside the distributable archive.

**No fresh clean build, comparator run or standalone kernel replay of the
packaged snapshot has been performed.** The companion dependencies are now
bundled paths and the comparator source directory has been relocated. Neither
configuration change alters executable mathematical content, but historical
acceptance does not by itself certify this new build arrangement. The shipped
reproduction scripts and `verification/Check.lean` have received source and
syntax checks only. No hosted verification run is claimed.

## Mathematical coverage

The two main theorem statements retain the paper's hypotheses and probability
scope, with the extensions noted in [CORRESPONDENCE.md](CORRESPONDENCE.md).
The main results assume actual Brownian model data and no unproved external
mathematical proposition. A standard axiom list does not replace scrutiny of
definitions or hypotheses. Comparator's trust surface includes the three
project definition imports and their transitive helpers, as explicitly listed
in the statement ledger.

[CORRECTIONS.md](CORRECTIONS.md) records printed proof issues, branch
interpretations, the direct matrix invariance route and the row-energy growth
proof. The determinant exponential, inverse-Wishart identification, sharp
normalisability converse and dynamic spectral constructions remain outside
the claimed formalised scope.
