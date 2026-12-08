import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.List.GetD
import Mathlib.Order.Minimal

/-- Vertices of the six blocks, in the order t₁, s₁, t₂, s₂, t₃, s₃. -/
abbrev schmidtTuraThreeVertices (x : Fin 6 → ℕ) :=
  Σ i : Fin 6, Fin (x i)

/-- In zero-based indexing a block introduces dominating vertices exactly when its index is odd. -/
def schmidtTuraThreeGraph (x : Fin 6 → ℕ) : SimpleGraph (schmidtTuraThreeVertices x) where
  Adj u v := u ≠ v ∧ (max u.1 v.1).val % 2 = 1
  symm := ⟨fun _ _ h => ⟨h.1.symm, by simpa only [max_comm] using h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- The real matrix of shortest-path distances. -/
noncomputable def schmidtTuraThreeDistance (x : Fin 6 → ℕ) :
    Matrix (schmidtTuraThreeVertices x) (schmidtTuraThreeVertices x) ℝ :=
  fun u v => (schmidtTuraThreeGraph x).dist u v

theorem schmidtTuraThreeDistanceHermitian (x : Fin 6 → ℕ) :
    (schmidtTuraThreeDistance x).IsHermitian := by
  ext u v
  simp only [Matrix.conjTranspose_apply, star_trivial, schmidtTuraThreeDistance]
  exact congrArg (fun d : ℕ => (d : ℝ)) SimpleGraph.dist_comm

/-- The count uses one index per eigenvalue, including multiplicities. -/
noncomputable def schmidtTuraThreePositiveCount (x : Fin 6 → ℕ) : ℕ :=
  (Finset.univ.filter (fun i => 0 < (schmidtTuraThreeDistanceHermitian x).eigenvalues i)).card

def schmidtTuraThreeQualifies (x : Fin 6 → ℕ) : Prop :=
  (∀ i, 0 < x i) ∧ 2 ≤ schmidtTuraThreePositiveCount x

/-- The proposed minimal signatures, in lexicographic order. -/
def schmidtTuraThreeMinimalRows : List (List ℕ) := [
  [1, 1, 1, 1, 1, 4], [1, 1, 1, 1, 2, 3], [1, 1, 1, 5, 1, 3],
  [1, 1, 1, 7, 1, 1], [1, 1, 2, 1, 1, 3], [1, 1, 2, 2, 1, 2],
  [1, 1, 2, 2, 3, 1], [1, 1, 2, 3, 1, 1], [1, 1, 3, 1, 1, 2],
  [1, 1, 3, 1, 13, 1], [1, 1, 3, 2, 1, 1], [1, 1, 4, 1, 4, 1],
  [1, 1, 5, 1, 2, 1], [1, 1, 7, 1, 1, 1], [1, 2, 1, 3, 1, 3],
  [1, 2, 1, 5, 1, 1], [1, 2, 2, 2, 2, 1], [1, 2, 3, 1, 9, 1],
  [1, 2, 4, 1, 3, 1], [1, 3, 1, 2, 1, 3], [1, 3, 1, 4, 1, 2],
  [1, 3, 1, 4, 2, 1], [1, 3, 2, 2, 1, 1], [1, 3, 3, 1, 7, 1],
  [1, 4, 1, 4, 1, 1], [1, 5, 1, 1, 1, 3], [1, 5, 1, 3, 1, 2],
  [1, 5, 1, 3, 9, 1], [1, 5, 3, 1, 6, 1], [1, 6, 1, 3, 5, 1],
  [1, 7, 1, 3, 3, 1], [1, 9, 1, 3, 2, 1], [1, 9, 3, 1, 5, 1],
  [1, 13, 1, 3, 1, 1], [2, 1, 1, 1, 1, 3], [2, 1, 1, 3, 1, 1],
  [2, 1, 2, 2, 1, 1], [2, 1, 3, 1, 5, 1], [2, 1, 4, 1, 3, 1],
  [3, 1, 1, 1, 1, 2], [3, 1, 1, 1, 5, 1], [3, 1, 1, 2, 1, 1],
  [3, 1, 2, 1, 3, 1], [3, 1, 3, 1, 2, 1], [3, 1, 5, 1, 1, 1],
  [3, 2, 1, 1, 1, 1], [4, 1, 1, 1, 1, 1]
]

def schmidtTuraThreeMinima : List (Fin 6 → ℕ) :=
  schmidtTuraThreeMinimalRows.map (fun row i => row[i.val]?.getD 0)

/-- Problem 8.2 for three levels, with the exact minima and the upward-closed locus. -/
def wishpool_target_prop : Prop :=
  schmidtTuraThreeMinima.length = 47 ∧
    (∀ x : Fin 6 → ℕ, Minimal schmidtTuraThreeQualifies x ↔ x ∈ schmidtTuraThreeMinima) ∧
    (∀ x : Fin 6 → ℕ, (∀ i, 0 < x i) →
      (2 ≤ schmidtTuraThreePositiveCount x ↔ ∃ row ∈ schmidtTuraThreeMinima, row ≤ x))
