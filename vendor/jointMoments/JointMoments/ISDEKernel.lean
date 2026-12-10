import JointMoments.Limit
import ISDE.HuaPickrellEquilibriumDefinition

import Mathlib.Tactic.Ring


 

namespace JointMoments

noncomputable section

private theorem abs_rpow_neg_half (x : ℝ) :
    |x| ^ (-(1 / 2 : ℝ)) = 1 / Real.sqrt |x| := by
  simp only [Real.rpow_neg (abs_nonneg x), Real.sqrt_eq_rpow, one_div]

theorem kernelP_eq_isde (s : ℝ) : kernelP s = ISDE.huaPickrellBesselY1 s := by
  funext x
  unfold kernelP ISDE.huaPickrellBesselY1 besselJ CauchyMoments.realBesselJ
  rw [abs_rpow_neg_half]
  ring

theorem kernelQ_eq_isde (s : ℝ) : kernelQ s = ISDE.huaPickrellBesselY2 s := by
  funext x
  unfold kernelQ ISDE.huaPickrellBesselY2 besselJ CauchyMoments.realBesselJ
  rw [abs_rpow_neg_half]
  ring


 
theorem huaPickrellKernel_eq_isde (s x y : ℝ) :
    huaPickrellKernel s x y = ISDE.huaPickrellBesselKernel s x y := by
  unfold huaPickrellKernel ISDE.huaPickrellBesselKernel ISDE.huaPickrellBesselCoefficient
  rw [kernelP_eq_isde, kernelQ_eq_isde, mul_div_assoc]
  rfl

theorem huaPickrellKernel_eq_qiu (s x y : ℝ) (hs : -(1 / 2 : ℝ) < s) :
    huaPickrellKernel s x y = ISDE.qiuHuaPickrellBesselKernel s x y :=
  (huaPickrellKernel_eq_isde s x y).trans (ISDE.huaPickrellBesselKernel_eq_qiu s x y hs)

end

end JointMoments
