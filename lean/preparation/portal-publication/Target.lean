import Mathlib

/-- Full factorization of each positive binary input in deterministic polynomial time.
Each output factor is encoded as a self-delimiting block. A payload bit is
preceded by true and the block ends with false. The input and the factor
payloads use Mathlib's little-endian binary encoding. -/
def wishpool_target_prop : Prop :=
  Nonempty (Turing.TM2ComputableInPolyTime
    (fun n : { n : ℕ // 0 < n } => Computability.encodeNat n.val)
    (fun factors : List ℕ =>
      factors.flatMap fun factor =>
        (Computability.encodeNat factor).flatMap (fun bit => [true, bit]) ++ [false])
    (fun n : { n : ℕ // 0 < n } => Nat.primeFactorsList n.val))
