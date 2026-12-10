import ExchangeableArrays.MatrixStatements
import ExchangeableArrays

 

open ExchangeableArrays Filter MeasureTheory Set
open scoped BigOperators ENNReal Topology
universe u

namespace PaperComparator.Arrays

noncomputable section

theorem theorem2_3 :
  ∀ (k : ℕ) (_hk : 1 ≤ k) (V : Type u) [MeasurableSpace V] [StandardBorelSpace V]
    (μ : Measure (Array k V)) [IsProbabilityMeasure μ],
    IsExchangeable μ → ∀ (J : ℕ → Index k),
      Pairwise (fun i j => Disjoint (J i).val (J j).val) →
      ProbabilityTheory.iCondIndepFun exchangeableSigma exchangeableSigma_le
        (fun i a => a (J i)) μ := ExchangeableArrays.theorem2_3

theorem lemma2_5 :
  ∀ (k : ℕ) (V : Type u) [MeasurableSpace V] [StandardBorelSpace V]
    (μ : Measure (Array k V)) [IsProbabilityMeasure μ],
    IsExchangeable μ → ∀ (c : ℕ → ℕ) (J : ℕ → Index k),
      c 0 = 0 → StrictMono c →
      (∀ j, (J j).val = Finset.Ico (c j) (c (j + 1))) →
      ProbabilityTheory.iCondIndepFun tailSigma tailSigma_le (fun i a => a (J i)) μ := ExchangeableArrays.lemma2_5

theorem proposition2_6 :
  ∀ (k : ℕ) (V : Type u) [MeasurableSpace V]
    (μ : Measure (Array k V)) [IsProbabilityMeasure μ],
    IsExchangeable μ → ∀ A : Set (Array k V), MeasurableSet[exchangeableSigma] A →
      ∃ B : Set (Array k V), MeasurableSet[tailSigma] B ∧ A =ᵐ[μ] B := ExchangeableArrays.proposition2_6

theorem uStatistic_ae_eq_condExp :
  ∀ (k : ℕ) (μ : Measure (Array k ℝ)) [IsProbabilityMeasure μ],
    IsExchangeable μ → ∀ (N : ℕ) (J : Index k),
      J.val ⊆ Finset.range N → Integrable (fun a => a J) μ →
      uStatistic J.val.card N =ᵐ[μ] μ[fun a => a J | exchangeableAt N] := ExchangeableArrays.uStatistic_ae_eq_condExp

theorem proposition2_7 :
  ∀ (k : ℕ) (μ : Measure (Array k ℝ)) [IsProbabilityMeasure μ],
    IsExchangeable μ → ∀ (J : Index k) (p : ℝ), 1 ≤ p →
      MemLp (fun a => a J) (ENNReal.ofReal p) μ →
      (∀ᵐ a ∂μ, Tendsto (fun N => scaledUStatistic J.val.card N a) atTop
        (𝓝 (condLimit μ J a))) ∧
      TendstoLp μ p (scaledUStatistic J.val.card) (condLimit μ J) := ExchangeableArrays.proposition2_7

theorem proposition2_8 :
  ∀ (k l : ℕ) (μ : Measure (Array k ℝ)) [IsProbabilityMeasure μ],
    IsExchangeable μ → ∀ (J : Fin l → Index k) (r : Fin l → ℝ),
      (∀ j, 0 < r j) →
      (∀ j, MemLp (fun a => a (J j)) (ENNReal.ofReal (max 1 (∑ j, r j))) μ) →
      (∀ N, Integrable (mixedAbsProduct r (fun j => uStatistic (J j).val.card N)) μ) ∧
      Integrable (mixedAbsProduct r (fun j => condLimit μ (J j))) μ ∧
      Tendsto (fun N => ∫ a, mixedAbsProduct r (fun j => uStatistic (J j).val.card N) a ∂μ)
        atTop (𝓝 (∫ a, mixedAbsProduct r (fun j => condLimit μ (J j)) a ∂μ)) := ExchangeableArrays.proposition2_8

theorem proposition2_9 :
  ∀ (k l : ℕ) (μ : Measure (Array k ℝ)) [IsProbabilityMeasure μ],
    IsExchangeable μ → ∀ (I : Fin l → Index k) (h : Fin l → ℕ),
      0 < ∑ j, h j →
      (∀ j, MemLp (fun a => a (I j)) (∑ j, (h j : ℝ≥0∞)) μ) →
      ∀ (J : (Σ j : Fin l, Fin (h j)) → Index k),
        Pairwise (fun i j => Disjoint (J i).val (J j).val) →
        (∀ j, (J j).val.card = (I j.1).val.card) →
        Integrable (fun a => ∏ j, (condLimit μ (I j) a) ^ h j) μ ∧
        Integrable (fun a => ∏ j, a (J j)) μ ∧
        (∫ a, ∏ j, (condLimit μ (I j) a) ^ h j ∂μ) = ∫ a, ∏ j, a (J j) ∂μ := ExchangeableArrays.proposition2_9

theorem proposition2_11 :
  ∀ (μ : Measure InfiniteHermitian) [IsProbabilityMeasure μ], IsPermutationInvariant μ →
    (∀ (d : ℕ) (p : ℝ), 0 < d → 1 ≤ p →
      MemLp (fun H => (corner d H).det.re) (ENNReal.ofReal p) μ →
      (∀ᵐ H ∂μ, Tendsto (fun N => scaledElementaryOfCorner N d H) atTop
        (𝓝 (symmetricLimit μ d H))) ∧
      TendstoLp μ p (fun N => scaledElementaryOfCorner N d) (symmetricLimit μ d)) ∧
    (∀ (l : ℕ) (d : Fin l → ℕ) (r : Fin l → ℝ),
      (∀ j, 0 < d j ∧ 0 < r j) →
      (∀ j, MemLp (fun H => (corner (d j) H).det.re)
        (ENNReal.ofReal (max 1 (∑ j, r j))) μ) →
      (∀ N, Integrable (mixedAbsProduct r (fun j => scaledElementaryOfCorner N (d j))) μ) ∧
      Integrable (mixedAbsProduct r (fun j => symmetricLimit μ (d j))) μ ∧
      Tendsto (fun N => ∫ H, mixedAbsProduct r (fun j => scaledElementaryOfCorner N (d j)) H ∂μ)
        atTop (𝓝 (∫ H, mixedAbsProduct r (fun j => symmetricLimit μ (d j)) H ∂μ))) := ExchangeableArrays.proposition2_11

theorem theorem1_7 :
  ∀ (μ : Measure InfiniteHermitian) [IsProbabilityMeasure μ],
    IsPermutationInvariant μ → ∀ (m : ℕ) (p : ℝ), 1 ≤ p →
      (∀ d, 0 < d → d ≤ m →
        MemLp (fun H => (corner d H).det.re) (ENNReal.ofReal p) μ) →
      ∃ a : ℕ → InfiniteHermitian → ℝ,
        (∀ d, 0 < d → d ≤ m →
          (∀ᵐ H ∂μ, Tendsto (fun N => coefficient N d H) atTop (𝓝 (a d H))) ∧
          TendstoLp μ p (fun N => coefficient N d) (a d)) ∧
        (∀ r : Fin m → ℝ, (∀ j, 0 ≤ r j) → (∑ j, r j) = p →
          (∀ N, Integrable (mixedAbsProduct r (fun j => coefficient N (j.val + 1))) μ) ∧
          Integrable (mixedAbsProduct r (fun j => a (j.val + 1))) μ ∧
          Tendsto (fun N => ∫ H, mixedAbsProduct r (fun j => coefficient N (j.val + 1)) H ∂μ)
            atTop (𝓝 (∫ H, mixedAbsProduct r (fun j => a (j.val + 1)) H ∂μ))) ∧
        (∀ (l : ℕ) (d r : Fin l → ℕ), StrictAnti d →
          (∀ j, 0 < d j ∧ d j ≤ m ∧ 0 < r j) →
          ((∑ j, r j : ℕ) : ℝ) ≤ p →
          let L := ∑ j, r j * d j
          (∀ n, Integrable (fun H => ∏ j, coefficient n (d j) H ^ r j) μ) ∧
          Integrable (fun H => ∏ j, a (d j) H ^ r j) μ ∧
          (∫ H, ∏ j, a (d j) H ^ r j ∂μ) =
            (∑ n ∈ Finset.range (L + 1), (-1 : ℝ) ^ (n + L) * (L.choose n : ℝ) *
              (n : ℝ) ^ L * (∫ H, ∏ j, coefficient n (d j) H ^ r j ∂μ)) /
                (L.factorial : ℝ)) := ExchangeableArrays.theorem1_7

theorem proposition2_12_rank_family
    (μ : Measure InfiniteHermitian) [IsProbabilityMeasure μ] (hμ : IsPermutationInvariant μ)
    {l : ℕ} (d r : Fin l → ℕ) (hr : 0 < ∑ j, r j) (hd : ∀ j, 0 < d j)
    (hdet : ∀ j, MemLp (fun H => (corner (d j) H).det.re) (∑ j, (r j : ℝ≥0∞)) μ) :
    let L := ∑ j, r j * d j
    (∀ N, Integrable (fun H => ∏ j, elementaryOfCorner N (d j) H ^ r j) μ) ∧
    Integrable (fun H => ∏ j, symmetricLimit μ (d j) H ^ r j) μ ∧
    (∫ H, ∏ j, symmetricLimit μ (d j) H ^ r j ∂μ) =
      (∏ j, ((d j).factorial : ℝ) ^ r j) / (L.factorial : ℝ) *
        ∑ N ∈ Finset.range (L + 1), (-1 : ℝ) ^ (N + L) * (L.choose N : ℝ) *
          (∫ H, ∏ j, elementaryOfCorner N (d j) H ^ r j ∂μ) := ExchangeableArrays.proposition2_12_rank_family μ hμ d r hr hd hdet

theorem ofReal_coefficient (N d : ℕ) (H : InfiniteHermitian) :
    (coefficient N d H : ℂ) = (reverseCharacteristic N H).coeff d := ExchangeableArrays.ofReal_coefficient N d H

end

end PaperComparator.Arrays
