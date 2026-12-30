import GraphReadout
import CyclicObstruction

/-! A single end-to-end statement answering Godsil–Zhan Q3 and
Coutinho–Guo OP 3.1 negatively. The graph is Mathlib's additive Cayley
graph, the matrix is its adjacency matrix, and the evolution is the
actual complex matrix exponential. No numerical or spectral hypothesis. -/
noncomputable section
open BentCayleyBridge BentPhase CyclicGraph CyclicObstruction GraphReadout
namespace CayleyAnswer
variable {p n : ℕ} [Fact p.Prime] [NeZero n]

theorem counterexample_family (hp : 5 ≤ p) (hn : 3 ≤ n) :
    (graph p n).Connected ∧
    0 ∉ S p n ∧
    (∀ z ∈ S p n, -z ∈ S p n) ∧
    (S p n).card = n * (p * (p-1) / 2 * p) * (p-1) + 2 ∧
    0 < clock p ∧
    (∀ i j : W p n,
      ‖NormedSpace.exp ((Complex.I * (clock p : ℂ)) •
        (graph p n).adjMatrix ℂ) i j‖^2 = 1 / (Fintype.card (W p n) : ℝ)) ∧
    ∃ l : ℝ, Irrational l ∧
      (∃ x : W p n → ℂ, x ≠ 0 ∧
        ((graph p n).adjMatrix ℂ).mulVec x = (l : ℂ) • x) ∧
      (∃ y : W p n → ℂ, y ≠ 0 ∧
        (NormedSpace.exp ((Complex.I * (clock p : ℂ)) •
          (graph p n).adjMatrix ℂ)).mulVec y =
          Complex.exp (Complex.I * (clock p : ℂ) * (l : ℂ)) • y) ∧
      ∀ k : ℕ, k ≠ 0 →
        Complex.exp (Complex.I * (clock p : ℂ) * (l : ℂ)) ^ k ≠ 1 := by
  have hp' : 2 < p := by omega
  have ht : 0 < clock p := by unfold clock; positivity
  obtain ⟨ha, hu⟩ := CyclicObstruction.witnesses (n:=n) hp hn
  refine ⟨GraphReadout.connected hp' hn, zero_not_mem hn, fun z hz => symmetric hz,
    degree hp' hn, ht, ?_, ev p n, irrational_ev hp, ?_, ?_, phase_infinite hp⟩
  · intro i j
    exact GraphReadout.mixing hp' hn i j
  · rw [GraphReadout.adj_eq hn]
    exact ha
  · rw [GraphReadout.adj_eq hn]
    exact hu

#print axioms counterexample_family
end CayleyAnswer
