import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Pi

open scoped BigOperators

/-- Binary heights with no adjacent occupied sites. -/
abbrev StraightHardSquare.Word (k : ℕ) :=
  {w : Fin k → Bool //
    ∀ i j : Fin k, j.val = i.val + 1 → ¬ (w i = true ∧ w j = true)}

open StraightHardSquare

noncomputable instance StraightHardSquare.wordFintype (k : ℕ) : Fintype (Word k) :=
  Fintype.ofFinite _

/-- Face weights with arguments in top-left, top-right, bottom-left, bottom-right order. -/
abbrev StraightHardSquare.Weight (k : ℕ) := Word k → Word k → Word k → Word k → ℂ

/-- Compatibility across the seam from the last site of the left block to the first
site of the right block. -/
def StraightHardSquare.H {k : ℕ} (s t : Word k) : Prop :=
  ∀ i j : Fin k, i.val + 1 = k → j.val = 0 → ¬ (s.val i = true ∧ t.val j = true)

/-- Vertical compatibility at each corresponding site. -/
def StraightHardSquare.V {k : ℕ} (s t : Word k) : Prop :=
  ∀ i : Fin k, ¬ (s.val i = true ∧ t.val i = true)

/-- The legal configurations of the two-by-`2k` rectangle. -/
def StraightHardSquare.FaceSupport {k : ℕ} (a b c d : Word k) : Prop :=
  H a b ∧ H c d ∧ V a c ∧ V b d

/-- Weights are zero outside the common support. -/
def StraightHardSquare.Supported {k : ℕ} (T : Weight k) : Prop :=
  ∀ a b c d, ¬ FaceSupport a b c d → T a b c d = 0

/-- Number of occupied sites of a height. -/
def StraightHardSquare.occ {k : ℕ} (w : Word k) : ℕ :=
  ∑ i : Fin k, (w.val i).toNat

/-- The blocked hard-square weight of equation (4.1), extended by zero. -/
noncomputable def StraightHardSquare.blocked {k : ℕ} (A B C D : ℂˣ) : Weight k := by
  classical
  exact fun a b c d =>
    if FaceSupport a b c d then
      (A : ℂ) ^ occ a * (B : ℂ) ^ occ b * (C : ℂ) ^ occ c * (D : ℂ) ^ occ d
    else 0

/-- Equation (2.2) at the ordered boundary `(a,b,c,d,e,f)`. -/
def StraightHardSquare.EqAt {k : ℕ} (P Q R : Weight k) (ρ : ℂˣ) (a b c d e f : Word k) : Prop :=
  (∑ g : Word k, P f g a b * Q e d f g * R d c g b) =
    (ρ : ℂ) * (∑ g : Word k, R e g f a * Q g c a b * P e d g c)

/-- A separately holomorphic family satisfying the source identity and containing the
blocked weight at an ordered parameter pair. -/
def StraightHardSquare.HasFamily (k : ℕ) (Ω : Set ℂ) (target : Weight k) : Prop :=
  ∃ W : ℂ → ℂ → Weight k,
    (∀ u ∈ Ω, ∀ v ∈ Ω, Supported (W u v)) ∧
    (∀ u ∈ Ω, ∀ a b c d : Word k,
      DifferentiableOn ℂ (fun v => W u v a b c d) Ω) ∧
    (∀ v ∈ Ω, ∀ a b c d : Word k,
      DifferentiableOn ℂ (fun u => W u v a b c d) Ω) ∧
    (∀ p ∈ Ω, ∀ q ∈ Ω, ∀ r ∈ Ω,
      ∃ ρ : ℂˣ, ∀ a b c d e f : Word k,
        EqAt (W p q) (W p r) (W q r) ρ a b c d e f) ∧
    (∃ p ∈ Ω, ∃ r ∈ Ω, W p r = target)

/-- Ortega–Peña-Ancavil Question 5.2 for straight horizontal blocks with common support. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 3 ≤ k → ∀ (A B C D : ℂˣ) (Ω : Set ℂ),
    IsOpen Ω → IsConnected Ω →
      ¬ StraightHardSquare.HasFamily k Ω (StraightHardSquare.blocked A B C D)
