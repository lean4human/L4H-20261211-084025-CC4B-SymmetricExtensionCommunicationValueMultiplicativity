import Mathlib

def wishpool_target_prop : Prop :=
  let positiveSemidefinite {n : Type} [Fintype n] (x : Matrix n n ℂ) : Prop :=
    (∀ i j, x i j = star (x j i)) ∧
    (∀ v : n → ℂ,
      0 ≤ (Finset.univ.sum (fun i : n =>
        Finset.univ.sum (fun j : n => star (v i) * x i j * v j))).re)
  let copies {b : Type} {extra : ℕ} (first : b) (rest : Fin extra → b) :
      Fin (extra + 1) → b :=
    fun i => Fin.cases (motive := fun _ => b) first rest i
  let extendable {a b : Type} [Fintype a] [Fintype b] (extra : ℕ)
      (x : Matrix (a × b) (a × b) ℂ) : Prop :=
    ∃ e : Matrix (a × (Fin (extra + 1) → b)) (a × (Fin (extra + 1) → b)) ℂ,
      positiveSemidefinite e ∧
      (∀ (p : Equiv.Perm (Fin (extra + 1))) (i j : a × (Fin (extra + 1) → b)),
        e (i.1, fun t => i.2 (p t)) (j.1, fun t => j.2 (p t)) = e i j) ∧
      (∀ i j : a × b,
        Finset.univ.sum (fun tail : Fin extra → b =>
          e (i.1, copies i.2 tail) (j.1, copies j.2 tail)) = x i j) ∧
      positiveSemidefinite
        (fun (i j : a × (Fin (extra + 1) → b)) =>
          e (i.1, copies (j.2 0) (fun t : Fin extra => i.2 t.succ))
            (j.1, copies (i.2 0) (fun t : Fin extra => j.2 t.succ)))
  let relaxedValue {a b : Type} [Fintype a] [Fintype b] [DecidableEq b]
      (extra : ℕ) (x : Matrix (a × b) (a × b) ℂ) : ℝ :=
    sSup { v : ℝ |
      ∃ test : Matrix (a × b) (a × b) ℂ,
        extendable extra test ∧
        (∀ u v : b, Finset.univ.sum (fun i : a => test (i, u) (i, v)) =
          (if u = v then 1 else 0)) ∧
        v = (Matrix.trace (x * test)).re }
  ∀ (extra a₁ b₁ a₂ b₂ : ℕ), 0 < a₁ → 0 < b₁ → 0 < a₂ → 0 < b₂ →
    ∀ (r : Matrix (Fin a₁ × Fin b₁) (Fin a₁ × Fin b₁) ℂ)
      (q : Matrix (Fin a₂ × Fin b₂) (Fin a₂ × Fin b₂) ℂ),
      extendable extra r → extendable extra q →
      relaxedValue extra
        (fun (i j : (Fin a₁ × Fin a₂) × (Fin b₁ × Fin b₂)) =>
          r (i.1.1, i.2.1) (j.1.1, j.2.1) * q (i.1.2, i.2.2) (j.1.2, j.2.2)) =
        relaxedValue extra r * relaxedValue extra q
