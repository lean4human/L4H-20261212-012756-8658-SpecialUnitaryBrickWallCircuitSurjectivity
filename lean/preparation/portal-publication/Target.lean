import Mathlib

def wishpool_target_prop : Prop :=
  let Gate (n : ℕ) := Sum (Fin n × Fin n) (Fin n × Bool)
  -- On the rotation branch, false means Y and true means Z.
  let yz (n : ℕ) (q : Fin n) : List (Gate n) :=
    [Sum.inr (q, false), Sum.inr (q, true)]
  let brick (n : ℕ) (q r : Fin n) : List (Gate n) :=
    Sum.inl (q, r) :: (yz n q ++ yz n r)
  let realizesAll (n d repetitions : ℕ) (pairs : List (Fin n × Fin n))
      (remainder : List (Gate n)) : Prop :=
    let bit (x : Fin (2 ^ n)) (q : Fin n) : Bool := x.val.testBit q.val
    let controlledZ (q r : Fin n) : Matrix (Fin (2 ^ n)) (Fin (2 ^ n)) ℂ :=
      fun x y => if x = y then (if bit x q && bit x r then -1 else 1) else 0
    let rotation (q : Fin n) (zAxis : Bool) (θ : ℝ) :
        Matrix (Fin (2 ^ n)) (Fin (2 ^ n)) ℂ :=
      let c := Complex.ofReal (Real.cos (θ / 2))
      let s := Complex.ofReal (Real.sin (θ / 2))
      fun x y =>
        if (List.finRange n).all (fun r => r == q || bit x r == bit y r) then
          if zAxis then
            if bit x q == bit y q then
              if bit x q then c + Complex.I * s else c - Complex.I * s
            else 0
          else if bit x q == bit y q then c
          else if bit x q then s else -s
        else 0
    let initial := (List.finRange n).flatMap (fun q => Sum.inr (q, true) :: yz n q)
    let layer := pairs.flatMap (fun pair => brick n pair.1 pair.2)
    let gates := initial ++ (List.replicate repetitions layer).flatten ++ remainder
    ∀ U : Matrix (Fin (2 ^ n)) (Fin (2 ^ n)) ℂ,
      U.conjTranspose * U = 1 → U.det = 1 →
      ∃ angles : Fin d → ℝ,
        (gates.foldl
          (fun (state : ℕ × Matrix (Fin (2 ^ n)) (Fin (2 ^ n)) ℂ) gate =>
            match gate with
            | Sum.inl (q, r) => (state.1, controlledZ q r * state.2)
            | Sum.inr (q, zAxis) =>
              let angle := if h : state.1 < d then angles ⟨state.1, h⟩ else 0
              (state.1 + 1, rotation q zAxis angle * state.2))
          (0, 1)).2 = U
  -- Qubits are numbered from zero in the order of the diagram.
  realizesAll 3 63 6 [(0, 1), (1, 2)]
      (brick 3 0 1 ++ [Sum.inl (1, 2), Sum.inr (1, false), Sum.inr (2, false)]) ∧
    realizesAll 4 255 20 [(0, 1), (2, 3), (1, 2)]
      (Sum.inl (0, 1) :: (yz 4 0 ++ [Sum.inr (1, false)])) ∧
    realizesAll 5 1023 63 [(0, 1), (2, 3), (1, 2), (3, 4)] []
