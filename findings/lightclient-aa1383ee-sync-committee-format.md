---
id: lightclient-aa1383ee-sync-committee-format
format: 2
title: Telepathy's chain-1 light client stops verifying at the PQ fork
status: confirmed
severity: MEDIUM
justification: "Only a light client with a new proof program, set through a 7-day timelock, revives it; nothing is locked."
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
action: Build a light client for the post-quantum chain and retarget chain 1 on the router through the timelock before the fork.
evidence_level: source
checks:
- id: syncsize
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 44
  has: "uint256 internal constant SYNC_COMMITTEE_SIZE = 512;"
  says: the committee the circuits commit to is today's 512-member sync committee
  for: [what, evidence-1]
- id: step-open
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 94
  has: "function step(LightClientStep memory update) external {"
  says: anyone may submit a step
  for: [what]
- id: step-commitment
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 150
  has: "bytes32 syncCommitteePoseidon = syncCommitteePoseidons[currentPeriod];"
  says: a step's proof is tied to the current period's sync-committee Poseidon commitment
  for: [what, evidence-1]
- id: rotate-commitment
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 181
  has: "inputs[32] = uint256(SSZ.toLittleEndian(uint256(update.syncCommitteePoseidon)));"
  says: a rotate's proof inputs include the update's sync-committee Poseidon commitment
  for: [evidence-1]
- id: rotate-ssz
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 171
  has: "uint256 syncCommitteeSSZNumeric = uint256(update.syncCommitteeSSZ);"
  says: a rotate's proof inputs also carry the next sync committee's SSZ hash
  for: [notes]
- id: circuit-bls
  ref: https://github.com/succinctlabs/telepathy-circuits/blob/57fc3b9782bc55b34aa61a0cc71949551d796f63/circuits/step.circom#L137-L162
  says: Succinct's step circuit proves the sync committee's aggregate BLS signature over the attested header
  for: [what, justification, notes]
- id: router-points
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [1]
  is: "0xaa1383Ee33c81Ef2274419dd5e0Ea5cCe4baF6cC"
  says: Telepathy's mainnet router uses this copy for chain 1
  for: [what, evidence-2]
- id: not-frozen
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "frozen(uint32)(bool)"
  args: [1]
  is: false
  says: chain 1 is not frozen on the router
  for: [notes]
- id: router-exec-root
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: TargetAMB.sol
  lines: [73, 74]
  has: "require(executionStateRoot != 0, \"Execution State Root is not set\");"
  says: the router's storage-proof path needs an execution state root the light client stored for the message's slot
  for: [what, evidence-2]
- id: router-log-header
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: TargetAMB.sol
  lines: [121, 122]
  has: "require(headerRoot != bytes32(0), \"HeaderRoot is missing\");"
  says: the router's log path needs a header the light client stored for the message's slot
  for: [notes]
- id: noupgrade
  storage: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: no EIP-1967 implementation is set; the Groth16 circuits are compiled into this address with no upgrade path
  for: [upgradeable]
- id: retarget-path
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: TelepathyAccess.sol
  lines: [108, 124]
  has: "lightClients[chainId] = ILightClient(lightclient);"
  says: the router's timelock-gated setter replaces a chain's light client
  for: [justification, action]
- id: timelock-role
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xf66846415d2bf9eabda9e84793ff9c0ea96d87f50fc41e66aa16469c6a442f05", "0xE9d09b2Fc172a6c1803eBcEeD78dD2d0eF44DdC8"]
  is: true
  says: a timelock holds the router's TIMELOCK_ROLE, needed to retarget a chain's light client
  for: [justification, action]
- id: timelock-delay
  call: "0xe9d09b2fc172a6c1803ebceed78dd2d0ef44ddc8"
  fn: "getMinDelay()(uint256)"
  is: 604800
  says: that timelock's delay is 7 days
  for: [justification]
- id: head
  call: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  fn: "head()(uint256)"
  is: 6422688
  says: the client's latest finalized slot is 6,422,688
  for: [notes]
- id: head-time
  call: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  fn: "timestamps(uint256)(uint256)"
  args: [6422688]
  is: 1683897875
  says: that head was stored on 2023-05-12
  for: [notes]
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: at the fork the beacon block drops the sync aggregate, the state drops its sync committees, and validators take 32-byte XMSS keys
  for: [what, evidence-3]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: step and rotate need sync-committee proofs (LightClient.sol 150, 171, 181) that EIP-8530 removes; only the 7-day timelock can retarget chain 1 (retarget-path, timelock-*)"
  claims: "4fed6e91bcc6d0e2fae47c8edefee3b369d603c42d1a12ed092e213835763c77"
related:
- lightclient-aa1383ee-proof-verifier
---

## What happens

Each update to this Telepathy light client, which the router reads for chain 1, needs a Groth16 proof tied to the sync committee's Poseidon commitment. At the post-quantum fork the chain drops sync committees, so no proof verifies, the client stops updating, and new chain-1 messages stall.

## Evidence

- In the [verified source](https://etherscan.io/address/0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc#code), step and rotate verify Groth16 proofs tied to the sync committee's Poseidon commitment.
- Telepathy's [mainnet router](https://etherscan.io/address/0x41EA857C32c8Cb42EEFa00AF67862eCFf4eB795a#code) points chain 1 at this copy and needs a root the client stored to run each new message.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md) the beacon block drops the sync aggregate and the state drops its sync committees.

## Reviewer notes

### Mechanism

step (LightClient.sol 94) is permissionless; processStep (130) requires a Poseidon commitment for the current period (133), and zkLightClientStep (145) verifies a Groth16 proof whose public inputs include the current period's sync-committee Poseidon (150, 163). rotate (116) verifies a Groth16 proof (183) whose inputs are the next sync committee's SSZ hash (171-176) and its Poseidon commitment (181); a verified rotate stores the next period's commitment (setSyncCommitteePoseidon, 232). SYNC_COMMITTEE_SIZE = 512 (44): the circuits hash today's BLS-era SyncCommittee container. The Groth16 verifiers are compiled into this address; it has no owner and no upgrade path (EIP-1967 slot empty). EIP-8530's fork removes sync_aggregate from the beacon block, current_sync_committee and next_sync_committee from the state, and process_sync_aggregate from the state transition, and validator records take 32-byte XMSS keys: for the post-fork chain no step or rotate proof can verify, so headers and executionStateRoots stop advancing. The router's executeMessage needs an execution state root the client stored (TargetAMB.sol 73-74, implementation 0x137af790, the proxy's live implementation at this block) and executeMessageFromLog needs a stored header (121-122), so new messages from chain 1 revert. The fix is the router's setLightClientAndBroadcaster (TelepathyAccess.sol 108-124), gated by TIMELOCK_ROLE (a 7-day timelock): it can point chain 1 at a new light client, but that client needs a new proof program for a chain without sync committees, which is not a simple update; nothing is locked, the function dies: MEDIUM. The client is dormant at the block (head slot 6,422,688, stored 2023-05-12) and chain 1 is not frozen, so the path is open. The sibling card lightclient-aa1383ee-proof-verifier covers this address's BN254 quantum exposure; this card covers the fork-day stall.

### Checks

- Block 26,660,000: the source lines above (LightClient.sol; the router implementation's TargetAMB.sol and TelepathyAccess.sol), the router's chain-1 entry and frozen flag, the timelock's role and delay, the client's head and its timestamp, and the EIP-1967 slot.
- The fork facts read at consensus-specs specs/_features/pq/beacon-chain.md, pinned at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (BeaconBlockBody, BeaconState, process_block).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: written by parithosh:01a25f3a-cd7a from the lead's ruling on #3763, beside the sibling PQ-7 card; rated LOW for the live retarget path.
- 2026-12-20: #3829 (second reader): re-rated LOW to MEDIUM at step 2 of the rubric (who can fix it, and how): the retarget needs a new light client with a new proof program first, which AGENTS.md does not count as a simple update; the function dies with nothing locked. Added checks of the circuit, the router's frozen flag and the client's head.
