import Mathlib

open scoped BigOperators Topology Asymptotics

noncomputable def disorderedExclusionRightRate {L : ℕ} (wp : Fin L → ℝ) (ε : ℝ) (i : Fin L) : ℝ :=
  (1 + ε) / 2 * wp i

noncomputable def disorderedExclusionLeftRate {L : ℕ} (wm : Fin L → ℝ) (ε : ℝ) (i : Fin L) : ℝ :=
  (1 - ε) / 2 * wm i

noncomputable def disorderedExclusionTransitionRate {L : ℕ} [NeZero L] (wp wm : Fin L → ℝ) (ε : ℝ)
    (s t : Finset (Fin L)) : ℝ :=
  ∑ i ∈ s,
    ((if i + 1 ∉ s ∧ t = insert (i + 1) (s.erase i) then
        disorderedExclusionRightRate wp ε i else 0) +
     (if i - 1 ∉ s ∧ t = insert (i - 1) (s.erase i) then
        disorderedExclusionLeftRate wm ε i else 0))

def disorderedExclusionIsStationary {L : ℕ} [NeZero L] (N : ℕ) (wp wm : Fin L → ℝ) (ε : ℝ)
    (μ : Finset (Fin L) → ℝ) : Prop :=
  (∀ s, s.card ≠ N → μ s = 0) ∧ (∀ s, 0 ≤ μ s) ∧ (∑ s, μ s) = 1 ∧
    ∀ t, (∑ s, μ s * disorderedExclusionTransitionRate wp wm ε s t) =
      μ t * ∑ s, disorderedExclusionTransitionRate wp wm ε t s

noncomputable def disorderedExclusionCurrent {L : ℕ} [NeZero L] (wp wm : Fin L → ℝ) (ε : ℝ)
    (μ : Finset (Fin L) → ℝ) : ℝ :=
  ∑ s, μ s * ((if 0 ∈ s ∧ 1 ∉ s then disorderedExclusionRightRate wp ε 0 else 0) -
    (if 1 ∈ s ∧ 0 ∉ s then disorderedExclusionLeftRate wm ε 1 else 0))

def disorderedExclusionBondRatioUniform {L : ℕ} [NeZero L] (wp wm : Fin L → ℝ) : Prop :=
  ∀ ε : ℝ, -1 < ε → ε < 1 → ∀ i j : Fin L,
    disorderedExclusionRightRate wp ε i / disorderedExclusionLeftRate wm ε (i + 1) =
      disorderedExclusionRightRate wp ε j / disorderedExclusionLeftRate wm ε (j + 1)

def disorderedExclusionInversionCorrespondence {L : ℕ} [NeZero L] (wp wm : Fin L → ℝ) : Prop :=
  ∃ k : Fin L, ∀ i : Fin L,
    (∀ ε : ℝ, disorderedExclusionRightRate wp ε (k + i) =
      disorderedExclusionLeftRate wm (-ε) (k - i)) ∨
    (∀ ε : ℝ, disorderedExclusionRightRate wp ε (k + i) =
      disorderedExclusionLeftRate wm (-ε) (k - i + 1))

def wishpool_target_prop : Prop :=
  ∀ (L N : ℕ) [NeZero L], 2 ≤ N → N + 2 ≤ L →
    ∀ wp wm : Fin L → ℝ, (∀ i, 0 < wp i ∧ 0 < wm i) →
    (∏ i, wm i) = (∏ i, wp i) → ¬ disorderedExclusionBondRatioUniform wp wm →
    ¬ disorderedExclusionInversionCorrespondence wp wm → ∀ δ : ℝ, 0 < δ →
    ∀ π : ℝ → Finset (Fin L) → ℝ,
    (∀ ε, |ε| < δ → disorderedExclusionIsStationary N wp wm ε (π ε) ∧
      ∀ μ, disorderedExclusionIsStationary N wp wm ε μ → μ = π ε) →
    ∀ c₁ c₂ : ℝ,
      (fun ε => disorderedExclusionCurrent wp wm ε (π ε) - c₁ * ε - c₂ * ε ^ 2)
        =o[𝓝 0] (fun ε => ε ^ 2) → c₂ ≠ 0
