import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-elastic-stars, Tier 1 pilot

This library builds the recorded problem-level layer
of the elastic star compactness problem, bench task
elastic-star-compactness: more compact causal
elastic stars. It records the compactness of a star
as a mass over radius value, the recorded Buchdahl
bound value 4 / 9, and a recorded surface gravity
style value as a rational form in the compactness.
It states the elastic star class as a recorded
schema form in the same file.

The proved layer is elementary real algebra. The
compactness is recorded as M / R, and this file
proves its positivity at positive data, its
doubling in the mass, its additivity in the mass,
and its value 1 at equal mass and radius. The
Buchdahl bound value is recorded as 4 / 9, and this
file proves its positivity, proves it is below 1,
and proves the recorded candidate compactness value
2 / 5 is below it. That comparison is arithmetic on
the recorded values. The surface gravity style
value is recorded as c / (1 - 2 * c), a rational
form in the compactness c, and this file proves
its positivity in the range 0 < c with 2 * c < 1
and its value 0 at c = 0.

The stated layer is the matter layer. The elastic
star class (bench task elastic-star-compactness)
is stated as a recorded schema form with a named
parameter. It is labelled a recorded schema form
in its docstring. No elastic material law, no star
solution, and no compactness result of that layer
is proved here. That layer is the GAP step.

One borderline call of the recount needs a plain
statement here. The landed library
lean-einstein-vlasov of this program holds
Buchdahl consequences for Vlasov matter. The bench
problem holds elastic matter and asks for a
material law. The matter differs, and the system
differs. This library records the elastic problem
level layer only.

The recount of the expansion run records the
borderline call above, and an elastic grep at 0
files in Physics in Lean. The recount is in the
expansion run workspace, file
evidence/mapping-bench-recount-v01.md.

The OpenRSI problem class this library records:
the elastic star compactness problem, bench task
elastic-star-compactness, more compact causal
elastic stars, where an elastic material law is
asked to give a causal star of high compactness
under the recorded Buchdahl bound value.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the elastic star class. It does not prove them.
GAP.md names each gap.
-/

namespace ElasticStars

/-- The recorded compactness of a star: M / R, with
M the mass and R the radius. The star itself is
not built here. -/
noncomputable def compactness (M R : ℝ) : ℝ :=
  M / R

/-- The recorded Buchdahl bound value: 4 / 9. A
recorded constant of the class, from Buchdahl
(1959), under the hypotheses named in GAP.md.
This file records the value. This file does not
prove the bound. -/
noncomputable def buchdahlBound : ℝ := 4 / 9

/-- The recorded surface gravity style value:
c / (1 - 2 * c), a rational form in the
compactness c. The value is positive in the range
0 < c with 2 * c < 1. The spacetime of a star is
not built here. -/
noncomputable def gravValue (c : ℝ) : ℝ :=
  c / (1 - 2 * c)

/-- A recorded schema form of the elastic star
class, bench task elastic-star-compactness: more
compact causal elastic stars. `StarClass` is a
parameter: `StarClass c` marks the compactness
value c as the compactness of a causal elastic
star in the recorded class. The schema says a
compactness value exists in the recorded class
above zero and below the recorded Buchdahl bound
value. The elastic material law, the star, and
its causality are not built here. That layer is
the GAP step. This file does not prove this
statement. -/
def ElasticStarStatement (StarClass : ℝ → Prop) :
    Prop :=
  ∃ c : ℝ, StarClass c ∧ 0 < c ∧ c < buchdahlBound

/-- The recorded compactness is positive at
positive data. The positivity of M and of R are
hypotheses of the theorem. -/
theorem compactness_pos {M R : ℝ} (hM : 0 < M)
    (hR : 0 < R) : 0 < compactness M R :=
  div_pos hM hR

/-- Doubling the mass doubles the recorded
compactness. -/
theorem compactness_double_M (M R : ℝ) :
    compactness (2 * M) R
      = 2 * compactness M R := by
  unfold compactness
  ring

/-- The recorded compactness is additive in the
mass: the compactness at a sum of two masses is
the sum of the two compactness values. -/
theorem compactness_add_M (M1 M2 R : ℝ) :
    compactness (M1 + M2) R
      = compactness M1 R + compactness M2 R := by
  unfold compactness
  ring

/-- The recorded compactness at equal mass and
radius is 1. The radius is nonzero, a hypothesis
of the theorem. -/
theorem compactness_self {R : ℝ} (hR : R ≠ 0) :
    compactness R R = 1 := by
  unfold compactness
  exact div_self hR

/-- The recorded Buchdahl bound value is
positive. -/
theorem buchdahlBound_pos : 0 < buchdahlBound := by
  unfold buchdahlBound
  norm_num

/-- The recorded Buchdahl bound value is below
1. -/
theorem buchdahlBound_lt_one :
    buchdahlBound < 1 := by
  unfold buchdahlBound
  norm_num

/-- The recorded candidate compactness value
2 / 5 is below the recorded Buchdahl bound value.
This is arithmetic on the recorded values. It is
a comparison of two numbers. -/
theorem candidate_lt_buchdahlBound :
    (2 / 5 : ℝ) < buchdahlBound := by
  unfold buchdahlBound
  norm_num

/-- The recorded surface gravity style value is
positive in the range 0 < c with 2 * c < 1. Both
bounds are hypotheses of the theorem. -/
theorem gravValue_pos {c : ℝ} (hc : 0 < c)
    (hc2 : 2 * c < 1) : 0 < gravValue c := by
  unfold gravValue
  apply div_pos hc
  linarith

/-- The recorded surface gravity style value at
c = 0 is 0. -/
theorem gravValue_zero : gravValue 0 = 0 := by
  unfold gravValue
  norm_num

end ElasticStars

#print axioms ElasticStars.compactness_pos
#print axioms ElasticStars.compactness_double_M
#print axioms ElasticStars.compactness_add_M
#print axioms ElasticStars.compactness_self
#print axioms ElasticStars.buchdahlBound_pos
#print axioms ElasticStars.buchdahlBound_lt_one
#print axioms ElasticStars.candidate_lt_buchdahlBound
#print axioms ElasticStars.gravValue_pos
#print axioms ElasticStars.gravValue_zero
