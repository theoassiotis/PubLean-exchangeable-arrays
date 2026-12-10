# Verification report

## Current snapshot

The preparation checks validated executable-token preservation, complete
import closure, companion paths and fixed public dependency revisions.
They also checked inventory, SHA-256 hashes, statement ledger, placeholder
placement, documentation links, shell syntax and package contents.

The content contracts are [source.json](verification/source.json) and
[lean-sources.json](verification/lean-sources.json). The complete inventory is
[files.sha256](verification/files.sha256).

A clean build and comparator execution of the packaged Lake arrangement have
not been performed. [VERIFICATION.md](VERIFICATION.md) gives those commands.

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
supply evidence for the preserved mathematics. A subsequent clean build must
check the packaged dependency arrangement.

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
