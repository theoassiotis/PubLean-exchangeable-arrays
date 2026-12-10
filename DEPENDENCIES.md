# Dependencies

Lean is pinned to version 4.35.0 and Mathlib to
56a005855ea17e0b0958f73ec801ae140b0a1679.
The [lockfile](lake-manifest.json) records the exact external revisions.

The bundled companions supply matrix and configuration models, coherent laws,
spectral limits, scalar integrals and Painlevé identities. Namespaces and import
paths are retained. Companion requirements resolve to local vendor directories.
Public requirements use the consolidated revisions from the checked lockfile.

| Bundled package | Source directory |
| --- | --- |
| distinguishedPainleve | [vendor/distinguishedPainleve](vendor/distinguishedPainleve/lakefile.toml) |
| SineBetaBKT | [vendor/SineBetaBKT](vendor/SineBetaBKT/lakefile.toml) |
| leanISDE | [vendor/leanISDE](vendor/leanISDE/lakefile.toml) |
| jointMoments | [vendor/jointMoments](vendor/jointMoments/lakefile.toml) |
| cauchyMoments | [vendor/cauchyMoments](vendor/cauchyMoments/lakefile.toml) |
| lean-inverse-Wishart | [vendor/lean-inverse-Wishart](vendor/lean-inverse-Wishart/lakefile.toml) |
| orbitalBetaRandomEntireCompat | [vendor/orbitalBetaRandomEntireCompat](vendor/orbitalBetaRandomEntireCompat/lakefile.toml) |
| huaPickrellDiffusions | [vendor/huaPickrellDiffusions](vendor/huaPickrellDiffusions/lakefile.toml) |
| leanInterlacingDiffusions | [vendor/leanInterlacingDiffusions](vendor/leanInterlacingDiffusions/lakefile.toml) |
| lean-orbital-beta | [vendor/lean-orbital-beta](vendor/lean-orbital-beta/lakefile.toml) |
| matrixBougerol | [vendor/matrixBougerol](vendor/matrixBougerol/lakefile.toml) |
| laguerrePilot | [vendor/laguerrePilot](vendor/laguerrePilot/lakefile.toml) |

Each directory contains the transitive import closure required by the
mathematical library and the companion library entry points. Library names
and options are retained. Companion dependencies resolve to sibling vendor
directories. Public requirements keep the consolidated locked revisions.
No private artifacts are needed to build these sources.

The comparator library uses srcDir = "comparators" so the existing
PaperComparator.Arrays and PaperComparator.Analytic module paths remain valid.
The default build continues to select the mathematical library.

## Public external packages

| Package | Revision |
| --- | --- |
| mathlib | 56a005855ea17e0b0958f73ec801ae140b0a1679 |
| plausible | dfa4f38190d07c37e315953e08b90fe2d95b3c24 |
| LeanSearchClient | d6b4c7be5be75ec4917c873ac50c756dc1436372 |
| importGraph | a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93 |
| proofwidgets | df72b022e558978a1c50264cfc4d7fec86fa8e04 |
| aesop | 4a174c490d8707121c4a9290800489f105d85e07 |
| Qq | dce0ad79c486cb1fb504af04f953c3466b0c6db8 |
| batteries | 66e469188fe07963e5cf666c7d4433f45b8131c5 |
| Cli | c24fe6078c630e89b489bffe59b3e20ac30d12c8 |
