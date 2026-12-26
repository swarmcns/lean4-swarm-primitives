-- SPDX-License-Identifier: Apache-2.0
-- Reference zero-sorry submission using standard axioms only.

import ChallengeStatement

namespace Submission

/-- Proof that strict expiration implies successor lower bound on Nat. -/
theorem target_proof : ChallengeStatement.target_prop := by
  intro s h
  exact Nat.succ_le_of_lt h.right

end Submission
