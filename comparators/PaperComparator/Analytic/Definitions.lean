import ExchangeableArrays.ApplicationStatements


 

open ExchangeableArrays Filter Finset MeasureTheory Set
open scoped BigOperators ENNReal Topology

namespace PaperComparator.AnalyticDefinitions

noncomputable section

/-! Printed Corollary 1.6 expressions. -/

def huaPickrellPrintedTwistedMoment (s : ℝ) (n : ℕ) : ℝ :=
  (2 : ℝ)^(2 * n) * ((2 * s - 1) / (2 * s - 1 + 2 * (n : ℝ))) *
    ∏ l ∈ Icc 1 n, (((l : ℝ) + s - 1) / ((l : ℝ) + 2 * s - 2))^2

def huaPickrellPrintedUntwistedMoment (s : ℝ) (n : ℕ) : ℝ :=
  (2 : ℝ)^(2 * n) * ((2 * s - 1) / (∏ l ∈ Icc 1 n, (2 * s - 2 + (l : ℝ))^2)) *
    ∑ i ∈ range (n + 1), ∑ j ∈ range (n + 1),
      (n.choose i : ℝ) * (n.choose j : ℝ) *
        ((-2 : ℝ)^(-(2 * (n : ℤ)) + (i : ℤ) + (j : ℤ)) / (2 * s - 1 + (i : ℝ) + (j : ℝ))) *
        (Real.Gamma (s + (i : ℝ)) * Real.Gamma (s + (j : ℝ)) * Real.Gamma (2 * s + (n : ℝ) - 1)^2 /
          (Real.Gamma (2 * s + (i : ℝ) - 1) * Real.Gamma (2 * s + (j : ℝ) - 1) * Real.Gamma s^2))

/-! Printed Proposition 1.10 rational factor. -/

def finiteSecondDerivativeFactor (N : ℕ) (s : ℝ) : ℝ :=
  let n : ℝ := N
  n^4/((2*s+3)*(2*s-1)) + 4*s*n^3/((2*s+3)*(2*s-1)) +
    4*(2*s^3+s^2-1)*n^2/((2*s+3)*(2*s-1)*(2*s+1)) -
    8*s*n/((2*s+3)*(2*s-1)*(2*s+1))

/-! Second-power transform from the actual point law. -/

def limitingSecondPowerFourier (s : ℝ) (hs : 0 ≤ s) (r : ℕ) (t : ℝ) : ℂ :=
  ∫ C, Proposal.fourierPhase t (Proposal.q 1 C) * (Proposal.q 2 C : ℂ)^r
    ∂(Proposal.pointLaw s hs).toMeasure

/-! Operator, regularized endpoint and extended nonnegative integrals for Corollary 1.13. -/

def fractionalMomentOperator (s : ℝ) (f : ℝ → ℂ) (t : ℝ) : ℂ :=
  (4*(s : ℂ)^2+2)/(t : ℂ)^2 * iteratedDeriv 2 f t -
    12*(s : ℂ)^2/(t : ℂ)^3 * deriv f t - 2/(t : ℂ)^2 * f t

def fractionalSecondPowerDensity (s : ℕ) (t : ℝ) : ℝ :=
  if t = 0 then (limitingSecondPowerFourier (s : ℝ) (Nat.cast_nonneg s) 2 0).re
  else (fractionalMomentOperator (s : ℝ) (Proposal.limitPhi (s : ℝ) (Nat.cast_nonneg s)) t).re

def fractionalMomentDifference (s : ℕ) (t : ℝ) : ℝ :=
  fractionalSecondPowerDensity s 0 - fractionalSecondPowerDensity s t

def fractionalSecondPowerMoment (s : ℕ) (p : ℝ) : ℝ≥0∞ :=
  ∫⁻ C, ENNReal.ofReal (|Proposal.q 1 C| ^ p * Proposal.q 2 C ^ 2)
    ∂(Proposal.pointLaw (s : ℝ) (Nat.cast_nonneg s)).toMeasure

def fractionalSecondPowerIntegral (s : ℕ) (p : ℝ) : ℝ≥0∞ :=
  ∫⁻ t in Ioi (0 : ℝ), ENNReal.ofReal (fractionalMomentDifference s t / t^(p+1))

 

def fractionalCosineConstant (p : ℝ) : ℝ :=
  2 * Real.Gamma (1+p) * Real.sin (Real.pi*p/2) / Real.pi

/-! Logarithmic derivative and half-time conventions. -/

def fourierLogDerivative (F : ℝ → ℂ) (t : ℝ) : ℝ :=
  t * deriv (fun u => Real.log (F u).re) t

def sectionFourFiniteTau (N : ℕ) (s : ℝ) : ℝ → ℝ :=
  fourierLogDerivative (fun t => Proposal.finitePhi N (s : ℂ) (t / 2))

def sectionFourLimitTau (s : ℝ) (hs : 0 ≤ s) : ℝ → ℝ :=
  fourierLogDerivative (fun t => Proposal.limitPhi s hs (t / 2))

/-! Limiting equation. -/

def SigmaPainleveIII (s : ℝ) (g : ℝ → ℝ) (t : ℝ) : Prop :=
  (t * deriv (deriv g) t) ^ 2 =
    -4 * t * (deriv g t) ^ 3 + (4 * s ^ 2 + 4 * g t) * (deriv g t) ^ 2 +
      t * deriv g t - g t

/-! Finite-rank equation. -/

def scaledSigmaPainleveV (s r : ℝ) (g : ℝ → ℝ) (t : ℝ) : Prop :=
  (t * deriv (deriv g) t) ^ 2 =
    -4 * t * (deriv g t) ^ 3 + (4 * s ^ 2 + 4 * g t + r ^ 2 * t ^ 2) * (deriv g t) ^ 2 +
      t * (1 + 2 * r * s - 2 * r ^ 2 * g t) * deriv g t - (1 + 2 * r * s - r ^ 2 * g t) * g t

/-! Bessel series after cancellation. -/

def modifiedBesselSeries (m : ℕ) (u : ℝ) : ℝ :=
  ∑' k : ℕ, u ^ k / ((k.factorial : ℝ) * ((k + m).factorial : ℝ))

end

end PaperComparator.AnalyticDefinitions
