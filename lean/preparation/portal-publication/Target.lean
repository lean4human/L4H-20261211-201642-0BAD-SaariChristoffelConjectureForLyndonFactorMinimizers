import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let isLyndon : {k : ℕ} → List (Fin k) → Prop :=
    fun {k} word =>
      word ≠ [] ∧
        ∀ u v : List (Fin k), u ≠ [] → v ≠ [] →
          word = u ++ v → word < v ++ u
  let factor : {k n : ℕ} → (Fin n → Fin k) → ℕ → ℕ → List (Fin k) :=
    fun {_ n} word start len => ((List.finRange n).map word).drop start |>.take len
  let lyndonOccurrences : {k n : ℕ} → (Fin n → Fin k) → Finset (ℕ × ℕ) :=
    fun {_ n} word =>
      (Finset.range n ×ˢ Finset.range (n + 1)).filter fun occurrence =>
        1 ≤ occurrence.2 ∧ occurrence.1 + occurrence.2 ≤ n ∧
          isLyndon (factor word occurrence.1 occurrence.2)
  let distinctLyndon : {k n : ℕ} → (Fin n → Fin k) → ℕ :=
    fun {_ _} word =>
      ((lyndonOccurrences word).image fun occurrence =>
        factor word occurrence.1 occurrence.2).card
  let christoffel : ℕ → (n : ℕ) → Fin n → Fin 2 :=
    fun p n i => if ((i : ℕ) + 1) * p / n - (i : ℕ) * p / n = 1 then 1 else 0
  exact ∀ (n : ℕ), n ≠ 6 →
    ∀ (k : ℕ) (word : Fin n → Fin k),
      isLyndon (List.ofFn word) →
      (∀ (j : ℕ) (other : Fin n → Fin j), isLyndon (List.ofFn other) →
        distinctLyndon word ≤ distinctLyndon other) →
      n = 1 ∨
        ∃ (p : ℕ) (a b : Fin k), 0 < p ∧ p < n ∧ Nat.Coprime p n ∧ a < b ∧
          ∀ i : Fin n, word i = (if christoffel p n i = 1 then b else a)
