---
id: lightclient-aa1383ee-sync-committee-removed
format: 2
title: "Telepathy light client stops when EIP-8530 drops the sync committee"
status: candidate
severity: MEDIUM
justification: "Its proofs need the BLS sync committee EIP-8530 removes; only a new proof program, set by a 7-day timelock, fixes it."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  name: "LightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Before EIP-8530, retarget chain 1 through the router's timelock at a light client that proves the post-quantum consensus."
evidence_level: source
checks:
- id: step-needs-committee
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: src/lightclient/LightClient.sol
  lines: [133, 134]
  has: 'if (syncCommitteePoseidons[currentPeriod] == 0) { revert("Sync committee for current period is not initialized.");'
  says: "a step needs the sync committee of its period, stored by an earlier rotate"
  for: [what, evidence-1, notes]
- id: step-proof
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: src/lightclient/LightClient.sol
  lines: [157, 163]
  has: 'h = sha256(bytes.concat(h, syncCommitteePoseidon));'
  says: "the step proof's public input commits to that sync committee and the participation count"
  for: [what, evidence-1, notes]
- id: rotate-proof
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: src/lightclient/LightClient.sol
  line: 183
  has: "require(verifyProofRotate(proof.a, proof.b, proof.c, inputs));"
  says: "a rotation to the next period's committee needs its own proof"
  for: [what, notes]
- id: committee-size
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: src/lightclient/LightClient.sol
  line: 44
  has: "uint256 internal constant SYNC_COMMITTEE_SIZE = 512;"
  says: "the client is built for the 512-member sync committee"
  for: [notes]
- id: circuit-bls
  ref: "https://github.com/succinctlabs/telepathy-circuits/blob/57fc3b9782bc55b34aa61a0cc71949551d796f63/circuits/step.circom#L137-L162"
  says: "Succinct's step circuit proves the sync committee's aggregate BLS signature over the attested header"
  for: [what, evidence-1, justification, notes]
- id: eip8530
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#beaconblockbody"
  says: "EIP-8530 removes sync_aggregate from the block body and current_sync_committee and next_sync_committee from the state"
  for: [what, evidence-2, justification, notes]
- id: router-points
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [1]
  is: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  says: "Telepathy's mainnet router uses this client for chain 1"
  for: [what, evidence-2, justification, action]
- id: not-frozen
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "frozen(uint32)(bool)"
  args: [1]
  is: false
  says: "chain 1 is not frozen on the router"
  for: [notes]
- id: timelock-role
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xf66846415d2bf9eabda9e84793ff9c0ea96d87f50fc41e66aa16469c6a442f05", "0xe9d09b2fc172a6c1803ebceed78dd2d0ef44ddc8"]
  is: true
  says: "a timelock holds the router's TIMELOCK_ROLE, which retargets a chain's light client"
  for: [justification, action, notes]
- id: timelock-delay
  call: "0xe9d09b2fc172a6c1803ebceed78dd2d0ef44ddc8"
  fn: "getMinDelay()(uint256)"
  is: 604800
  says: "that timelock's delay is 7 days"
  for: [justification, notes]
- id: no-upgrade
  storage: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no EIP-1967 implementation is set; the client has no owner of its own"
  for: [upgradeable, notes]
- id: head
  call: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  fn: "head()(uint256)"
  is: 6422688
  says: "the client's latest finalized slot is 6,422,688"
  for: [notes]
- id: head-time
  call: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  fn: "timestamps(uint256)(uint256)"
  args: [6422688]
  is: 1683897875
  says: "that head was stored on 2023-05-12"
  for: [notes]
sources:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: [lightclient-aa1383ee-proof-verifier]
---

## What happens

Telepathy's light client for Ethereum stores finalized headers and execution state roots when a proof shows the sync committee's BLS signature. EIP-8530 removes the sync committee and its aggregate from the chain, so no new step or rotation can be proven and router messages from chain 1 stop.

## Evidence

- In the [verified source](https://etherscan.io/address/0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc#code), a step needs its period's committee, and its [circuit](https://github.com/succinctlabs/telepathy-circuits/blob/57fc3b9782bc55b34aa61a0cc71949551d796f63/circuits/step.circom#L137-L162) proves that committee's BLS signature.
- [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#beaconblockbody) drops sync_aggregate and both sync committees; the [router](https://etherscan.io/address/0x41ea857c32c8cb42eefa00af67862ecff4eb795a#code) uses this client for chain 1.

## Reviewer notes

### Mechanism

step (LightClient.sol 94-112) requires the sync committee commitment of the attested slot's period (133-134), set only by rotate (116-127), and verifies a Groth16 proof whose public input commits to that committee and the participation count (145-163). Succinct's step circuit proves the 512-member committee's aggregate BLS signature over the attested header; rotate proves the next committee from the finalized header (183). EIP-8530 removes sync_aggregate from the beacon block body and both sync committees from the state, so after the fork no step or rotation can be proven and the head stops. The router reads chain 1 through this client (lightClients(1), not frozen), so its messages from chain 1 stop too; nothing is locked here, the function dies. The client has no owner or upgrade path; only the router's timelock (7 days) can retarget chain 1, and the replacement needs a new proof program for a chain with no sync committee, which is not a simple update: MEDIUM on the protocol-change rubric. Different from the PQ-7 card on this address, which is about forging the BN254 proof.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Dormant at the block: head() is slot 6,422,688, stored on 2023-05-12; a step resumes only after rotations catch up period by period, so the path is open, not closed.
- Read the verified source on Sourcify; the circuit and the spec are the cited commits of Succinct's telepathy-circuits and consensus-specs (pq branch).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: filed for #3829 under the lead's ruling on #3763: a PQ-25 card beside the PQ-7 card.
