import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Nat.Log

/-!
# Popular elements in cross-intersecting families

Source — https://mathoverflow.net/questions/106542

For fixed constants in the logarithmic rank and polynomial size bounds,
the question asks whether the maximum popularity times the rank bound tends
to infinity as that bound tends to infinity. The natural logarithmic bound
can equivalently be expressed with the integer base-two logarithm. The optional
extra assumption in the source asks that the two families additionally be dual.
-/

namespace OMA.S_mo_106542

def SpernerCover {V : Type} (family : Finset (Finset V)) : Prop :=
  (∀ x : V, ∃ A ∈ family, x ∈ A) ∧
  (∀ A ∈ family, ∀ B ∈ family, A ⊆ B → A = B)

def frequency {V : Type} [DecidableEq V] (family : Finset (Finset V)) (x : V) : ℕ :=
  (family.filter fun A => x ∈ A).card

theorem main :
    ∀ C K d M : ℕ, ∃ t₀ : ℕ,
      ∀ (V : Type) [Fintype V] [DecidableEq V] (t : ℕ)
        (T S : Finset (Finset V)),
        t₀ ≤ t → 0 < t → t ≤ C * Nat.log 2 (Fintype.card V) →
        SpernerCover T → SpernerCover S →
        (∀ A ∈ T, A.card ≤ t) → (∀ B ∈ S, B.card ≤ t) →
        (∀ A ∈ T, ∀ B ∈ S, ∃ x ∈ A, x ∈ B) →
        T.card + S.card ≤ K * Fintype.card V ^ d →
        ∃ x : V, M * T.card ≤ t * frequency T x ∨
          M * S.card ≤ t * frequency S x := by
  sorry

end OMA.S_mo_106542
