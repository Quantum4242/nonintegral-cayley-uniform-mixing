import BentFourier
import CyclePilotMatrix
import Mathlib.Tactic.Ring

/-! Exact adjacency and propagator bridge for a symmetric perfect bicharacter.
The underlying Hamiltonian is the ordinary 0/1 Cayley adjacency. -/
noncomputable section
open Finset
open scoped BigOperators
namespace CayleyPhysical

variable {W : Type*} [Fintype W] [DecidableEq W] [AddCommGroup W]
variable (b : W → W → ℂ)
variable (badd : ∀ a x y, b a (x+y) = b a x * b a y)
variable (bsymm : ∀ a x, b a x = b x a)
variable (bneg : ∀ a x, b a (-x) = b (-a) x)
variable (bsum : ∀ a, ∑ x, b a x = if a=0 then (Fintype.card W : ℂ) else 0)

def adj (S : Finset W) : Matrix W W ℂ := fun i j => if j-i ∈ S then 1 else 0
def lam (S : Finset W) (k : W) : ℂ := ∑ s ∈ S, b k s

def F : Matrix W W ℂ := fun i k => b k i
def G : Matrix W W ℂ := fun k j => (Fintype.card W : ℂ)⁻¹ * b k (-j)

include badd bsymm bsum in
theorem FG : F b * G b = (1 : Matrix W W ℂ) := by
  ext i j
  rw [Matrix.mul_apply]
  simp only [F,G]
  have hh (k : W) : b k i * ((Fintype.card W : ℂ)⁻¹ * b k (-j)) =
      (Fintype.card W : ℂ)⁻¹ * b (i-j) k := by
    rw [mul_left_comm, ← badd, ← sub_eq_add_neg, bsymm k]
  simp_rw [hh, ← mul_sum]
  rw [bsum, Matrix.one_apply]
  have hc : (Fintype.card W : ℂ) ≠ 0 := by exact_mod_cast (Fintype.card_ne_zero : Fintype.card W ≠ 0)
  by_cases h : i=j
  · simp [h,hc]
  · simp [h,sub_ne_zero.mpr h]

include badd bsymm bneg bsum in
theorem GF : G b * F b = (1 : Matrix W W ℂ) := by
  ext i j
  rw [Matrix.mul_apply]
  simp only [F,G]
  have hh (k : W) : ((Fintype.card W : ℂ)⁻¹ * b i (-k)) * b j k =
      (Fintype.card W : ℂ)⁻¹ * b (j-i) k := by
    rw [bneg,mul_assoc,bsymm (-i) k, bsymm j k,← badd,bsymm k]
    rw [sub_eq_add_neg,add_comm j]
  simp_rw [hh, ← mul_sum]
  rw [bsum, Matrix.one_apply]
  have hc : (Fintype.card W : ℂ) ≠ 0 := by exact_mod_cast (Fintype.card_ne_zero : Fintype.card W ≠ 0)
  by_cases h : i=j
  · simp [h,hc]
  · simp [h,sub_ne_zero.mpr (Ne.symm h)]

include badd bsymm bneg bsum in
def basis : (Matrix W W ℂ)ˣ := ⟨F b,G b,FG b badd bsymm bsum,GF b badd bsymm bneg bsum⟩

include badd in
theorem adj_mul_F (S : Finset W) : adj S * F b = F b * Matrix.diagonal (lam b S) := by
  ext i k
  rw [Matrix.mul_apply, Matrix.mul_diagonal]
  simp only [adj,F,lam,ite_mul,one_mul,zero_mul]
  have he := Fintype.sum_equiv (Equiv.addLeft i)
    (fun s : W => if s ∈ S then b k (i+s) else 0)
    (fun j : W => if j-i ∈ S then b k j else 0)
    (fun s => by
      change (if s ∈ S then b k (i+s) else 0) = (if (i+s)-i ∈ S then b k (i+s) else 0)
      simp [add_comm i s])
  rw [← he]
  calc
    (∑ s : W, if s ∈ S then b k (i+s) else 0) =
        ∑ s ∈ S, b k (i+s) := by
      rw [← Finset.sum_filter]
      congr 1
      ext s
      simp
    _ = b k i * ∑ s ∈ S, b k s := by
      simp_rw [badd, Finset.mul_sum]

include badd bsymm bsum in
theorem diagonalization (S : Finset W) :
    adj S = F b * Matrix.diagonal (lam b S) * G b := by
  rw [← adj_mul_F b badd S, mul_assoc, FG b badd bsymm bsum, mul_one]

include badd bsymm bneg bsum in
theorem evolution_entry (S : Finset W) (t : ℝ) (i j : W) :
    CyclePilotMatrix.evolution (adj S) t i j =
      ∑ k, F b i k * Complex.exp (Complex.I * (t : ℂ) * lam b S k) * G b k j :=
  CyclePilotMatrix.evolution_entry (adj S) (basis b badd bsymm bneg bsum)
    (lam b S) (diagonalization b badd bsymm bsum S) t i j

#print axioms diagonalization
#print axioms evolution_entry
end CayleyPhysical
