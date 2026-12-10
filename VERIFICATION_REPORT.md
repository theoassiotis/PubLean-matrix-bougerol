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

## Clean Cloud build — 10 December 2026

Tested source commit: `a65acaf18f386a3efc8f02426d15578d314e39a7`.
The source came from a fresh isolated Git checkout with no project or bundled
companion build artifacts. Public dependencies were fetched at the exact
locked revisions. Both companion packages were read from their bundled source;
no private companion checkout or compiled development output was needed.
The effective package search paths were confined to this checkout and the
selected Lean toolchain.

The environment was Debian GNU/Linux 13 (trixie), Linux x86_64, using
`leanprover/lean4:v4.35.0`, compiler
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, and the unchanged public dependency
pins. Compilation used three CPUs within a four-core quota and a 16 GiB memory
limit. [Structured evidence](verification/evidence/clean-build-2026-12-10.json)
and [build/check output](verification/evidence/clean-build-2026-12-10.log)
record the inputs, outcomes and exit statuses.

| Command or phase | Result | Scope |
|---|---|---|
| Public cache fetch using `verification/cache-roots.txt` | Exit 0 | 217 public module roots covering the production and solution imports |
| `lake build` | Exit 0; 4,485 jobs | Full production root; all 297 project modules compiled freshly |
| `lake build Solution` | Exit 0; 4,430 jobs | Solution and statement-import adapters |
| Public dependency revision/source checks | Exit 0 | Exact materialised public pins and tracked source state |
| `lake env lean verification/Check.lean` | Exit 0 | Literal applications of both complete main types and four recursive axiom reports |
| Source, statement, inventory, link and axiom-policy checks | Exit 0 | All 844 Lean source contracts; only the two designated challenge placeholders; required axiom reports use the three permitted foundational axioms |
| `bash scripts/verify.sh` overall | Exit 0 | All phases above |

Before the successful cache fetch, the unrestricted `lake exe cache get`
was interrupted with exit 130 to avoid downloading all of Mathlib within the
available disk budget. A root-module cache probe exited 0 but found its artifact
unavailable and did not supply the required dependency closure. The successful
fetch passed the public module list directly as arguments. The README now
provides that equivalent bounded-cache command. These setup attempts are not
reported as successful proof checks.

All required bundled companion modules compiled from source. The ordinary
root build does not claim compilation of unused companion-library entry points
or of the intentional challenge target. The statement file was compiled and
the four axiom reports accepted; no new comparator, Lean4Lean or standalone
export/kernel replay was run. The earlier comparator and replay results above
remain historical evidence, with their original qualifications and bytes.
No hosted verification run is claimed.

## Source preservation and reproduction

The mathematical source identifier is unchanged. All 844 Lean files have the
same bytes as the tested source commit. Toolchain, dependency locks, Lake
settings and comparator files are unchanged. The complete copied-source token
contracts continue to match the historical source binding. Subsequent updates
add the cache-root list and factual build evidence and revise the build
instructions, report and file inventory; they do not change Lean source.
The README retains its link to this report.

The successful build establishes compilation and acceptance of the literal
main-type applications in this configuration. It is not a new mathematical
comparison with the paper or an independent kernel-checking result.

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
