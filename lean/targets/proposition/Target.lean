import Mathlib

/- Arc, nbTransition and nbGap follow the fixed TrureTuring formalization of
   Mulas–Zhang–Zucal, arXiv:2303.00373v2, §5, Conjecture 5.3. -/

/-- Both orientations of every edge of the finite simple graph. -/
abbrev MulasZhangZucal.Arc {n : ℕ} (G : SimpleGraph (Fin n)) :=
  {p : Fin n × Fin n // G.Adj p.1 p.2}

private instance {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    Fintype (MulasZhangZucal.Arc G) :=
  inferInstanceAs (Fintype {p : Fin n × Fin n // G.Adj p.1 p.2})

private instance {n : ℕ} (G : SimpleGraph (Fin n)) :
    DecidableEq (MulasZhangZucal.Arc G) :=
  inferInstanceAs (DecidableEq {p : Fin n × Fin n // G.Adj p.1 p.2})

/-- The row transition matrix on oriented edges. -/
noncomputable def MulasZhangZucal.nbTransition {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] : Matrix (MulasZhangZucal.Arc G) (MulasZhangZucal.Arc G) ℝ :=
  fun a b =>
    if a.1.2 = b.1.1 ∧ b.1.2 ≠ a.1.1 then
      1 / ((G.degree a.1.2 : ℝ) - 1)
    else 0

/-- The least modulus in the complex transition spectrum, expressed as an infimum. -/
noncomputable def MulasZhangZucal.nbGap {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] : ℝ :=
  sInf {r : ℝ | ∃ μ ∈ spectrum ℂ ((MulasZhangZucal.nbTransition G).map (algebraMap ℝ ℂ)),
    r = ‖μ‖}

/-- The minimum-degree bound in Conjecture 5.3. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    0 < n → 2 ≤ G.minDegree →
    ¬ Nonempty (G ≃g SimpleGraph.cycleGraph n) →
    MulasZhangZucal.nbGap G ≤ 1 / ((G.minDegree : ℝ) - 1)
