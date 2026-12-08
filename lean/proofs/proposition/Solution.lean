-- trureturing-ref: e06a13acafb2078b0f9de23b9d7aeb845b287ea0
import Target
import D5.S3.Combinatorics.ShrunkenGrassmannianConjectureSixteenRefutation

open D5.S3.Combinatorics.ShrunkenGrassmannianThreeCycleDiameter (Reach Step ecc diam IsVertex)
open D5.S3.ConceptDynamics.Completion.CommutingCompletionExchange (normalWord)

private theorem cayleyPy16_reach_eq (k m : ℕ) (x y : List Bool) :
    cayleyPy16Reach k m x y = Reach k m x y := by
  induction m generalizing y with
  | zero => rfl
  | succ m ih =>
    have step_eq (z w : List Bool) : cayleyPy16Step k z w = Step k z w := rfl
    simp only [cayleyPy16Reach, Reach, ih, step_eq]

private theorem cayleyPy16_eccentricity_eq : cayleyPy16Eccentricity = ecc := by
  funext k L N
  have center_eq : cayleyPy16Center L N = normalWord L (N - L) := rfl
  have vertex_eq (x : List Bool) : cayleyPy16Vertex L N x = IsVertex L N x := rfl
  simp only [cayleyPy16Eccentricity, ecc, cayleyPy16_reach_eq, center_eq, vertex_eq]

private theorem cayleyPy16_diameter_eq : cayleyPy16Diameter = diam := by
  funext k L N
  have vertex_eq (x : List Bool) : cayleyPy16Vertex L N x = IsVertex L N x := rfl
  simp only [cayleyPy16Diameter, diam, cayleyPy16_reach_eq, vertex_eq]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  unfold wishpool_target_prop
  rw [cayleyPy16_eccentricity_eq, cayleyPy16_diameter_eq]
  exact D5.S3.Combinatorics.ShrunkenGrassmannianConjectureSixteenRefutation.result
