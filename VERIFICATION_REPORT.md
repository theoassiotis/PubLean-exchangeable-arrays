# Verification report

## Current snapshot

The preparation checks validated executable-token preservation, complete
import closure, companion paths and fixed public dependency revisions.
They also checked inventory, SHA-256 hashes, statement ledger, placeholder
placement, documentation links, shell syntax and package contents.

The content contracts are [source.json](verification/source.json) and
[lean-sources.json](verification/lean-sources.json). The complete inventory is
[files.sha256](verification/files.sha256).

## Cloud compilation, 10 December 2026

The uploaded source commit
`903cb7e0ea835679b2d2a48215767cb003ab63f2` was cloned into a separate
Linux build directory. Every tracked file was byte-identical to that commit.
The project and all bundled companions initially had no build artifacts.
The nine pinned public dependencies, including Mathlib, used separately
copied source and compilation caches; their Git revisions and tracked-source
cleanliness were checked. No private companion artifacts were reused.
Lean 4.35.0 (commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`)
and Lake 5.0.0-src+eb6cafb were used with two logical CPUs and
`LEAN_NUM_THREADS=2`. Public dependencies were not rebuilt from scratch.

| Check | Observed outcome |
| --- | --- |
| `lake build` | Completed successfully, 5,977 jobs |
| Project mathematical modules | All 154 compiled from source |
| Required bundled companion modules | 1,579 compiled from source across 12 packages |
| Separate build of both comparator solution modules | Exit 0 |
| `lake env lean verification/Check.lean` | Exit 0; exactly 26 configured results |
| Transitive axiom policy | Only `propext`, `Classical.choice`, `Quot.sound` |
| Lightweight source, inventory and dependency checks | Exit 0 |
| Cached default-build confirmation | Exit 0 |
| Tracked source and dependency-pin preservation | Passed |
| Lean search paths | Confined to the build clone and the pinned toolchain |

The source compilation ran from 12:45:08 to approximately 13:49:20 UTC
(about 64 minutes). It produced linter warnings, module-system compatibility
warnings and tactic advice. No source or build-configuration repair was
needed. The initial launcher returned 1 after reporting `build exit 0`;
the compilation log records success, and a separate cached default build
confirmed exit 0. This launcher status is retained in the machine-readable
record rather than counted as a failed Lean compilation.

The [module outcomes](verification/evidence/clean-build-2026-12-10.log),
[exact declarations and axiom output](verification/evidence/clean-build-axioms-2026-12-10.log),
[statuses](verification/evidence/clean-build-status-2026-12-10.tsv) and
[source/environment record](verification/evidence/clean-build-source-2026-12-10.json)
record this run. The module log selects all Built-module outcome lines and
the final result, omitting warning bodies; the full log's SHA-256 and the
excerpt hash are recorded. The axiom consumer output is unedited.

This run checks compilation and the selected transitive axiom closures.
It does not constitute a new statement audit or comparator execution.
No standalone proof export or independent kernel checker was rerun.
No GitHub Actions workflow was created or run.
[VERIFICATION.md](VERIFICATION.md) describes the reproducible commands.
The mathematical source and dependency pins remain unchanged; the subsequent
report commit changes documentation, evidence and the file inventory only.

## Historical evidence, 6 December 2026

| Check | Recorded outcome |
| --- | --- |
| Array comparator | Accepted all 11 targets, exit 0 |
| Analytic comparator | Accepted all 15 targets, exit 0 |
| Lean default and paranoid kernels | Both accepted each suite |
| Lean4Lean, Nanoda, Con-Leche and Con-Ron | Each accepted both suites |
| Ordinary project build | Exit 0 |
| Separate solution build and axiom consumer | Exit 0, exactly 26 results |
| Axiom policy | Only propext, Classical.choice, Quot.sound |
| Dependency pins | All 21 original package pins checked before and after |

These results cover the selected statements and transitive proof closures of that run.
Packaged mathematical files preserve their executable tokens. Comparator JSON
is byte-identical. Companion transport now uses local vendor paths, and the
comparator source directory is configured explicitly. The historical results
supply evidence for the preserved mathematics. The Cloud compilation above now checks the packaged dependency arrangement;
the comparator itself has not been rerun in that arrangement.

The first historical sandbox launcher failed during UID-map setup inside an
outer wrapper. A later stock comparator attempt exited 1 because the image
lacked /run/user. The private mount adapter resolved that issue. A preflight
also stopped when copied companion Git metadata was shared. The recorded
verification succeeded after that metadata was made independent. These
preliminary launcher outcomes are not acceptance results.

## Evidence copies

[Verdicts](verification/evidence/verdicts.log),
[axioms](verification/evidence/solution-axioms.log), and
[statuses](verification/evidence/status.tsv) retain the historical results.
The verdict file was already an excerpt selecting build, export and kernel
outcomes from larger logs. The environment copy omits two development revision
lines. The axiom copy omits its temporary consumer pathname.
[Archival hashes](verification/evidence/archival-hashes.json) record the
original and public-copy hashes with descriptions of edits.
[Source binding](verification/evidence/source-binding.json) records the
mathematical source identity and its limitations.
