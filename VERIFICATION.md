# Verification

The [verification report](VERIFICATION_REPORT.md) separates historical proof
checks from checks on the packaged snapshot. The executable mathematical
source identifier and exact dependencies are in
[source.json](verification/source.json). Every payload file except the hash
manifest itself is listed in [files.sha256](verification/files.sha256).

## Lightweight checks

With Python 3.11 or later:

```sh
python3 verification/check.py
```

This validates file inventory and hashes, all bundled Lean token contracts,
public pins and companion path configuration, exact challenge signatures,
paired solution statements, isolated proof placeholders and relative Markdown
links. It invokes no Lean build or proof checker. Hashes and source scans
establish identity and policy constraints; they do not establish kernel
acceptance of this packaged configuration.

## Build, statement and axiom checks

Install the pinned Lean toolchain using Elan, then run:

```sh
lake exe cache get $(cat verification/cache-roots.txt)
bash scripts/verify.sh
```

The cache command selects the pinned public imports from
`verification/cache-roots.txt`; it does not obtain compiled companion or
project artifacts. The script builds the ordinary `MatrixBougerol` target and `Solution`, checks
materialised public dependency revisions, compiles the full literal main-type
applications in [Check.lean](verification/Check.lean), and checks recursive
axiom output for both production and both comparator solution exports. Logs
and individual exit statuses are written under `.lake/verification/`.
The only permitted axioms are `propext`, `Classical.choice` and `Quot.sound`.
The proof-hole scan includes every bundled mathematical source file; the two
intentional `Challenge.lean` placeholders are the sole exception.

## Comparator and independent kernel

On Linux, install Bubblewrap and enable unprivileged user namespaces according
to the host's security policy. Confirm the sandbox works, then run:

```sh
bash scripts/verify-comparator.sh standard
bash scripts/verify-comparator.sh independent
```

The script uses the selected pinned toolchain's actual binaries, checks the
Bubblewrap namespace launcher, runs the ordinary verification script, then
runs `lake comparator` with the selected configuration and a 90-minute timeout.
`COMPARATOR_TIMEOUT` can change that timeout. Nonzero and timeout statuses are
preserved in the log and shell exit status. No network or private dependency
credential is required after public dependencies have been obtained.

The configurations use the unchanged module names `Challenge`, `Solution`
and `StatementImports`, with the two `BougerolComparator` theorem names.
The standard configuration invokes Lean's export kernel; the independent
configuration also invokes `lean4lean --import`. Comparator checks statement
agreement, meaning-carrying imported declarations, permitted axioms and kernel
acceptance. An ordinary build or `#print axioms` is not a comparator run.

The default build excludes the challenge target. The original supported
sandbox is retained; the scripts neither disable it nor replace it with a
successful launcher stub. A sandbox setup failure is a failed check, rather
than a mathematical verdict.
