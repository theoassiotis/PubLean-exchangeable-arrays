# Corrections and mathematical qualifications

The locations below refer to [arXiv:2407.19233v3, 14 October 2024](https://arxiv.org/abs/2407.19233v3). Declaration names have prefix `ExchangeableArrays` unless another namespace is given. The [correspondence table](CORRESPONDENCE.md) records the full scope.

## Printed errors and qualifications

### E01 — Definition 1.2, correlation kernel and ground space

The printed kernel has coefficient `1/(2π)` and prints the two intervals with a product symbol. The formalisation uses coefficient `1/π`, Lebesgue reference measure, and the punctured real line as the union of the intervals. At shape zero, the displayed Bessel expressions reduce to `G(x)=cos(1/x)` and `H(x)=sin(1/x)`. The printed diagonal is then `1/(2πx²)`. The rescaled Cayley image of the CUE one-point density is `N²/(π(1+N²x²))`, whose limit away from zero is `1/(πx²)`.

`Proposal.pointLaw` is the constructed determinantal law for the corrected kernel. Its companion factorial-correlation theorem specifies the reference measure and fills the removable diagonal by differentiation. Theorems 1.4, 1.5 and 1.11, and their point-law applications, use this normalization.

### E02 — Proposition 2.8, and the moment premise in Proposition 2.11

Equation (23) already divides the subset sum by the binomial coefficient. Proposition 2.8 prints an additional inverse power of rank and uses inconsistent rank indices in the mixed expression. The formalisation uses the corresponding binomial average in each factor, with no further rank scaling. A constant unit array gives a nonzero limit and disproves the extra scaling.

For positive exponents `rⱼ`, put `p=∑rⱼ`. Both mixed-limit statements require a reference moment of order `max(1,p)`. This supplies the integrable conditional expectation when `p<1`. Independent standard Cauchy coordinates have finite moments below one, while the difference between averages at ranks `2N` and `N` remains standard Cauchy and fails to converge to zero in probability. Thus the subunit moment alone does not ensure the printed conclusion.

The implementations are `Proposition2_8`, `proposition2_8`, `Proposition2_11` and `proposition2_11`. Theorem 1.4 retains its printed exponent range because the needed bound satisfies `max(1,2s)<2s+1` for `s>0`.

### E03 — Theorem 1.7, equation (12)

The finite reverse-characteristic coefficient is `aₘ⁽ᵏ⁾ = (−1)ᵏ eₖ/mᵏ`. Substitution into the formula of Proposition 2.12 cancels the factorial factors and contributes a power `mᴸ`, where `L=∑rⱼkⱼ`. The coefficient identity is therefore

```text
E[∏ⱼ aₖⱼ^rⱼ] = (1/L!) ∑ₘ (−1)^(m+L) choose(L,m) m^L E[∏ⱼ (aₘ⁽ᵏⱼ⁾)^rⱼ].
```

Under the common determinant `Lᵖ` hypothesis, the integer formula also requires `∑rⱼ≤p`. A scalar Pareto multiple of the identity matrix can have a finite `p`th moment and an infinite higher integer moment. For the deterministic identity matrix with `k₁=1`, `r₁=2`, the printed right side is `−1/2`, whereas the limiting square is `1`.

`Theorem1_7`, `theorem1_7` and `coefficient_integer_moment_formula` use this corrected identity and moment budget. `ofReal_coefficient` identifies the real coefficient with its full complex polynomial value. The almost-sure and `Lᵖ` convergence and the absolute mixed-moment limit have the stated scope of the theorem.

### E04 — Corollary 1.13 and equation (18)

The formula is an identity of extended nonnegative integrals throughout `s ∈ ℕ`, `s≥2`, `0<p<2`. The two sides are finite exactly when `s≥3` or `s=2` and `p<1`. At `s=2`, the second-power transform has right expansion `D₂φ₂(t)=2/21−t/45+O(t²)`, so division of its difference at zero by `t^(p+1)` gives the threshold `p<1`.

The normalizing constant is

```text
Cₚ = 2 Γ(p+1) sin(πp/2)/π,    C₁ = 2/π.
```

The printed Gamma–cosine expression for `1/Cₚ` requires the removable value at `p=1`. `fractionalCosineConstant`, `fractionalCosineConstant_inv_eq_printed`, `corollary1_13` and `fractionalSecondPowerMoment_two_eq_top` express the identity and exact finiteness range. The integer-shape Bessel representation is used after cancellation at the origin. Theorem 1.11 retains its strict weighted moment range.

### E05 — Lemma 4.4, the entry index zero

The printed bound by `K m^(N+s)` fails at `m=0`. For `N=s=1`, the relevant entry has `φ₀(0)=2`. The all-index estimate uses `K(1+m)^(N+s)`. The original form is valid for positive indices.

`integerLaguerrePhi_norm_le_on_ball` gives the corrected all-index estimate and `integerLaguerrePhi_norm_le_on_ball_pos_index` gives the positive-index form. The summable majorants required for the higher-time series and their derivatives follow, preserving the Hankel argument in Theorems 1.9 and 1.11.

### E06 — Proposition 4.11, intermediate trace calculation

The intermediate `BR′` line requires the factor `(−1)^m`. The negative padded term has its support index shifted by one. The formal proof derives the signed hook trace and matrix-vector actions with these indices.

`HankelAppendix.B_mulVec_RPrime_eq_higherQ`, `R1_eq_delayedSignedHookCombination`, `R2_eq_delayedSignedHookCombination` and `integerLaguerreAnalyticHookVector_eq_partials` give the resulting recurrence. The final identity of Proposition 4.11 and the principal differential statements have the source signs.

### E07 — Appendix, overlapping clauses for `B⁽ˡ⁾`

The printed upper-triangular case `j≥i` overlaps the last-column case `j=l`. The implementation takes the last-column clause as the exceptional case, equivalently adding `j<l` to the upper-triangular clause. `HankelAppendix.B` and `HankelAppendix.B_mulVec_hookCombination` give the matrix and its inverse action on the hook vector. This interpretation supplies the Appendix actions used in the partition induction.

### E08 — The strict inclusion remark preceding Definition 2.4

The universal assertion `G⊊E` needs a qualification. A one-point value space gives a singleton array space, on which the two σ-algebras coincide. The formalised general result is `tailSigma_le_exchangeableSigma`, together with `proposition2_6` and `condExp_tailSigma_ae_eq_exchangeableSigma`, which give equality modulo null events under the exchangeable probability law. This is sufficient for the direct proof of Theorem 2.3.

## Alternative proofs

### P01 — Corollary 1.6 and Lemmas 3.2–3.4

`corollary1_6` is proved through the finite pseudo-Jacobi covariance, a telescoping identity and Gamma recurrences. This gives both printed second moments and both positivity-of-probability conclusions for `s>1/2`. The three separate multi-source lemmas in §3.2 are outside the formalised coverage.

### P02 — Proposition 4.2 and Lemma 4.3

The concrete Fourier–Hankel identity is proved by scalar integrability, complex Andréief and finite assignment recombination. The implementation is `proposal_shiftedFiniteMoment_eq_integerLaguerreHankel_coeff`, with `laguerreCoordinateDerivs_integerLaguerreAnalyticHankel_multiIndex` for the analytic bridge. The general smooth-function differential Vandermonde identity in Lemma 4.3 is outside the formalised coverage.

### P03 — The large-rank passage in equation (72)

Individual moment convergence alone does not supply the joint uniform integrability needed for the product. If `W=∑qn_q<2s+1`, choose `δ>0` with `(1+δ)W<2s+1`. Weighted Hölder gives the higher joint moment and uniform integrability of the product. `tendsto_proposal_shiftedFiniteMoment_div_power` combines that estimate with the joint Newton limits. This proves the expectation limit on the full strict range of Theorem 1.11.

## Scope qualifications

### S01 — Time zero and regular numerators

Theorems 1.9 and 1.11 are stated with regular numerator polynomials and the printed degree bounds. `Proposal.RepresentsFromRight` gives their equality for positive times and convergence to the actual moment at zero. The native integer-shape induction also preserves the factor `X^(m−1)` at derivative order `m≥1`. A separate divisibility field for the continued public witness and a general negative-time export are outside the final statement interfaces. Corollary 1.12 likewise includes the positive-time formulas and right endpoints.

### S02 — Configuration space and omitted extensions

The determinantal law is constructed and unique on the simple finite-tail carrier used by `JointMoments.Configuration`. Its factorial correlations identify the mathematical point process on the punctured line. Uniqueness on the entire broader topological configuration space is outside the formalised scope. Other omissions include the general array formula of Remark 2.13, the general signed fractional identity before (19), and the cited compact-open convergence result for arbitrary unitarily invariant infinite matrices. Conjecture 1.8 and the open directions in §1.8 remain conjectural. The exact supporting coverage is listed in [CORRESPONDENCE.md](CORRESPONDENCE.md).
