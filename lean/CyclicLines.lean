import BentPhase

/-! Explicit unweighted line packing on two blocks of a prime vector space.
The first block records an oriented edge of a cycle. The second block records
the slope and the copy. No certificate table enters the proof. -/
noncomputable section
open Finset BentFourier BentCayleyBridge BentSpectrum BentPhase BentLineIdentity
namespace CyclicLines
variable {p n : ℕ} [Fact p.Prime] [NeZero n]

abbrev Copies (p : ℕ) [NeZero p] := Σ a : ZMod p, Fin (-a).val
abbrev Dirs (p n : ℕ) [NeZero p] := Fin n × Copies p × ZMod p

def axis (i : Fin n) (a : ZMod p) : V p n := fun j => if j = i then a else 0

def v (d : Dirs p n) : W p n :=
  let i := d.1
  let a := d.2.1.1
  let r : ZMod p := d.2.1.2.val
  let t := d.2.2
  (axis (i+1) 1 + axis i t, axis (i+1) a + axis i (r + t*a))

lemma shift_ne (hn : 3 ≤ n) (i : Fin n) : i+1 ≠ i := by
  have ho : (1 : Fin n) ≠ 0 := by
    apply Fin.ne_of_val_ne
    change 1 % n ≠ 0
    rw [Nat.mod_eq_of_lt (by omega)]
    decide
  exact fun h => ho (add_left_cancel (show i+1=i+0 by simpa using h))

lemma shift_twice (hn : 3 ≤ n) (i : Fin n) : i+1+1 ≠ i := by
  have ht : (1+1 : Fin n) ≠ 0 := by
    apply Fin.ne_of_val_ne
    change (1 % n + 1 % n) % n ≠ 0
    rw [Nat.mod_eq_of_lt (show 1 < n by omega), Nat.mod_eq_of_lt (by omega)]
    decide
  rw [add_assoc]
  exact fun h => ht (add_left_cancel (show i+(1+1)=i+0 by simpa using h))

omit [NeZero n] in
lemma dot_axis (x : V p n) (i : Fin n) (a : ZMod p) :
    dot x (axis i a) = x i * a := by simp [dot,axis,mul_ite]

omit [NeZero n] in
lemma dot_plus (x y z : V p n) : dot x (y+z) = dot x y + dot x z := by
  simp [dot,mul_add,sum_add_distrib]

lemma eval_dir (k : W p n) (i : Fin n) (a : ZMod p) (r : Fin (-a).val) (t : ZMod p) :
    pdot k (v (i,⟨a,r⟩,t)) =
      (k.1 (i+1) + k.2 (i+1)*a + k.2 i * r.val) + t * (k.1 i + a*k.2 i) := by
  simp only [pdot,v,dot_plus,dot_axis]
  ring

theorem identity (hp : 2 < p) (k : W p n) :
    (weight v k : ZMod p) = dot k.1 ((Equiv.inv (V p n)) k.2) := by
  have cast_b (z : ZMod p) : ((if z=0 then 0 else 1 : ℕ) : ZMod p) = b z := by
    simp [b]
  unfold weight dot
  rw [Nat.cast_sum]
  simp_rw [cast_b]
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro i _
  change _ = k.1 i * (k.2 i)⁻¹
  rw [← inverse_pairing hp,Fintype.sum_prod_type,Fintype.sum_sigma]
  apply sum_congr rfl
  intro a _
  simp_rw [eval_dir,plane_replacement]
  simp [nsmul_eq_mul]

theorem first_ne (hn : 3 ≤ n) (d : Dirs p n) (c : ZMod p) (hc : c ≠ 0) :
    (scale c (v d)).1 ≠ 0 := by
  intro h
  have he := congrFun h (d.1+1)
  simp [v,scale,axis,shift_ne hn,hc] at he

lemma decode (hn : 3 ≤ n) (d f : Dirs p n) (c e : ZMod p) (hc : c ≠ 0)
    (h : scale c (v d) = scale e (v f)) : d.1 = f.1 ∨ d.1 + 1 = f.1 := by
  by_contra! he
  have hx := congrFun (congrArg Prod.fst h) (d.1+1)
  simp [v,scale,axis,shift_ne hn,he.1,he.2,hc] at hx

theorem unique (hn : 3 ≤ n) (d f : Dirs p n) (c e : ZMod p) (hc : c ≠ 0) (he : e ≠ 0)
    (h : scale c (v d) = scale e (v f)) : d = f ∧ c = e := by
  have hij : d.1 = f.1 := by
    rcases decode hn d f c e hc h with h₁|h₁
    · exact h₁
    rcases decode hn f d e c he h.symm with h₂|h₂
    · exact h₂.symm
    exact (shift_twice hn d.1 (by rw [h₁,h₂])).elim
  rcases d with ⟨i,⟨a,r⟩,t⟩
  rcases f with ⟨j,⟨b,u⟩,z⟩
  change i=j at hij
  subst j
  have hx := congrArg Prod.fst h
  have hy := congrArg Prod.snd h
  have hc' := congrFun hx (i+1)
  simp [scale,v,axis,shift_ne hn] at hc'
  subst e
  have ht := congrFun hx i
  have ha := congrFun hy (i+1)
  have hr := congrFun hy i
  simp [scale,v,axis,shift_ne hn,(shift_ne hn i).symm,hc] at ht ha hr
  subst z
  subst b
  have hr' : (r.val : ZMod p) = u.val := by simpa [hc] using hr
  have hu : r = u := Fin.ext (by
    have H := congrArg ZMod.val hr'
    rwa [ZMod.val_natCast_of_lt (r.isLt.trans (ZMod.val_lt _)),
         ZMod.val_natCast_of_lt (u.isLt.trans (ZMod.val_lt _))] at H)
  subst u
  exact ⟨rfl,rfl⟩

#print axioms identity
#print axioms unique
end CyclicLines

