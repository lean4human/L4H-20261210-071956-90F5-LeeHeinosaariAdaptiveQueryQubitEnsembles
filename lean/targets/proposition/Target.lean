import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

abbrev AdaptiveQueryTarget.Q2 := Matrix (Fin 2) (Fin 2) ℂ

/-- Nonnegative normalized priors and qubit density matrices. -/
def AdaptiveQueryTarget.IsEnsemble {n : ℕ} (q : Fin n → ℝ) (ρ : Fin n → AdaptiveQueryTarget.Q2) : Prop :=
  (∀ x, 0 ≤ q x) ∧ ∑ x, q x = 1 ∧
    ∀ x, (ρ x).PosSemidef ∧ trace (ρ x) = 1

/-- A finite positive operator-valued measure. -/
def AdaptiveQueryTarget.IsPOVM {ι : Type} [Fintype ι] (M : ι → AdaptiveQueryTarget.Q2) : Prop :=
  (∀ z, (M z).PosSemidef) ∧ ∑ z, M z = 1

def AdaptiveQueryTarget.cell {n : ℕ} (X : Finset (Fin n)) (ℓ : Fin 2) : Finset (Fin n) :=
  if ℓ = 0 then X else Xᶜ

/-- Each nonempty cell has its own normalized POVM; an empty cell contributes nothing. -/
def AdaptiveQueryTarget.IsPreStrategy {n : ℕ} (X : Finset (Fin n)) (M : Fin 2 → Fin n → AdaptiveQueryTarget.Q2) : Prop :=
  ∀ ℓ, (∀ x ∈ AdaptiveQueryTarget.cell X ℓ, (M ℓ x).PosSemidef) ∧
    ((AdaptiveQueryTarget.cell X ℓ).Nonempty → ∑ x ∈ AdaptiveQueryTarget.cell X ℓ, M ℓ x = 1)

/-- The success value of a pre-measurement query, including its prior weights. -/
noncomputable def AdaptiveQueryTarget.preValue {n : ℕ} (q : Fin n → ℝ) (ρ : Fin n → AdaptiveQueryTarget.Q2)
    (X : Finset (Fin n)) (M : Fin 2 → Fin n → AdaptiveQueryTarget.Q2) : ℝ :=
  ∑ ℓ, ∑ x ∈ AdaptiveQueryTarget.cell X ℓ, q x * (trace (ρ x * M ℓ x)).re

/-- The supremum over all binary partitions and their cell measurements. -/
noncomputable def AdaptiveQueryTarget.Ppre {n : ℕ} (q : Fin n → ℝ) (ρ : Fin n → AdaptiveQueryTarget.Q2) : ℝ :=
  sSup {v | ∃ X M, AdaptiveQueryTarget.IsPreStrategy X M ∧ v = AdaptiveQueryTarget.preValue q ρ X M}

/-- The query and the two guesses can depend on the observed POVM outcome. -/
def AdaptiveQueryTarget.IsAdaptiveStrategy {n m : ℕ} (M : Fin m → AdaptiveQueryTarget.Q2)
    (P : Fin m → Finset (Fin n)) (f : Fin m → Fin 2 → Fin n) : Prop :=
  AdaptiveQueryTarget.IsPOVM M ∧ ∀ z ℓ, f z ℓ ∈ AdaptiveQueryTarget.cell (P z) ℓ

/-- The success value of an adaptive post-measurement query. -/
noncomputable def AdaptiveQueryTarget.adaptiveValue {n m : ℕ} (q : Fin n → ℝ) (ρ : Fin n → AdaptiveQueryTarget.Q2)
    (M : Fin m → AdaptiveQueryTarget.Q2) (f : Fin m → Fin 2 → Fin n) : ℝ :=
  ∑ z, ∑ ℓ, q (f z ℓ) * (trace (ρ (f z ℓ) * M z)).re

/-- The proposed absence of adaptive advantage for every qubit ensemble of size at least four. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 4 ≤ n → ∀ (q : Fin n → ℝ) (ρ : Fin n → AdaptiveQueryTarget.Q2), AdaptiveQueryTarget.IsEnsemble q ρ →
    ∀ (m : ℕ) (M : Fin m → AdaptiveQueryTarget.Q2) (P : Fin m → Finset (Fin n))
      (f : Fin m → Fin 2 → Fin n), AdaptiveQueryTarget.IsAdaptiveStrategy M P f →
        AdaptiveQueryTarget.adaptiveValue q ρ M f ≤ AdaptiveQueryTarget.Ppre q ρ
