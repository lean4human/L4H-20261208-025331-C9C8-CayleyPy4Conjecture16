import Mathlib.Data.Bool.Count
import Mathlib.Order.Lattice.Nat

/-- Rotate a consecutive window of length `k` one place to the left. -/
def cayleyPy16RotateLeft (k i : ℕ) (x : List Bool) : List Bool :=
  x.take i ++ ((x.drop i).take k).rotate 1 ++ x.drop (i + k)

/-- Rotate the same window one place to the right. -/
def cayleyPy16RotateRight (k i : ℕ) (x : List Bool) : List Bool :=
  x.take i ++ ((x.drop i).take k).rotate (k - 1) ++ x.drop (i + k)

def cayleyPy16Step (k : ℕ) (x y : List Bool) : Prop :=
  ∃ i, i + k ≤ x.length ∧ (y = cayleyPy16RotateLeft k i x ∨ y = cayleyPy16RotateRight k i x)

/-- Reachability in at most `m` moves. -/
def cayleyPy16Reach (k : ℕ) : ℕ → List Bool → List Bool → Prop
  | 0, x, y => y = x
  | m + 1, x, y => cayleyPy16Reach k m x y ∨ ∃ z, cayleyPy16Reach k m x z ∧ cayleyPy16Step k z y

def cayleyPy16Vertex (L N : ℕ) (x : List Bool) : Prop :=
  x.length = N ∧ x.count false = L

def cayleyPy16Center (L N : ℕ) : List Bool :=
  List.replicate L false ++ List.replicate (N - L) true

noncomputable def cayleyPy16Eccentricity (k L N : ℕ) : ℕ :=
  sInf {m | ∀ y, cayleyPy16Vertex L N y → cayleyPy16Reach k m (cayleyPy16Center L N) y}

noncomputable def cayleyPy16Diameter (k L N : ℕ) : ℕ :=
  sInf {m | ∀ x y, cayleyPy16Vertex L N x → cayleyPy16Vertex L N y → cayleyPy16Reach k m x y}

def cayleyPy16FormulaFour (L N : ℕ) : ℕ :=
  if 3 ∣ L then L / 3 * (N - L) else (L * (N - L) + 2) / 3

def cayleyPy16FormulaFive (L N : ℕ) : ℕ :=
  (L * N + 2) / 4 - 2 * (L ^ 2 / 8) - (if L % 4 = 2 ∧ N % 4 = 2 then 1 else 0)

/-- One fixed interpretation of the statistic is used in all three clauses.
The eventual cutoff in the last clause can always be enlarged to at least six. -/
def cayleyPy16Conjecture (D : ℕ → ℕ → ℕ → ℕ) : Prop :=
  (∀ L N : ℕ, 2 ≤ L → L ≤ N → 3 < N → D 3 L N = (L * (N - L) + 1) / 2) ∧
  (∀ L N : ℕ, 2 ≤ L → L ≤ N → 4 < N → D 4 L N = cayleyPy16FormulaFour L N) ∧
  (∃ C : ℕ, ∀ L N : ℕ, C ≤ L → C ≤ N - L → D 5 L N = cayleyPy16FormulaFive L N)

def wishpool_target_prop : Prop :=
  cayleyPy16Conjecture cayleyPy16Eccentricity ∨ cayleyPy16Conjecture cayleyPy16Diameter
