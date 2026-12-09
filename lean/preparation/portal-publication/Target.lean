import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/-- A positive semidefinite complex matrix of trace one. -/
def CycleSixResistance.DensityState (ι : Type*) [Fintype ι] [DecidableEq ι] :=
  {ρ : CStarMatrix ι ι ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- A convex combination of tensor products of single-qubit density states. -/
def CycleSixResistance.IsFullySeparable {V : Type} [Fintype V] [DecidableEq V]
    (ρ : Matrix (V → Bool) (V → Bool) ℂ) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (σ : Fin k → V → CycleSixResistance.DensityState Bool),
    (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
      ∀ x y, ρ x y = ∑ j, (p j : ℂ) * ∏ v, (σ j v).val (x v) (y v)

/-- A convex combination of products across nontrivial bipartitions, with a cut per term. -/
def CycleSixResistance.IsBiseparable {V : Type} [Fintype V] [DecidableEq V]
    (ρ : Matrix (V → Bool) (V → Bool) ℂ) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (A : Fin k → Finset V)
    (σ : (j : Fin k) → CycleSixResistance.DensityState (A j → Bool))
    (τ : (j : Fin k) → CycleSixResistance.DensityState (↥((A j)ᶜ) → Bool)),
    (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
    (∀ j, (A j).Nonempty ∧ ((A j)ᶜ).Nonempty) ∧
    ∀ x y, ρ x y = ∑ j, (p j : ℂ) *
      (σ j).val (fun v => x v.val) (fun v => y v.val) *
      (τ j).val (fun v => x v.val) (fun v => y v.val)

/-- Genuine multipartite entanglement excludes every biseparable decomposition. -/
def CycleSixResistance.IsGME {V : Type} [Fintype V] [DecidableEq V]
    (ρ : Matrix (V → Bool) (V → Bool) ℂ) : Prop :=
  ¬ CycleSixResistance.IsBiseparable ρ

/-- Recover the full configuration from the bits on the loss set and its complement. -/
def CycleSixResistance.joinBits {V : Type} [DecidableEq V] (J : Finset V)
    (z : J → Bool) (x : {v : V // v ∉ J} → Bool) (v : V) : Bool :=
  if h : v ∈ J then z ⟨v, h⟩ else x ⟨v, h⟩

/-- Trace over the bits in the loss set. -/
noncomputable def CycleSixResistance.partialTrace {V : Type} [Fintype V] [DecidableEq V]
    (ρ : Matrix (V → Bool) (V → Bool) ℂ) (J : Finset V) :
    Matrix ({v : V // v ∉ J} → Bool) ({v : V // v ∉ J} → Bool) ℂ :=
  fun x y => ∑ z : J → Bool, ρ (CycleSixResistance.joinBits J z x) (CycleSixResistance.joinBits J z y)

/-- The normalized cycle graph-state amplitudes for `n ≥ 3` in the computational basis. -/
noncomputable def CycleSixResistance.cycleGraphState (n : ℕ) [NeZero n]
    (x : Fin n → Bool) : ℂ :=
  (-1 : ℂ) ^ (∑ i : Fin n, (x i).toNat *
    (x ⟨(i.val + 1) % n, Nat.mod_lt _ (NeZero.pos n)⟩).toNat) /
    (Real.sqrt (2 ^ n) : ℂ)

/-- Initial GME, GME after any `m` losses, and full separability after any `m + 1` losses. -/
def CycleSixResistance.IsStrongResistant {n : ℕ} (m : ℕ) (ψ : (Fin n → Bool) → ℂ) : Prop :=
  CycleSixResistance.IsGME (Matrix.vecMulVec ψ (star ψ)) ∧
  (∀ J : Finset (Fin n), J.card = m →
    CycleSixResistance.IsGME (CycleSixResistance.partialTrace (Matrix.vecMulVec ψ (star ψ)) J)) ∧
  (∀ J : Finset (Fin n), J.card = m + 1 →
    CycleSixResistance.IsFullySeparable
      (CycleSixResistance.partialTrace (Matrix.vecMulVec ψ (star ψ)) J))

/-- Han, Zhang and Zhang, arXiv:2606.08561v1, § VIII, p. 8, first question, C₆ clause. -/
def wishpool_target_prop : Prop :=
  CycleSixResistance.IsStrongResistant 2 (CycleSixResistance.cycleGraphState 6)
