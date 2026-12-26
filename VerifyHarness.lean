-- SPDX-License-Identifier: Apache-2.0
-- External locked definitional-equality verification harness.

import ChallengeStatement
import NonVacuityWitness
import Submission

theorem _hub_verified_proof : ChallengeStatement.target_prop := @Submission.target_proof

theorem _hub_non_vacuous : ∃ s : ChallengeStatement.LeaseState, ChallengeStatement.spec.Hyp s := NonVacuityWitness.witness
