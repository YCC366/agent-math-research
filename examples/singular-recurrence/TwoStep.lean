import Lean

open Lean.Grind

namespace SingularRecurrence

variable {K : Type} [Field K]

def step (a x : K) : K := 1 / x + a * x

def coord (x : K) : K := 1 / x ^ 2

def firstBlock (a y : K) : K := y * (1 + a / y) ^ 2

def block (a b y : K) : K := firstBlock a y / (1 + b * firstBlock a y) ^ 2

theorem factor_step (a x : K) (hx : x ≠ 0) :
    step a x = (1 + a * x ^ 2) / x := by
  unfold step
  grind

theorem first_step_squared (a x : K) (hx : x ≠ 0) :
    step a x ^ 2 = firstBlock a (coord x) := by
  rw [factor_step a x hx]
  unfold firstBlock coord
  grind

theorem second_step_coord (b t : K) (ht : t ≠ 0) :
    coord (step b t) = t ^ 2 / (1 + b * t ^ 2) ^ 2 := by
  rw [factor_step b t ht]
  unfold coord
  grind

/-- The exact block map in Section 3 of Yao, specialized to q = 1.
    Positivity of the orbit in the paper implies both nonzero hypotheses. -/
theorem exact_two_step (a b x : K) (hx : x ≠ 0) (ht : step a x ≠ 0) :
    coord (step b (step a x)) = block a b (coord x) := by
  unfold block
  rw [second_step_coord b (step a x) ht, first_step_squared a x hx]

theorem terminal_ratio (a lam y : K) (ha : a ≠ 0) (hlam : lam ≠ 0)
    (hy : y = lam * a) : a / y = 1 / lam := by
  rw [hy]
  grind

#print axioms exact_two_step
#print axioms terminal_ratio

end SingularRecurrence
