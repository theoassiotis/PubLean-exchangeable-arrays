# Exchangeable arrays and characteristic polynomials

A Lean 4 formalisation of the principal results of *Exchangeable arrays and integrable systems for characteristic polynomials of random matrices*, [arXiv:2407.19233v3](https://arxiv.org/abs/2407.19233v3).

The library proves conditional independence over the exchangeable σ-algebra, backward-martingale limits for U-statistics, and mixed-moment formulas for coefficients of infinite permutation-invariant Hermitian matrices. For Haar-unitary characteristic polynomials it proves the limits and explicit moment formulas in Theorems 1.4 and 1.5. The partition-shifted Hankel argument gives the finite and limiting differential identities in Theorems 1.9 and 1.11, together with the stated integrability ranges and right limits at the time origin.

The fractional identity in Corollary 1.13 is formulated with extended nonnegative integrals. On its range `s ∈ ℕ`, `s ≥ 2`, `0 < p < 2`, the two sides are finite exactly when `s ≥ 3` or `s = 2` and `p < 1`.

| Paper result | Main Lean declaration |
| --- | --- |
| Theorem 2.3 | `ExchangeableArrays.theorem2_3` |
| Theorem 1.4 | `ExchangeableArrays.theorem1_4` |
| Theorem 1.5 | `ExchangeableArrays.theorem1_5` |
| Theorem 1.7 | `ExchangeableArrays.theorem1_7` |
| Theorem 1.9 | `ExchangeableArrays.theorem1_9` |
| Theorem 1.11 | `ExchangeableArrays.theorem1_11` |
| Corollary 1.13 | `ExchangeableArrays.corollary1_13` |

The [correspondence table](CORRESPONDENCE.md) describes the precise statements, normalization conventions and omissions. [CORRECTIONS.md](CORRECTIONS.md) identifies mathematical differences from the printed paper, alternative proof routes and limits of the formalised scope.

## Build and checks

Select the release in `lean-toolchain`, Lean 4.35.0, then run these commands from the package root.

```sh
lake build
python3 verification/check.py
bash scripts/verify.sh
```

The companion mathematical sources are bundled under `vendor/`. The pinned public dependencies, including Mathlib, are listed in [DEPENDENCIES.md](DEPENDENCIES.md). A build needs no companion repository access.

The comparator commands require Linux and Bubblewrap.

```sh
bash scripts/verify-comparator.sh
```

The [verification guide](VERIFICATION.md) specifies the commands and their scope. The [verification report](VERIFICATION_REPORT.md) distinguishes the fresh Cloud compilation from archived comparator checks and source-preservation checks. The 26 comparator statements cover the principal results and selected applications. Broader auxiliary statements and limitations are listed in the correspondence table.

The mathematical library is exposed through `ExchangeableArrays`, `ExchangeableArrays.ConfigurationApplications` and `ExchangeableArrays.HaarAsymptoticNormalization`. Comparator proof placeholders are confined to the challenge files and are excluded from the ordinary library build.

## License

This release is distributed under the [Apache License 2.0](LICENSE). Applicable source notices and dependency licenses are described in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). [REFERENCES.md](REFERENCES.md) identifies the mathematical source and principal library references.
