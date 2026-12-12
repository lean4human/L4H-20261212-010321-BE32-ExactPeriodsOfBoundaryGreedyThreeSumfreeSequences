import Mathlib

def wishpool_target_prop : Prop :=
  let forbidden := fun (s : List Nat) (n : Nat) =>
    s.any fun x => s.any fun y => s.any fun z =>
      decide (x < y ∧ y < z ∧ x + y + z = n)
  have nextExists : ∀ s : List Nat, ∃ n, s.headD 0 < n ∧ forbidden s n = false := by
    intro s
    refine ⟨3 * s.sum + s.headD 0 + 1, by omega, ?_⟩
    rw [Bool.eq_false_iff]
    intro h
    have hsum : ∃ x ∈ s, ∃ y ∈ s, ∃ z ∈ s, x < y ∧ y < z ∧ x + y + z =
        3 * s.sum + s.headD 0 + 1 := by
      simpa [forbidden, List.any_eq_true] using h
    obtain ⟨x, hx, y, hy, z, hz, _, _, htotal⟩ := hsum
    have hxBound := List.le_sum_of_mem hx
    have hyBound := List.le_sum_of_mem hy
    have hzBound := List.le_sum_of_mem hz
    omega
  let greedyPrefix : Nat → Nat → List Nat := fun d =>
    Nat.rec [(d - 1) + d, d - 1, 1]
      (fun _ s => Nat.find (nextExists s) :: s)
  ∀ d : Nat, 3 ≤ d → d ≠ 3 → d ≠ 5 →
    let greedyMember := fun z : Nat => ∃ j : Nat, z ∈ greedyPrefix d j
    let k := d + 3
    let p := d
    let m := 8 * d - 1
    let periodFrom := fun (q N : Nat) =>
      ∀ z : Nat, N ≤ z → (greedyMember (z + q) ↔ greedyMember z)
    (∃ N : Nat, periodFrom m N) ∧
    (∀ q : Nat, 0 < q → (∃ N : Nat, periodFrom q N) → m ≤ q) ∧
    ∃ s : Nat → Nat,
      let gap := fun i : Nat => s (i + 1) - s i
      let gapPeriod := fun (K P : Nat) =>
        ∀ i : Nat, K ≤ i → gap (i + P) = gap i
      StrictMono s ∧
      (∀ z : Nat, greedyMember z ↔ ∃ i : Nat, s i = z) ∧
      gapPeriod k p ∧
      (∀ K P : Nat, 0 < P → gapPeriod K P → k ≤ K ∧ p ≤ P) ∧
      (∀ i : Nat, k ≤ i → s (i + p) = s i + m)
