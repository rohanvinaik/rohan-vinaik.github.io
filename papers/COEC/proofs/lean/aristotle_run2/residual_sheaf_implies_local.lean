import Mathlib

open Finset

variable {n : ℕ}

def obstructionClass (γ : Fin n → Fin n → ℕ) (interfaces : Finset (Fin n × Fin n)) : ℕ :=
  interfaces.sum (fun e => γ e.1 e.2)

def sheafCondition (compatible : Fin n → Fin n → Prop) (interfaces : Finset (Fin n × Fin n)) : Prop :=
  ∀ e ∈ interfaces, compatible e.1 e.2

def canonicalCompatible (γ : Fin n → Fin n → ℕ) (i j : Fin n) : Prop :=
  γ i j = 0

theorem sheaf_implies_local_objective
    (κLocal : Fin n → ℕ)
    (γ : Fin n → Fin n → ℕ)
    (interfaces : Finset (Fin n × Fin n))
    (hSheaf : sheafCondition (canonicalCompatible γ) interfaces) :
    Finset.univ.sum κLocal + obstructionClass γ interfaces = Finset.univ.sum κLocal := by
  unfold sheafCondition canonicalCompatible at hSheaf;
  unfold obstructionClass; aesop;