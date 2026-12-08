import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Topology.Algebra.Polynomial

open Finset Polynomial SimpleGraph
open scoped Polynomial

/-- Coefficient `r` counts independent vertex sets of size `r`. -/
noncomputable def OboudiTreeComparability.independencePolynomial {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : ℝ[X] :=
  ∑ r ∈ range (n + 1), C ((G.indepSetFinset r).card : ℝ) * X ^ r

/-- Oboudi's weak comparison, on the closed interval from G's greatest real root. -/
def OboudiTreeComparability.GraphAtLeast {n : ℕ} (G H : SimpleGraph (Fin n))
    [DecidableRel G.Adj] [DecidableRel H.Adj] : Prop :=
  ∃ ξ : ℝ, IsGreatest {x | (independencePolynomial G).eval x = 0} ξ ∧
    ∀ x ∈ Set.Icc ξ 0, (independencePolynomial G).eval x ≤ (independencePolynomial H).eval x

open OboudiTreeComparability

/-- Oboudi, arXiv:1303.3222v1, §3, Conjecture 1. -/
def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n : ℕ) (G H : SimpleGraph (Fin n)), G.IsTree → H.IsTree →
    (GraphAtLeast G H ∨ GraphAtLeast H G)
