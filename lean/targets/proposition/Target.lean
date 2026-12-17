import Mathlib

open Filter Asymptotics

noncomputable def FullHeightLatinRectangles.count (height width : ℕ) : ℕ :=
  Nat.card { entries : Fin height → Fin width → Fin width //
    (∀ row, Function.Injective (entries row)) ∧
    (∀ col, Function.Injective (fun row => entries row col)) }

noncomputable def FullHeightLatinRectangles.factorialFormula (height width : ℕ) : ℝ :=
  let missingRows : ℕ := width - height
  let widthFactorial : ℝ := width.factorial
  let h : ℝ := height
  let w : ℝ := width
  widthFactorial ^ height *
    (widthFactorial / (missingRows.factorial : ℝ)) ^ (2 * width) *
    (((missingRows * width).factorial : ℝ) / ((width * width).factorial : ℝ)) *
    Real.exp (-(h / 2) + h / (3 * w))

noncomputable def FullHeightLatinRectangles.comparison (height width : ℕ) : ℝ :=
  if height < width then FullHeightLatinRectangles.factorialFormula height width
  else FullHeightLatinRectangles.factorialFormula (width - 1) width

def wishpool_target_prop : Prop :=
  ∀ height : ℕ → ℕ, (∀ n, height n ≤ n) →
    (fun n => (FullHeightLatinRectangles.count (height n) n : ℝ)) ~[atTop]
      (fun n => FullHeightLatinRectangles.comparison (height n) n)
