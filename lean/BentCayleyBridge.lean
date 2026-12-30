import CayleyPhysical
import Mathlib.Tactic.FieldSimp

noncomputable section
open Finset AddChar ZMod BentFourier
open scoped BigOperators
namespace BentCayleyBridge
variable {p n : ℕ} [NeZero p]
abbrev W (p n : ℕ) := V p n × V p n

theorem ch_add_right (a x y : V p n) :
    ch a (x+y) = ch a x * ch a y := by
  unfold ch
  simp_rw [Pi.add_apply,mul_add,map_add_eq_mul,Finset.prod_mul_distrib]

theorem ch_symm (a x : V p n) : ch a x = ch x a := by
  unfold ch
  simp_rw [mul_comm]

theorem ch_neg (a x : V p n) : ch a (-x) = ch (-a) x := by
  unfold ch
  simp_rw [Pi.neg_apply,mul_neg,neg_mul]

theorem ch_add_left (a x y : V p n) :
    ch (a+x) y = ch a y * ch x y := by
  rw [ch_symm (a+x),ch_add_right,ch_symm y a,ch_symm y x]

def pairch (a x : W p n) : ℂ := ch a.1 x.1 * ch a.2 x.2

theorem pairch_add (a x y : W p n) :
    pairch a (x+y) = pairch a x * pairch a y := by
  simp only [pairch,Prod.fst_add,Prod.snd_add,ch_add_right]
  ring

theorem pairch_symm (a x : W p n) : pairch a x = pairch x a := by
  unfold pairch
  rw [ch_symm a.1, ch_symm a.2]

theorem pairch_neg (a x : W p n) : pairch a (-x) = pairch (-a) x := by
  simp [pairch,ch_neg]

theorem pairch_sum (a : W p n) :
    ∑ x, pairch a x = if a=0 then (Fintype.card (W p n) : ℂ) else 0 := by
  classical
  unfold pairch
  rw [Fintype.sum_prod_type]
  simp_rw [← mul_sum,← sum_mul,vector_sum]
  by_cases h1 : a.1=0 <;> by_cases h2 : a.2=0 <;>
    simp [h1,h2,Prod.ext_iff,Fintype.card_prod,ZMod.card]

set_option maxHeartbeats 1000000 in
/-- Any ordinary 0/1 Cayley adjacency with selected Fourier phases is
instantaneously flat, regardless of the unit-modulus multiplier g. -/
theorem flat_evolution (S : Finset (W p n)) (t : ℝ)
    (e : V p n ≃ V p n) (g : V p n → ℂ) (gamma : ℂ)
    (hg : ∀ y, ‖g y‖=1) (hgamma : ‖gamma‖=1)
    (hphase : ∀ k : W p n,
      Complex.exp (Complex.I * (t : ℂ) * CayleyPhysical.lam pairch S k) =
        gamma * ch (-e k.2) k.1 * g k.2)
    (i j : W p n) :
    ‖CyclePilotMatrix.evolution (CayleyPhysical.adj S) t i j‖ = ((p : ℝ)^n)⁻¹ := by
  classical
  rw [CayleyPhysical.evolution_entry (W := W p n) (pairch (p:=p) (n:=n)) pairch_add pairch_symm pairch_neg pairch_sum S t i j]
  simp_rw [hphase,CayleyPhysical.F,CayleyPhysical.G]
  have ht (k : W p n) :
      pairch k i * (gamma * ch (-e k.2) k.1 * g k.2) *
          ((Fintype.card (W p n) : ℂ)⁻¹ * pairch k (-j)) =
      (gamma * (Fintype.card (W p n) : ℂ)⁻¹) *
        (ch ((i.1-j.1)-e k.2) k.1 * (ch (i.2-j.2) k.2 * g k.2)) := by
    rw [sub_eq_add_neg,sub_eq_add_neg,sub_eq_add_neg,ch_add_left,ch_add_left,ch_add_left]
    simp only [pairch,Prod.fst_neg,Prod.snd_neg]
    rw [ch_symm k.1 i.1,ch_symm k.2 i.2,ch_symm k.1 (-j.1),ch_symm k.2 (-j.2)]
    ring
  simp_rw [ht,← mul_sum]
  rw [Fintype.sum_prod_type,Finset.sum_comm,Fourier_select]
  rw [norm_mul,norm_mul,hgamma,norm_inv,norm_mul,norm_mul,ch_norm,hg]
  simp only [one_mul,mul_one,norm_pow,Complex.norm_natCast,Fintype.card_prod,Fintype.card_fun,
    Fintype.card_fin,ZMod.card,Nat.cast_mul,Nat.cast_pow]
  have hp : (p : ℝ) ≠ 0 := by exact_mod_cast (NeZero.ne p)
  field_simp
  simp [norm_pow]

#print axioms pairch_sum
#print axioms flat_evolution
end BentCayleyBridge
