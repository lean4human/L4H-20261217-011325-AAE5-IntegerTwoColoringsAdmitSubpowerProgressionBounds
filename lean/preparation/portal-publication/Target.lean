import Mathlib

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ color : ℤ → Fin 2,
      ¬ Set.Infinite {d : ℕ |
        0 < d ∧ ∃ length : ℕ,
          Real.rpow (d : ℝ) ε < (length : ℝ) ∧
          ∃ start : ℤ, ∀ i : ℕ, i < length →
            color (start + (i : ℤ) * (d : ℤ)) = color start}
