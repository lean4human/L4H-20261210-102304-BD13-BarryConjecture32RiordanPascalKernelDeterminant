import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.LinearAlgebra.Matrix.Block

open Matrix

/-- Riordan entry at row n and column k from pp. 1 and 3. -/
noncomputable def BarryC32.riordan (m : ℕ) (a b : ℤ) (n k : ℕ) : ℤ :=
  PowerSeries.coeff n
    (PowerSeries.invOfUnit (1 - PowerSeries.C a * PowerSeries.X) 1 *
      (PowerSeries.X * (1 + PowerSeries.C b * PowerSeries.X) *
        (PowerSeries.invOfUnit (1 - PowerSeries.C a * PowerSeries.X) 1) ^ m) ^ k)

/-- Row polynomial from p. 19. -/
noncomputable def BarryC32.rowPolynomial (m : ℕ) (a b : ℤ) (n : ℕ) : Polynomial ℤ :=
  ∑ k ∈ Finset.range (n + 1),
    Polynomial.C (BarryC32.riordan m a b n k) * Polynomial.X ^ k

/-- The first n + 1 rows and columns of the Riordan array at m = 2 and a = b = 1. -/
noncomputable def BarryC32.truncation (n : ℕ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℤ :=
  fun i k => BarryC32.riordan 2 1 1 i k

/-- Coefficients of the sum of products of the first n + 1 row polynomials.
The nested polynomial uses x as the outer variable and y as the inner variable. -/
noncomputable def BarryC32.kernel (n : ℕ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℤ :=
  fun i k =>
    ((∑ j ∈ Finset.range (n + 1),
        (BarryC32.rowPolynomial 2 1 1 j).map Polynomial.C *
          Polynomial.C (BarryC32.rowPolynomial 2 1 1 j)).coeff i).coeff k

/-- Both assertions of Barry's Conjecture 32 on p. 20. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    BarryC32.kernel n = (BarryC32.truncation n)ᵀ * BarryC32.truncation n ∧
      (BarryC32.kernel n).det = 1
