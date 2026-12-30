import BentCayleyBridge
import BentLineIdentity
import Mathlib.Algebra.Field.ZMod

noncomputable section
open Finset AddChar ZMod BentFourier BentCayleyBridge
open scoped BigOperators
namespace BentSpectrum
variable {p n : ℕ} [Fact p.Prime]

def dot (a x : V p n) : ZMod p := ∑ i, a i*x i
def pdot (k v : W p n) : ZMod p := dot k.1 v.1 + dot k.2 v.2

lemma chi_sum {ι : Type*} (s : Finset ι) (f : ι → ZMod p) :
    chi (∑ i ∈ s, f i) = ∏ i ∈ s, chi (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    simp [ha,map_add_eq_mul,ih]

lemma ch_eq_chi (a x : V p n) : ch a x = chi (dot a x) := by
  rw [dot,chi_sum]
  rfl

lemma pairch_eq_chi (k v : W p n) : pairch k v = chi (pdot k v) := by
  simp [pairch,pdot,ch_eq_chi,map_add_eq_mul]

def scale (c : ZMod p) (v : W p n) : W p n :=
    (fun i => c*v.1 i, fun i => c*v.2 i)

lemma pdot_scale (k v : W p n) (c : ZMod p) :
    pdot k (scale c v) = pdot k v * c := by
  unfold pdot dot scale
  rw [add_mul,Finset.sum_mul,Finset.sum_mul]
  apply congrArg₂ (· + ·) <;> apply Finset.sum_congr rfl <;> intro i hi <;> ring

/-- Sum of adjacency eigenvalues contributed by all nonzero points of one line. -/
theorem line_spectrum (k v : W p n) :
    (∑ a : ZMod p, if a=0 then 0 else pairch k (scale a v)) =
      if pdot k v=0 then (p : ℂ)-1 else -1 := by
  classical
  simp_rw [pairch_eq_chi,pdot_scale]
  have h (a : ZMod p) : (if a=0 then 0 else chi (pdot k v*a)) =
      chi (pdot k v*a) - (if a=0 then 1 else 0) := by
    by_cases ha : a=0 <;> simp [ha]
  simp_rw [h,sum_sub_distrib,scalar_sum]
  simp
  split_ifs <;> simp

/-- Finite line family, indexed without repetitions, and a single extra
antipodal pair. This is an actual finite connection set. -/
abbrev extraIndex (ι : Type*) := (ι × {a : ZMod p // a≠0}) ⊕ Bool

def conn {ι : Type*} (v : ι → W p n) (w : W p n) :
    extraIndex (p:=p) ι → W p n
  | Sum.inl (i,a) => scale a.1 (v i)
  | Sum.inr b => if b then w else -w

theorem line_family_spectrum {ι : Type*} [Fintype ι] [DecidableEq ι]
    (v : ι → W p n) (w k : W p n)
    (hinj : Function.Injective (conn v w)) :
    CayleyPhysical.lam pairch (Finset.univ.image (conn v w)) k =
      (∑ i : ι, if pdot k (v i)=0 then (p : ℂ)-1 else -1) +
        pairch k w + pairch k (-w) := by
  classical
  unfold CayleyPhysical.lam
  rw [Finset.sum_image (fun a _ b _ h => hinj h),Fintype.sum_sum_type,
    Fintype.sum_prod_type]
  simp only [conn]
  have h (i : ι) : ∑ a : {a : ZMod p // a≠0}, pairch k (scale a.1 (v i)) =
      if pdot k (v i)=0 then (p : ℂ)-1 else -1 := by
    rw [← line_spectrum k (v i)]
    have hf (a : ZMod p) : (if a=0 then 0 else pairch k (scale a (v i))) =
      if a≠0 then pairch k (scale a (v i)) else 0 := by
        by_cases ha : a=0 <;> simp [ha]
    simp_rw [hf]
    rw [← Finset.sum_filter]
    rw [← Finset.sum_subtype_eq_sum_filter]
    congr 1
    ext a
    simp
  simp_rw [h]
  simp [add_assoc,add_comm,add_left_comm]

#print axioms line_spectrum
#print axioms line_family_spectrum
end BentSpectrum
