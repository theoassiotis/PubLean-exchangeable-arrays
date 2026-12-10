import PaperComparator.Analytic.Definitions
import ExchangeableArrays.ConfigurationApplications
import ExchangeableArrays.HaarAsymptoticNormalization

 

open ExchangeableArrays ExchangeableArrays.Proposal Filter MeasureTheory Polynomial Set
open scoped BigOperators ENNReal Topology

namespace PaperComparator.Analytic

noncomputable section

theorem huaPickrellPowerSumsExist :
  ∀ (s : ℝ) (hs : 0 ≤ s),
    ∀ᵐ C ∂(pointLaw s hs).toMeasure,
      Tendsto C.cutoffSum atTop (𝓝 (q 1 C)) ∧
      ∀ n : ℕ, 2 ≤ n → Summable (fun x : C.points => |(x.val : ℝ) ^ n|) := ExchangeableArrays.huaPickrellPowerSumsExist

theorem finiteNormalization :
  ∀ (N : ℕ) (s : ℂ), -(1 / 2 : ℝ) < s.re →
    Integrable (weight N s) ∧ (∫ x, weight N s x) = normalizer N s ∧ normalizer N s ≠ 0 := ExchangeableArrays.finiteNormalization

theorem theorem1_4 :
  ∀ (k : ℕ) (n : Fin k → ℕ) (h : Fin k → ℝ), StrictAnti n → (∀ j, 0 ≤ h j) →
    ∀ hs : 0 < ∑ j, h j,
      let s := ∑ j, h j
      let w := 2 * ∑ j, h j * (n j : ℝ)
      let a := (JointMoments.barnesG (s + 1)) ^ 2 / JointMoments.barnesG (2 * s + 1) *
        (2 : ℝ) ^ (-w)
      let μ := (pointLaw s hs.le).toMeasure
      (∀ N, Integrable (fun A => ∏ j, |iteratedDeriv (n j) (z A) 0| ^ (2 * h j))
          (JointMoments.unitaryHaar N)) ∧
      (∀ N, Integrable (fun A => ∏ j, ‖iteratedDeriv (n j) (v A) 0‖ ^ (2 * h j))
          (JointMoments.unitaryHaar N)) ∧
      Integrable (fun C => ∏ j, |Y (n j) C| ^ (2 * h j)) μ ∧
      Integrable (fun C => ∏ j, ‖twistedY (n j) C‖ ^ (2 * h j)) μ ∧
      Tendsto (fun N : ℕ => haarZMoment N n h / (N : ℝ) ^ (s ^ (2 : ℕ) + w)) atTop
        (𝓝 (a * ∫ C, ∏ j, |Y (n j) C| ^ (2 * h j) ∂μ)) ∧
      Tendsto (fun N : ℕ => haarVMoment N n h / (N : ℝ) ^ (s ^ (2 : ℕ) + w)) atTop
        (𝓝 (a * ∫ C, ∏ j, ‖twistedY (n j) C‖ ^ (2 * h j) ∂μ)) := ExchangeableArrays.theorem1_4

theorem theorem1_5 :
  ∀ (k : ℕ) (n r : Fin k → ℕ), 0 < k → StrictAnti n → (∀ j, 0 < r j) →
    let R : ℕ := ∑ j, r j
    let L : ℕ := ∑ j, r j * n j
    (∀ (s : ℝ) (_hs : ((R : ℝ) - 1) / 2 < s) (hs0 : 0 ≤ s),
      (∀ N, Integrable (fun x => ∏ j, elementary (n j) x ^ r j) (finiteLaw N s)) ∧
      Integrable (fun C => ∏ j, Y (n j) C ^ r j) (pointLaw s hs0).toMeasure ∧
      signedMoment n r s hs0 =
        (∏ j, ((n j).factorial : ℝ) ^ r j) / (L.factorial : ℝ) *
          ∑ N ∈ Finset.range (L + 1), (-1 : ℝ) ^ N * (L.choose N : ℝ) *
            (∫ x, ∏ j, elementary (n j) x ^ r j ∂finiteLaw N s)) ∧
    (∃ P Q : ℝ[X], ∀ (s : ℝ) (_hs : ((R : ℝ) - 1) / 2 < s) (hs0 : 0 ≤ s),
      Q.eval s ≠ 0 ∧ signedMoment n r s hs0 = P.eval s / Q.eval s) := ExchangeableArrays.theorem1_5

theorem theorem1_9 :
  ∀ (k : ℕ) (n : Fin (k - 1) → ℕ), 2 ≤ k → 0 < totalMultiplicity n →
    let W := weightedDegree n
    let D := maxDeriv n
    ∃ P : Fin (D + 1) → FiniteCoefficients,
      (∀ m, (P m).natDegree ≤ W - 1) ∧
      (∀ m a, ((P m).coeff a).natDegree ≤ D) ∧
      (∀ m a b, (((P m).coeff a).coeff b).natDegree ≤ D) ∧
      ∀ (N : ℕ) (s : ℂ), 0 < N → ((W : ℝ) - 1) / 2 < s.re →
        (∀ t, Integrable (fun x => shiftedObservable n t x * weight N s x)) ∧
        RepresentsFromRight (shiftedFiniteMoment n N s)
          (differentialQuotient W D (fun m => evalFiniteCoefficients (P m) N s) (finitePhi N s)) := ExchangeableArrays.theorem1_9

theorem theorem1_11 :
  ∀ (k : ℕ) (n : Fin (k - 1) → ℕ), 2 ≤ k → 0 < totalMultiplicity n →
    let W := weightedDegree n
    let D := maxDeriv n
    ∃ P : Fin (D + 1) → Polynomial (Polynomial ℂ),
      (∀ m, (P m).natDegree ≤ D - 1) ∧
      (∀ m a, ((P m).coeff a).natDegree ≤ D) ∧
      ∀ (s : ℝ) (_ : ((W : ℝ) - 1) / 2 < s) (hs : 0 ≤ s),
        (∀ t, Integrable (limitObservable n t) (pointLaw s hs).toMeasure) ∧
        RepresentsFromRight (limitingMoment n s hs)
          (differentialQuotient W D
            (fun m t => (P m).eval₂ (Polynomial.evalRingHom (s : ℂ)) (t : ℂ)) (limitPhi s hs)) := ExchangeableArrays.theorem1_11

theorem corollary1_6 (s : ℝ) (hs : 1/2 < s) (n : ℕ) :
    let μ := (Proposal.pointLaw s (by linarith : 0 ≤ s)).toMeasure
    (∫ C, |Proposal.Y n C|^2 ∂μ) = AnalyticDefinitions.huaPickrellPrintedUntwistedMoment s n ∧
      (∫ C, ‖Proposal.twistedY n C‖^2 ∂μ) = AnalyticDefinitions.huaPickrellPrintedTwistedMoment s n ∧
      0 < μ {C | 0 < ‖Proposal.twistedY n C‖} ∧ 0 < μ {C | 0 < |Proposal.Y n C|} := ExchangeableArrays.corollary1_6 s hs n

theorem proposition1_10 (N : ℕ) (s : ℝ) (hs : 1/2 < s) :
    Proposal.haarZMoment N ![2, 0] ![1, s-1] =
      Proposal.haarZMoment N (fun _ : Fin 1 => 0) (fun _ => s) / 16 *
        AnalyticDefinitions.finiteSecondDerivativeFactor N s := ExchangeableArrays.proposition1_10 N s hs

theorem limitingSecondPowerFourier_representsFromRight (s : ℝ) (hs : 0 ≤ s)
    (h : (1/2 : ℝ) < s) :
    Proposal.RepresentsFromRight (AnalyticDefinitions.limitingSecondPowerFourier s hs 1)
      (fun t => -(2 * (s : ℂ)) / (t : ℂ) * deriv (Proposal.limitPhi s hs) t) := ExchangeableArrays.limitingSecondPowerFourier_representsFromRight s hs h

theorem limitingSecondPowerSqFourier_representsFromRight (s : ℝ) (hs : 0 ≤ s)
    (h : (3/2 : ℝ) < s) :
    Proposal.RepresentsFromRight (AnalyticDefinitions.limitingSecondPowerFourier s hs 2)
      (fun t => (4*(s : ℂ)^2+2)/(t : ℂ)^2 * iteratedDeriv 2 (Proposal.limitPhi s hs) t -
        12*(s : ℂ)^2/(t : ℂ)^3 * deriv (Proposal.limitPhi s hs) t -
        2/(t : ℂ)^2 * Proposal.limitPhi s hs t) := ExchangeableArrays.limitingSecondPowerSqFourier_representsFromRight s hs h

theorem proposal_integral_q_two (s : ℝ) (hs : 0 ≤ s) (h : 1/2 < s) :
    Integrable (fun C => Proposal.q 2 C) (Proposal.pointLaw s hs).toMeasure ∧
      (∫ C, Proposal.q 2 C ∂(Proposal.pointLaw s hs).toMeasure) =
        2*s * (∫ C, Proposal.q 1 C ^ 2 ∂(Proposal.pointLaw s hs).toMeasure) ∧
      (∫ C, Proposal.q 2 C ∂(Proposal.pointLaw s hs).toMeasure) =
        2*s / (4*s^2-1) := ExchangeableArrays.proposal_integral_q_two s hs h

theorem corollary1_13 (s : ℕ) (hs : 2 ≤ s) (p : ℝ) (hp : 0 < p) (hp₂ : p < 2) :
    AnalyticDefinitions.fractionalSecondPowerMoment s p =
      ENNReal.ofReal (AnalyticDefinitions.fractionalCosineConstant p) * AnalyticDefinitions.fractionalSecondPowerIntegral s p ∧
    (AnalyticDefinitions.fractionalSecondPowerMoment s p < ⊤ ↔ 3 ≤ s ∨ (s = 2 ∧ p < 1)) ∧
    (AnalyticDefinitions.fractionalSecondPowerIntegral s p < ⊤ ↔ 3 ≤ s ∨ (s = 2 ∧ p < 1)) := ExchangeableArrays.corollary1_13 s hs p hp hp₂

theorem sectionFourFiniteTau_painleveV (N : ℕ) (hN : 0 < N)
    (s : ℝ) (hs : -(1/2 : ℝ) < s) {t : ℝ} (ht : t ≠ 0) :
    AnalyticDefinitions.scaledSigmaPainleveV s (N : ℝ)⁻¹ (AnalyticDefinitions.sectionFourFiniteTau N s) t := ExchangeableArrays.sectionFourFiniteTau_painleveV N hN s hs ht

theorem sectionFourLimitTau_painleveIII (s : ℝ) (hs : 0 ≤ s) :
    (∀ t : ℝ, t ≠ 0 → AnalyticAt ℝ (AnalyticDefinitions.sectionFourLimitTau s hs) t ∧
      AnalyticDefinitions.SigmaPainleveIII s (AnalyticDefinitions.sectionFourLimitTau s hs) t) ∧
      (0 < s → ContinuousAt (AnalyticDefinitions.sectionFourLimitTau s hs) 0 ∧ AnalyticDefinitions.sectionFourLimitTau s hs 0 = 0) ∧
      (1/2 < s → HasDerivAt (AnalyticDefinitions.sectionFourLimitTau s hs) 0 0) := ExchangeableArrays.sectionFourLimitTau_painleveIII s hs

theorem proposal_limitPhi_integer_besselSeries (s : ℕ) (hs : 0 < s) (t : ℝ) :
    Proposal.limitPhi (s : ℝ) (Nat.cast_nonneg s) t =
      (((-1 : ℝ) ^ (s * (s - 1) / 2) * Real.exp (-|t|) /
        JointMoments.barnesConstant (s : ℝ)) *
        (Matrix.of (fun j k : Fin s => AnalyticDefinitions.modifiedBesselSeries
          (j.val + k.val + 1) (2 * |t|))).det : ℝ) := ExchangeableArrays.proposal_limitPhi_integer_besselSeries s hs t

end

end PaperComparator.Analytic
