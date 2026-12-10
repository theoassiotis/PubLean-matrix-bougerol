# Source and dependency notices

The main library and bundled `laguerrePilot` and `cauchyMoments` companion
source are included under Apache License 2.0. The standard licence is in
[LICENSE](LICENSE) and in each companion directory. Documentation-only
comment changes were made for this distribution; executable Lean tokens,
namespace names and proof bodies are preserved. No source copyright or
licence header in the bundled Lean files was removed.

The lexical source-check utility `verification/lean_lex.py` is adapted from
the Apache-2.0 [Ehrhart release package](https://github.com/theoassiotis/PubLean-Ehrhart-poly/tree/03fed9a7d6ff6f15e8870688104dfcc7b9973e9c).
The package layout follows that distribution. Its mathematics and verification
results are not used here.

Public dependencies and Lean are external pinned inputs. Their source is not
redistributed here; their own licences and notices remain in the corresponding
checkouts. Licence copies are retained under `vendor/dependency-licenses/`.
These notices do not relicense external dependencies. Mathlib, Batteries,
Aesop, Qq, ImportGraph, LeanSearchClient, Plausible, ProofWidgets and Cli are
identified by exact revision in [DEPENDENCIES.md](DEPENDENCIES.md).

The cited manuscripts are not included and their text and figures are not
licensed by this source-code licence. Mathematical names and paper references
in the source identify the statements and constructions they describe.
