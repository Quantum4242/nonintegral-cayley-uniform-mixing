module
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

public section
noncomputable section
namespace BentIrrational

/-- The eigenphase of an irrational real eigenvalue at a nonzero rational
multiple of 2*pi cannot be a root of unity. -/
theorem no_positive_power {x : ℝ} (hx : Irrational x)
    (q k : ℕ) (hq : q≠0) (hk : k≠0) :
    (Complex.exp (Complex.I * (2*Real.pi/(q:ℝ) : ℝ) * (x : ℂ)))^k ≠ 1 := by
  intro h
  rw [← Complex.exp_nat_mul] at h
  obtain ⟨m,hm⟩ := Complex.exp_eq_one_iff.mp h
  have him := congrArg Complex.im hm
  simp [Complex.mul_im,Complex.mul_re] at him
  have hk' : (k : ℝ)≠0 := by exact_mod_cast hk
  have hq' : (q : ℝ)≠0 := by exact_mod_cast hq
  apply hx.ne_rat ((m : ℚ)*q/k)
  push_cast
  apply (eq_div_iff hk').mpr
  field_simp [hq'] at him
  simpa [mul_comm] using him

theorem cosine_five : 2*Real.cos (2*Real.pi/5) = (Real.sqrt 5-1)/2 := by
  rw [show (2*Real.pi/5) = 2*(Real.pi/5) by ring,Real.cos_two_mul,Real.cos_pi_div_five]
  have h := Real.sq_sqrt (show (0:ℝ) ≤ 5 by norm_num)
  nlinarith

theorem irrational_five : Irrational (2*Real.cos (2*Real.pi/5)) := by
  rw [cosine_five]
  have hir : Irrational (Real.sqrt 5) := Nat.prime_five.irrational_sqrt
  have hsub : Irrational (Real.sqrt 5-(1:ℕ)) := hir.sub_natCast 1
  simpa using hsub.div_natCast (by decide : (2:ℕ)≠0)

#print axioms no_positive_power
#print axioms irrational_five
end BentIrrational
