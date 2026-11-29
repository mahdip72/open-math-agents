import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Polynomial upper bounds for universal edge labeling

Source — https://mathoverflow.net/questions/169045

An orientation assigns each edge a head from its two endpoints. A single
positive-integer labeling must distinguish the sums entering adjacent vertices
in every orientation. The question asks for a polynomial upper bound on the
largest label in terms of the maximum degree.
-/

namespace OMA.S_mo_169045

open scoped Classical

noncomputable def incomingSum {n : ℕ} (G : SimpleGraph (Fin n))
    (head : Sym2 (Fin n) → Fin n) (label : Sym2 (Fin n) → ℕ) (v : Fin n) : ℕ :=
  ∑ e ∈ G.edgeFinset.filter (fun e => head e = v), label e

theorem main :
    ∃ p : Polynomial ℝ, ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      ∃ label : Sym2 (Fin n) → ℕ,
        (∀ e ∈ G.edgeSet, 1 ≤ label e ∧ (label e : ℝ) ≤ p.eval (G.maxDegree : ℝ)) ∧
        ∀ head : Sym2 (Fin n) → Fin n, (∀ e ∈ G.edgeSet, head e ∈ e) →
          ∀ u v, G.Adj u v → incomingSum G head label u ≠ incomingSum G head label v := by
  sorry

end OMA.S_mo_169045
