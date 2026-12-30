import CyclicGraph
import Mathlib.Combinatorics.SimpleGraph.Cayley
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected

/-! Readout on Mathlib simple graphs. Nonzero transition amplitudes imply
reachability for any finite graph, without assumptions on its spectrum. -/
noncomputable section
open SimpleGraph BentCayleyBridge CyclicGraph BentPhase CyclePilotMatrix
namespace GraphReadout
variable {V : Type*} [Fintype V] [DecidableEq V]

open scoped Matrix.Norms.Operator in
lemma entry_zero (G : SimpleGraph V) [DecidableRel G.Adj] (i j : V)
    (h : ¬G.Reachable i j) (t : ℝ) :
    evolution (G.adjMatrix ℂ) t i j = 0 := by
  let A := (Complex.I * (t : ℂ)) • G.adjMatrix ℂ
  have hp (m : ℕ) : (A ^ m) i j = 0 := by
    induction m generalizing j with
    | zero =>
      have hij : i ≠ j := by rintro rfl; exact h (Reachable.refl _)
      simp [hij]
    | succ m ih =>
      rw [pow_succ,Matrix.mul_apply]
      apply Finset.sum_eq_zero
      intro k _
      by_cases hk : G.Adj k j
      · rw [ih k (fun h' => h (h'.trans hk.reachable)),zero_mul]
      · simp [A,adjMatrix_apply,hk]
  have hc : IsClosed {B : Matrix V V ℂ | B i j = 0} :=
    isClosed_eq ((continuous_id (X:=Matrix V V ℂ)).matrix_elem i j) continuous_const
  apply hc.mem_of_tendsto (NormedSpace.exp_series_hasSum_exp' (𝕂:=ℂ) A)
  apply Filter.Eventually.of_forall
  intro s
  change (∑ m ∈ s, ((m.factorial : ℂ)⁻¹) • A^m) i j = 0
  rw [Matrix.sum_apply]
  simp [hp]

theorem connected_of_full (G : SimpleGraph V) [DecidableRel G.Adj] [Nonempty V]
    (t : ℝ) (h : ∀ i j, evolution (G.adjMatrix ℂ) t i j ≠ 0) : G.Connected := by
  refine ⟨fun i j => ?_⟩
  by_contra hn
  exact h i j (entry_zero G i j hn t)

variable {p n : ℕ} [Fact p.Prime] [NeZero n]

abbrev graph (p n : ℕ) [Fact p.Prime] [NeZero n] :=
  SimpleGraph.addCayley (↑(S p n) : Set (W p n))

lemma adj_iff (hn : 3 ≤ n) (i j : W p n) :
    (graph p n).Adj i j ↔ j-i ∈ S p n := by
  rw [graph,addCayley_adj]
  simp only [Finset.mem_coe, ← sub_eq_neg_add]
  constructor
  · rintro ⟨_,h|h⟩
    · exact h
    · simpa only [neg_sub] using symmetric h
  · intro h
    refine ⟨?_,Or.inl h⟩
    rintro rfl
    rw [sub_self] at h
    exact zero_not_mem hn h

theorem adj_eq (hn : 3 ≤ n) :
    (graph p n).adjMatrix ℂ = CayleyPhysical.adj (S p n) := by
  ext i j
  simp only [adjMatrix_apply,adj_iff hn,CayleyPhysical.adj]

theorem mixing (hp : 2 < p) (hn : 3 ≤ n) (i j : W p n) :
    ‖evolution ((graph p n).adjMatrix ℂ) (clock p) i j‖^2 =
      1 / (Fintype.card (W p n) : ℝ) := by
  rw [adj_eq hn, global_flat hp hn]
  simp [Fintype.card_prod,Fintype.card_fin,ZMod.card,pow_two,one_div]

theorem connected (hp : 2 < p) (hn : 3 ≤ n) : (graph p n).Connected := by
  apply connected_of_full _ (clock p)
  intro i j hij
  have he := mixing hp hn i j
  rw [hij,norm_zero,zero_pow (by decide : 2 ≠ 0)] at he
  exact (ne_of_gt (by positivity : 0 < 1 / (Fintype.card (W p n) : ℝ))) he.symm

#print axioms connected_of_full
#print axioms mixing
#print axioms connected
end GraphReadout

