import Mathlib

open Finset

variable {n : ℕ}

def obstructionClass (γ : Fin n → Fin n → ℕ) (interfaces : Finset (Fin n × Fin n)) : ℕ :=
  interfaces.sum (fun e => γ e.1 e.2)

def sheafCondition (compatible : Fin n → Fin n → Prop) (interfaces : Finset (Fin n × Fin n)) : Prop :=
  ∀ e ∈ interfaces, compatible e.1 e.2

def canonicalCompatible (γ : Fin n → Fin n → ℕ) (i j : Fin n) : Prop :=
  γ i j = 0

theorem obstruction_zero_iff_all_zero
    (γ : Fin n → Fin n → ℕ)
    (interfaces : Finset (Fin n × Fin n)) :
    obstructionClass γ interfaces = 0 ↔ ∀ e ∈ interfaces, γ e.1 e.2 = 0 := by
  unfold obstructionClass
  exact Finset.sum_eq_zero_iff