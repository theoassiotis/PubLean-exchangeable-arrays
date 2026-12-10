# Verification

Use Python 3.11 or later for the lightweight source checks.

~~~sh
python3 verification/check.py
~~~

This checks inventory, hashes, executable-token contracts, isolated challenge
placeholders, companion paths, public pins, comparator targets and local
documentation links. It does not execute Lean.

The mathematical build and exact target axiom consumer use this entry point.

~~~sh
bash scripts/verify.sh
~~~

On Linux the comparator entry point builds and exports both suites in Lean
4.35.0's supported Bubblewrap sandbox, compares statements and their defining
declarations, enforces the axiom policy, and checks the solution with Lean's
kernel.

~~~sh
bash scripts/verify-comparator.sh
bash scripts/verify-comparator.sh --independent
~~~

The independent option additionally invokes all five bundled checkers through
--paranoid. The mount adapter handles images without /run/user by adding a
private tmpfs on /run while retaining the comparator sandbox protections.
Each suite has a 45-minute timeout. Use a Linux environment with sufficient
memory for proof export.

The [statement ledger](verification/statements.json) covers 26 targets.
Only propext, Classical.choice and Quot.sound are permitted. The 26 intentional
sorry specifications occur only in the two challenge files, outside the
default mathematical build. Solution proofs apply the formalised results.

The [report](VERIFICATION_REPORT.md) distinguishes historical results from
checks of this packaged snapshot.
