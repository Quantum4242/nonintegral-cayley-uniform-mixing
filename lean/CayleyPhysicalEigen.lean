import CayleyPhysical

noncomputable section
open Finset
open scoped BigOperators Matrix
namespace CayleyPhysicalEigen
open CayleyPhysical
variable {W : Type*} [Fintype W] [DecidableEq W] [AddCommGroup W]
variable (b : W → W → ℂ)
variable (badd : ∀ a x y, b a (x+y) = b a x * b a y)
variable (bsymm : ∀ a x, b a x = b x a)
variable (bneg : ∀ a x, b a (-x) = b (-a) x)
variable (bsum : ∀ a, ∑ x, b a x = if a=0 then (Fintype.card W : ℂ) else 0)

omit [Fintype W] [DecidableEq W] in
theorem nonzero_column (k : W) (hk : b k 0=1) : (fun i => b k i) ≠ 0 := by
  intro h
  have h0 := congrFun h 0
  simp [hk] at h0

include badd in
theorem adjacency_eigenvector (S : Finset W) (k : W) (hk : b k 0=1) :
    ∃ x : W → ℂ, x≠0 ∧ (adj S).mulVec x = lam b S k • x := by
  refine ⟨fun i => b k i, nonzero_column b k hk, ?_⟩
  funext i
  have he := congrArg (fun M : Matrix W W ℂ => M i k) (adj_mul_F b badd S)
  change (adj S * F b) i k = (F b * Matrix.diagonal (lam b S)) i k at he
  rw [Matrix.mul_diagonal] at he
  simpa [Matrix.mul_apply,Matrix.mulVec,dotProduct,
    F,Pi.smul_apply,smul_eq_mul,mul_comm] using he

include badd bsymm bneg bsum in
theorem evolution_eigenvector (S : Finset W) (t : ℝ) (k : W) (hk : b k 0=1) :
    ∃ x : W → ℂ, x≠0 ∧
      (CyclePilotMatrix.evolution (adj S) t).mulVec x =
        Complex.exp (Complex.I * (t:ℂ) * lam b S k) • x := by
  refine ⟨fun i => b k i, nonzero_column b k hk, ?_⟩
  let P := Matrix.diagonal (fun k => Complex.exp (Complex.I * (t:ℂ) * lam b S k))
  have hd := CyclePilotMatrix.evolution_diagonalized (adj S) (basis b badd bsymm bneg bsum)
    (lam b S) (diagonalization b badd bsymm bsum S) t
  have hm : CyclePilotMatrix.evolution (adj S) t * F b = F b * P := by
    rw [hd]
    change F b * P * G b * F b = _
    rw [mul_assoc (F b * P), GF b badd bsymm bneg bsum, mul_one]
  funext i
  have he := congrArg (fun M : Matrix W W ℂ => M i k) hm
  change (CyclePilotMatrix.evolution (adj S) t * F b) i k = (F b * Matrix.diagonal (fun k => Complex.exp (Complex.I * (t:ℂ) * lam b S k))) i k at he
  rw [Matrix.mul_diagonal] at he
  simpa [Matrix.mul_apply,Matrix.mulVec,dotProduct,
    F,Pi.smul_apply,smul_eq_mul,mul_comm] using he

#print axioms adjacency_eigenvector
#print axioms evolution_eigenvector
end CayleyPhysicalEigen
