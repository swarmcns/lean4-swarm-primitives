-- SPDX-License-Identifier: Apache-2.0
-- Locked challenge statement for Season 0 Flagship #6 (lean4-swarm-primitives).
-- Any mutation to this file invalidates its SHA-256 lock in cns/hub.yaml.

namespace ChallengeStatement

/-- A deterministic lease transition snapshot between two monotonically ordered ticks. -/
structure LeaseState where
  ownerActive : Bool
  leaseExpiresAt : Nat
  now : Nat

namespace spec

/-- Hypothesis ensuring a lease has expired strictly before reclamation. -/
def Hyp (s : LeaseState) : Prop :=
  s.ownerActive = true ∧ s.leaseExpiresAt < s.now

end spec

/-- Target proposition: whenever an active lease is strictly past expiry,
    reclamation epoch strictly exceeds the lease expiration timestamp. -/
def target_prop : Prop :=
  ∀ s : LeaseState, spec.Hyp s → s.leaseExpiresAt + 1 ≤ s.now

end ChallengeStatement
