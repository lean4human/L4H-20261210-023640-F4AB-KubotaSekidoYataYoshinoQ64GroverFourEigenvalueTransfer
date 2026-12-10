import Mathlib

open Matrix
open scoped BigOperators ComplexConjugate Matrix

universe u

noncomputable def groverFourEigenvalueEvolution {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix G.Dart G.Dart ℂ :=
  fun a b => if b.snd = a.fst then
    2 / (G.degree b.snd : ℂ) - (if a = b.symm then 1 else 0) else 0

noncomputable def groverFourEigenvalueTerminus {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V G.Dart ℂ :=
  fun x a => if x = a.snd then (Real.sqrt (G.degree a.snd : ℝ) : ℂ)⁻¹ else 0

noncomputable def groverFourEigenvalueVertexState {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (x : V) : G.Dart → ℂ :=
  (groverFourEigenvalueTerminus G)ᴴ *ᵥ Pi.single x 1

def wishpool_target_prop : Prop :=
  ∃ (V : Type u) (_ : Fintype V) (_ : DecidableEq V) (G : SimpleGraph V)
    (_ : DecidableRel G.Adj) (k : ℕ),
    G.Connected ∧ G.IsRegularOfDegree k ∧
    spectrum ℝ (G.adjMatrix ℂ) = ({(k : ℝ), (k : ℝ) / 2, 0, -(k : ℝ) / 2} : Set ℝ) ∧
    ∃ (x y : V) (t : ℕ) (γ : ℂ),
      x ≠ y ∧ 0 < t ∧ ‖γ‖ = 1 ∧
      (groverFourEigenvalueEvolution G ^ t) *ᵥ groverFourEigenvalueVertexState G x =
        γ • groverFourEigenvalueVertexState G y
