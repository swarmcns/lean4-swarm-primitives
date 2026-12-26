-- SPDX-License-Identifier: Apache-2.0
-- Locked non-vacuity witness proving ChallengeStatement.spec.Hyp is inhabited.

import ChallengeStatement

namespace NonVacuityWitness

/-- Concrete active expired lease demonstrating the specification is non-vacuous. -/
def witness : ∃ s : ChallengeStatement.LeaseState, ChallengeStatement.spec.Hyp s :=
  ⟨{ ownerActive := true, leaseExpiresAt := 10, now := 15 }, ⟨rfl, by decide⟩⟩

end NonVacuityWitness
