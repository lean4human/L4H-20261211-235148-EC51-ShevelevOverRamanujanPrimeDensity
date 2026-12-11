import Mathlib

def wishpool_target_prop : Prop :=
  let isOverRamanujan (p : ℕ) : Prop :=
    p.Prime ∧ 5 ≤ p ∧ ∃ a b : ℕ,
      a.Prime ∧ b.Prime ∧ 2 * a < p ∧ p < 2 * b ∧
      (∀ t : ℕ, a < t → t < b → ¬t.Prime) ∧
      ∃ q : ℕ, q.Prime ∧ p < q ∧ q < 2 * b
  let overRamanujanCount (cutoff : ℕ) : ℕ := by
    classical
    exact ((Finset.range (cutoff + 1)).filter isOverRamanujan).card
  ∀ ε : ℝ, 0 < ε → ∃ X : ℝ, 2 ≤ X ∧ ∀ x : ℝ, X ≤ x →
    let cutoff := Nat.floor x
    |(overRamanujanCount cutoff : ℝ) / (Nat.primeCounting cutoff : ℝ) -
      (1 - Real.exp (-(1 : ℝ)))| < ε
