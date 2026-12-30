import CyclicLines

/-! Zero exclusion, symmetry, degree and global mixing for the exact connection set. -/
noncomputable section
open Finset BentFourier BentCayleyBridge BentSpectrum BentPhase CyclicLines
namespace CyclicGraph
variable {p n : ℕ} [Fact p.Prime] [NeZero n]

def u (p n : ℕ) [Fact p.Prime] [NeZero n] : V p n := axis 0 1
def w (p n : ℕ) [Fact p.Prime] [NeZero n] : W p n := (0, u p n)
def S (p n : ℕ) [Fact p.Prime] [NeZero n] : Finset (W p n) :=
  univ.image (conn v (w p n))

lemma distinct (hp : 2 < p) : w p n ≠ -w p n := by
  intro h
  have ht := congrFun (congrArg Prod.snd h) 0
  simp [w,u,axis] at ht
  have hz : ((2 : ℕ) : ZMod p) = 0 := by
    rw [Nat.cast_two,← one_add_one_eq_two]
    exact eq_neg_iff_add_eq_zero.mp ht
  exact Nat.not_dvd_of_pos_of_lt (by decide) hp ((ZMod.natCast_eq_zero_iff 2 p).mp hz)

lemma disjoint (hn : 3 ≤ n) (d : Dirs p n) (c : {a : ZMod p // a≠0}) (b : Bool) :
    conn v (w p n) (.inl (d,c)) ≠ conn v (w p n) (.inr b) := by
  intro h
  apply first_ne hn d c.val c.property
  cases b <;> simpa [conn,w] using congrArg Prod.fst h

theorem injective (hp : 2 < p) (hn : 3 ≤ n) :
    Function.Injective (conn v (w p n)) := by
  rintro (⟨d,c⟩|a) (⟨f,e⟩|b) h
  · obtain ⟨rfl,he⟩ := unique hn d f c.val e.val c.property e.property h
    rw [Subtype.ext he]
  · exact (disjoint hn d c b h).elim
  · exact (disjoint hn f e a h.symm).elim
  · cases a <;> cases b <;> simp [conn,distinct (n:=n) hp,(distinct (n:=n) hp).symm] at *

theorem zero_not_mem (hn : 3 ≤ n) : 0 ∉ S p n := by
  intro h
  obtain ⟨⟨d,c⟩|b,_,he⟩ := mem_image.mp h
  · exact first_ne hn d c.val c.property (congrArg Prod.fst he)
  · have hy := congrFun (congrArg Prod.snd he) 0
    cases b <;> simp [conn,w,u,axis] at hy

theorem symmetric {z : W p n} (h : z ∈ S p n) : -z ∈ S p n := by
  obtain ⟨⟨d,c⟩|b,_,rfl⟩ := mem_image.mp h
  · refine mem_image.mpr ⟨.inl (d,⟨-c.val,neg_ne_zero.mpr c.property⟩),mem_univ _,?_⟩
    ext i <;> simp [conn,scale]
  · refine mem_image.mpr ⟨.inr (!b),mem_univ _,?_⟩
    cases b <;> simp [conn]

lemma copies_card (p : ℕ) [NeZero p] :
    Fintype.card (Copies p) = p * (p-1) / 2 := by
  let e : ZMod p ≃ Fin p :=
    (Equiv.neg _).trans { toFun := fun a => ⟨a.val,a.val_lt⟩
                          invFun := fun i => i.val
                          left_inv := fun a => ZMod.natCast_zmod_val a
                          right_inv := fun i => Fin.ext (ZMod.val_natCast_of_lt i.isLt) }
  rw [Fintype.card_sigma]
  simp only [Fintype.card_fin]
  rw [Fintype.sum_equiv e (fun a => (-a).val) (fun i => i.val) (fun _ => rfl),
    Fin.sum_univ_eq_sum_range (fun i => i) p, sum_range_id]

theorem degree (hp : 2 < p) (hn : 3 ≤ n) :
    (S p n).card = n * (p * (p-1) / 2 * p) * (p-1) + 2 := by
  have h : Fintype.card {a : ZMod p // a ≠ 0} = p-1 := by
    rw [Fintype.card_subtype_compl (fun a : ZMod p => a = 0), Fintype.card_subtype_eq,
      ZMod.card]
  rw [S,card_image_of_injective _ (injective hp hn),card_univ,Fintype.card_sum,
    Fintype.card_prod, h, Fintype.card_bool]
  rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_prod,copies_card,ZMod.card]

theorem global_flat (hp : 2 < p) (hn : 3 ≤ n) (i j : W p n) :
    ‖CyclePilotMatrix.evolution (CayleyPhysical.adj (S p n)) (clock p) i j‖ =
      ((p : ℝ)^n)⁻¹ :=
  actual_flat v (u p n) (Equiv.inv _) (injective hp hn) (CyclicLines.identity hp) i j

#print axioms zero_not_mem
#print axioms symmetric
#print axioms degree
#print axioms global_flat
end CyclicGraph

