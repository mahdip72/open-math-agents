import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Monotone embeddings of a complete binary tree in a hypercube

Source — https://mathoverflow.net/questions/168099

Vertices of the tree are Boolean words of length at most d. A child appends a bit.
A hypercube vertex is the subset of coordinates carrying a one, so the order on
images of parent and child is strict inclusion. The proposed upper bound is one
larger than the least n whose cube has at least 2^d vertices of weight at least d.
The theorem states this in terms of the binomial tail, which is monotone in n.
-/

namespace OMA.S_mo_168099

abbrev TreeVertex (d : ℕ) := { w : List Bool // w.length ≤ d }

theorem main :
    ∀ d n : ℕ, 2 ^ d ≤ ∑ i ∈ Finset.Icc d n, n.choose i →
      ∃ embed : TreeVertex d ↪ Finset (Fin (n + 1)),
        ∀ (u v : TreeVertex d) (bit : Bool), v.1 = u.1 ++ [bit] → embed u ⊂ embed v := by
  sorry

end OMA.S_mo_168099
