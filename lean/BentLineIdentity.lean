module
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

public section
open Finset
open scoped BigOperators
namespace BentLineIdentity
variable {p : ℕ} [Fact p.Prime]

def b (z : ZMod p) : ZMod p := if z=0 then 0 else 1

lemma b_complement (z : ZMod p) :
    b z = 1 - (if z=0 then 1 else 0 : ZMod p) := by
  by_cases hz : z=0 <;> simp [b,hz]

lemma affine_zero (w v a : ZMod p) (hv : v≠0) :
    w+a*v=0 ↔ a= -w/v := by
  constructor
  · intro h
    apply (eq_div_iff hv).mpr
    exact (eq_neg_of_add_eq_zero_left (by simpa [add_comm] using h))
  · intro h
    rw [h, div_mul_cancel₀ _ hv,add_neg_cancel]

/-- The plane minus its distinguished line realizes the negative indicator. -/
theorem plane_replacement (w v : ZMod p) :
    ∑ a : ZMod p, b (w+a*v) = -b v := by
  classical
  by_cases hv : v=0
  · simp [hv,b,ZMod.card, nsmul_eq_mul]
  · simp_rw [b_complement,affine_zero w v _ hv]
    simp [sum_sub_distrib,hv,ZMod.card,nsmul_eq_mul]

/-- The weighted line pattern is coordinatewise inverse pairing. -/
theorem inverse_pairing (hp : 2 < p) (x y : ZMod p) :
    ∑ a : ZMod p, a * b (x+a*y) = x * y⁻¹ := by
  classical
  have hs : ∑ a : ZMod p, a = 0 := by
    simpa using (FiniteField.sum_pow_lt_card_sub_one (ZMod p) 1 (by simpa [ZMod.card] using (show 1 < p-1 by omega)))
  by_cases hy : y=0
  · simp [hy,← sum_mul,hs]
  · simp_rw [b_complement,affine_zero x y _ hy,mul_sub,mul_one]
    rw [sum_sub_distrib,hs]
    simp [mul_ite,div_eq_mul_inv]

#print axioms plane_replacement
#print axioms inverse_pairing
end BentLineIdentity
