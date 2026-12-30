module
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Tactic.FinCases

public section
noncomputable section
open Finset AddChar ZMod
open scoped BigOperators
namespace BentFourier

variable {p : ℕ} [NeZero p]

abbrev V (p n : ℕ) := Fin n → ZMod p

abbrev chi (a : ZMod p) : ℂ := stdAddChar a

theorem scalar_sum (t : ZMod p) :
    ∑ k : ZMod p, chi (t*k) = if t = 0 then (p : ℂ) else 0 := by
  split_ifs with h
  · simp [h, ZMod.card]
  · exact sum_eq_zero_of_ne_one (isPrimitive_stdAddChar p h)

def ch {n : ℕ} (a x : V p n) : ℂ := ∏ i, chi (a i * x i)

theorem vector_sum {n : ℕ} (a : V p n) :
    ∑ x : V p n, ch a x = if a = 0 then (p : ℂ)^n else 0 := by
  classical
  unfold ch
  rw [← Fintype.prod_sum (fun i (z : ZMod p) => chi (a i * z))]
  simp_rw [scalar_sum]
  split_ifs with h
  · simp [h]
  · have hex : ∃ i, a i ≠ 0 := by
      by_contra! hz
      apply h
      funext i
      exact hz i
    obtain ⟨i,hi⟩ := hex
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])

theorem ch_norm {n : ℕ} (a x : V p n) : ‖ch a x‖ = 1 := by
  unfold ch
  rw [norm_prod]
  simp [ZMod.stdAddChar_apply]

theorem Fourier_select {n : ℕ} (e : V p n ≃ V p n) (g : V p n → ℂ)
    (a b : V p n) :
    (∑ y : V p n, ∑ x : V p n, ch (a-e y) x * (ch b y * g y)) =
      (p : ℂ)^n * (ch b (e.symm a) * g (e.symm a)) := by
  classical
  simp_rw [← sum_mul, vector_sum, sub_eq_zero, ite_mul,
    zero_mul]
  have sel (y : V p n) : a = e y ↔ y = e.symm a := by
    constructor
    · intro h
      exact e.injective (by simpa using h.symm)
    · intro h
      rw [h, e.apply_symm_apply]
  simp_rw [sel]
  simp

theorem Fourier_flat {n : ℕ} (e : V p n ≃ V p n) (g : V p n → ℂ)
    (hg : ∀ y, ‖g y‖ = 1) (a b : V p n) :
    ‖∑ y : V p n, ∑ x : V p n, ch (a-e y) x * (ch b y * g y)‖ = (p : ℝ)^n := by
  rw [Fourier_select, norm_mul, norm_mul, ch_norm, hg]
  simp

#print axioms vector_sum
#print axioms Fourier_select
#print axioms Fourier_flat
end BentFourier
