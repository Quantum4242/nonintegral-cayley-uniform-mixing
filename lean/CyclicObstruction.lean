import CyclicGraph
import CayleyPhysicalEigen
import BentIrrational
import Mathlib.NumberTheory.Niven

/-! An actual irrational adjacency eigenvalue and an actual infinite-order
eigenvalue of the propagator at the same positive time. -/
noncomputable section
open Finset AddChar BentFourier BentCayleyBridge BentSpectrum BentPhase CyclicLines CyclicGraph
open CayleyPhysical CayleyPhysicalEigen
namespace CyclicObstruction
variable {p n : ℕ} [Fact p.Prime] [NeZero n]

theorem irrational_cosine (hp : 5 ≤ p) : Irrational (2 * Real.cos (2 * Real.pi / p)) := by
  have hodd : Nat.Coprime 2 p := Nat.coprime_two_left.mpr
    ((Fact.out : p.Prime).odd_of_ne_two (by omega))
  have hd : ((2 : ℚ) / p).den = p := by
    have h := Rat.den_div_eq_of_coprime (a:=2) (b:=(p:ℤ)) (by omega)
      (by simpa using hodd)
    push_cast at h
    exact Int.ofNat_injective h
  have h := irrational_cos_rat_mul_pi (r := (2 : ℚ) / p) (by rw [hd]; omega)
  push_cast at h
  rw [div_mul_eq_mul_div] at h
  simpa using h.natCast_mul (by decide : (2 : ℕ) ≠ 0)

theorem pair_value :
    pairch (w p n) (w p n) + pairch (w p n) (-(w p n)) =
      ((2 * Real.cos (2 * Real.pi / p) : ℝ) : ℂ) := by
  have ha : pdot (w p n) (w p n) = 1 := by
    simp [pdot,w,u,axis,dot]
  have hb : pdot (w p n) (-(w p n)) = -1 := by
    simp [pdot,w,u,axis,dot]
  rw [pairch_eq_chi,pairch_eq_chi,ha,hb]
  have h1 := ZMod.stdAddChar_coe (N:=p) 1
  have h2 := ZMod.stdAddChar_coe (N:=p) (-1)
  push_cast at h1 h2 ⊢
  unfold chi
  rw [h1,h2,Complex.two_cos]
  congr 2 <;> ring

def offset (p n : ℕ) [Fact p.Prime] [NeZero n] : ℤ :=
  ((p : ℤ)-1) * Fintype.card (Dirs p n) - (p : ℤ) * weight v (w p n)

def ev (p n : ℕ) [Fact p.Prime] [NeZero n] : ℝ :=
  (offset p n : ℝ) + 2 * Real.cos (2 * Real.pi / p)

lemma witness_eq (hp : 5 ≤ p) (hn : 3 ≤ n) :
    lam pairch (S p n) (w p n) = (ev p n : ℂ) := by
  rw [S,spectrum_weight v _ _ (CyclicGraph.injective (by omega) hn),add_assoc,
    pair_value,ev,Complex.ofReal_add]
  unfold offset
  push_cast
  rfl

lemma irrational_ev (hp : 5 ≤ p) : Irrational (ev p n) :=
  (irrational_cosine hp).intCast_add _

lemma phase_infinite (hp : 5 ≤ p) (m : ℕ) (hm : m ≠ 0) :
    Complex.exp (Complex.I * (clock p : ℂ) * (ev p n : ℂ)) ^ m ≠ 1 := by
  have ht : clock p = 2 * Real.pi / ((p^2 : ℕ) : ℝ) := by simp [clock]
  rw [ht]
  exact BentIrrational.no_positive_power (irrational_ev hp) _ m (by positivity) hm

lemma trivial_value : pairch (w p n) 0 = 1 := by simp [pairch,ch]

set_option maxHeartbeats 850000 in
theorem witnesses (hp : 5 ≤ p) (hn : 3 ≤ n) :
    (∃ x : W p n → ℂ, x ≠ 0 ∧ (adj (S p n)).mulVec x = (ev p n : ℂ) • x) ∧
    (∃ y : W p n → ℂ, y ≠ 0 ∧
      (CyclePilotMatrix.evolution (adj (S p n)) (clock p)).mulVec y =
        Complex.exp (Complex.I * (clock p : ℂ) * (ev p n : ℂ)) • y) := by
  rw [← witness_eq hp hn]
  exact ⟨adjacency_eigenvector (W:=W p n) pairch pairch_add (S p n) (w p n) trivial_value,
    evolution_eigenvector (W:=W p n) pairch pairch_add pairch_symm pairch_neg pairch_sum
      (S p n) (clock p) (w p n) trivial_value⟩

#print axioms irrational_ev
#print axioms phase_infinite
#print axioms witnesses
end CyclicObstruction

