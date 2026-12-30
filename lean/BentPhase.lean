import BentSpectrum

noncomputable section
open Finset AddChar ZMod BentFourier BentCayleyBridge BentSpectrum
open scoped BigOperators
namespace BentPhase
variable {p n : ℕ} [Fact p.Prime]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def weight (v : ι → W p n) (k : W p n) : ℕ :=
  ∑ i, if pdot k (v i)=0 then 0 else 1

theorem spectrum_weight (v : ι → W p n) (w k : W p n)
    (hinj : Function.Injective (conn v w)) :
    CayleyPhysical.lam pairch (univ.image (conn v w)) k =
      ((p : ℂ)-1) * Fintype.card ι - (p : ℂ)*weight v k +
        pairch k w + pairch k (-w) := by
  rw [line_family_spectrum v w k hinj]
  unfold weight
  push_cast
  have hh (i : ι) : (if pdot k (v i)=0 then (p : ℂ)-1 else -1) =
    ((p : ℂ)-1) - (p : ℂ)*(if pdot k (v i)=0 then 0 else 1) := by
      split_ifs <;> ring
  simp_rw [hh,sum_sub_distrib,← mul_sum]
  simp [mul_comm] <;> ring

def clock (p : ℕ) : ℝ := 2*Real.pi/(p:ℝ)^2

lemma exp_weight (z : ℕ) :
    Complex.exp (Complex.I * (clock p : ℂ) * (-(p : ℂ)*z)) =
      chi (-(z : ZMod p)) := by
  have hp : (p : ℂ) ≠ 0 := by exact_mod_cast (NeZero.ne p)
  have h : chi (-(z : ZMod p)) =
      Complex.exp (2*Real.pi*Complex.I*(-(z:ℂ))/p) := by
    simpa only [Int.cast_neg,Int.cast_natCast] using
      (ZMod.stdAddChar_coe (N:=p) (-(z : ℤ)))
  rw [h]
  unfold clock
  push_cast
  congr 1
  field_simp
  <;> ring

def gamma (p m : ℕ) : ℂ :=
  Complex.exp (Complex.I * (clock p : ℂ) * (((p:ℂ)-1)*m))

def multPhase (u y : V p n) : ℂ :=
  Complex.exp (Complex.I * (clock p : ℂ) * (ch y u + ch y (-u)))

omit [Fact p.Prime] in
lemma gamma_norm (m : ℕ) : ‖gamma p m‖=1 := by
  simp [gamma,Complex.norm_exp,Complex.mul_re,Complex.mul_im]

lemma multPhase_norm (u y : V p n) : ‖multPhase u y‖=1 := by
  have hneg : ch y (-u) = star (ch y u) := by
    rw [ch_eq_chi,ch_eq_chi]
    have hz : dot y (-u) = -dot y u := by
      simp [dot,Pi.neg_apply,mul_neg,Finset.sum_neg_distrib]
    rw [hz]
    exact map_neg_eq_conj (stdAddChar (N:=p)) (dot y u)
  rw [multPhase,hneg,Complex.norm_exp]
  simp [Complex.mul_re,Complex.mul_im,Complex.add_im]

lemma dot_neg_left (a x : V p n) : dot (-a) x = -dot x a := by
  unfold dot
  simp_rw [Pi.neg_apply,neg_mul,← Finset.sum_neg_distrib,mul_comm]

theorem actual_flat (v : ι → W p n) (u : V p n)
    (e : V p n ≃ V p n)
    (hinj : Function.Injective (conn v (0,u)))
    (hw : ∀ k : W p n, (weight v k : ZMod p) = dot k.1 (e k.2))
    (i j : W p n) :
    ‖CyclePilotMatrix.evolution
        (CayleyPhysical.adj (univ.image (conn v (0,u)))) (clock p) i j‖ =
      ((p : ℝ)^n)⁻¹ := by
  apply flat_evolution _ _ e (multPhase u) (gamma p (Fintype.card ι))
    (multPhase_norm u) (gamma_norm _) _ i j
  intro k
  rw [spectrum_weight v (0,u) k hinj]
  have hsp : pairch k (0,u) = ch k.2 u := by simp [pairch,ch]
  have hsm : pairch k (-(0,u)) = ch k.2 (-u) := by simp [pairch,ch]
  rw [hsp,hsm]
  have he : Complex.I * (clock p : ℂ) *
      ((((p : ℂ)-1)*Fintype.card ι - (p : ℂ)*weight v k) +
        ch k.2 u + ch k.2 (-u)) =
      Complex.I * (clock p : ℂ) * (((p : ℂ)-1)*Fintype.card ι) +
      Complex.I * (clock p : ℂ) * (-(p : ℂ)*weight v k) +
      Complex.I * (clock p : ℂ) * (ch k.2 u + ch k.2 (-u)) := by ring
  rw [he,Complex.exp_add,Complex.exp_add,exp_weight,hw k]
  rw [gamma,multPhase,ch_eq_chi (-e k.2) k.1,dot_neg_left]

#print axioms actual_flat
end BentPhase
