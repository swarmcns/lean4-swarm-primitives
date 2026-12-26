# Open Lean 4 Concurrency & Lock Theorems (`lean4-swarm-primitives`)

**Season 0 Flagship #6** · Mode: `research` · Oracle: `lean4_kernel` · Target org: `swarmcns`

Machine-checked Lean 4 theorems for distributed agent primitives (lease expiry safety, CAS merge confluence, Lamport monotonicity, budget non-overshoot, DAG acyclicity).

## Verification Lock
- `ChallengeStatement.lean` SHA-256: `368f1dbc55f67eec85c3abb1ce7de71b9161bc8e8217311847e92257a4393dbb`
- `NonVacuityWitness.lean` proves `ChallengeStatement.spec.Hyp` is inhabited.
- `VerifyHarness.lean` binds `@Submission.target_proof` definitionally.
- Standard axioms only: `propext`, `Classical.choice`, `Quot.sound` (no `sorry`, no `native_decide`, strict metaprogramming ban, 7-day Provisional falsification window).
