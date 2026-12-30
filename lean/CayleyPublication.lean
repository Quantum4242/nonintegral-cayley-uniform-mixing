import CayleyAnswer
import Mathlib.Combinatorics.SimpleGraph.Finite

/-! Explicit order and valency statements for the published graph.
The main counterexample does not require these bookkeeping corollaries. -/
noncomputable section
open BentCayleyBridge BentPhase CyclicGraph GraphReadout
namespace CayleyPublication
variable {p n : ℕ} [Fact p.Prime] [NeZero n]

omit [NeZero n] in
theorem order : Fintype.card (W p n) = p^(2*n) := by
  simp [Fintype.card_prod, Fintype.card_fin, ZMod.card, pow_mul, pow_two, mul_comm 2 n]

theorem valency (hp : 5 ≤ p) (hn : 3 ≤ n) (v : W p n) :
    ((graph p n).neighborSet v).ncard =
      n * (p * (p-1) / 2 * p) * (p-1) + 2 := by
  classical
  have h : (graph p n).neighborSet v = (fun z : W p n => v+z) '' (↑(S p n) : Set (W p n)) := by
    ext z
    rw [SimpleGraph.mem_neighborSet, adj_iff hn]
    constructor
    · intro hz
      exact ⟨z-v,hz,by abel_nf⟩
    · rintro ⟨a,ha,rfl⟩
      simpa [add_comm v a] using ha
  rw [h, Set.ncard_image_of_injective _ (fun _ _ h => add_left_cancel h),
    Set.ncard_coe_finset, degree (by omega) hn]

theorem example_order : Fintype.card (W 5 3) = 15625 := by
  let : Fact (Nat.Prime 5) := ⟨by decide⟩
  rw [order]
  norm_num

theorem example_valency (v : W 5 3) :
    letI : Fact (Nat.Prime 5) := ⟨by decide⟩
    ((graph 5 3).neighborSet v).ncard = 602 := by
  let : Fact (Nat.Prime 5) := ⟨by decide⟩
  rw [valency (by decide) (by decide)]

#print axioms example_valency
#print axioms order
#print axioms valency
#print axioms example_order
end CayleyPublication
