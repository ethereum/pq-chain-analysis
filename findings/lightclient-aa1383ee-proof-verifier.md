---
id: lightclient-aa1383ee-proof-verifier
format: 2
title: Succinct light client stores roots on BN254 proofs a quantum computer forges
status: confirmed
severity: MEDIUM
justification: "Wired into the live mainnet router; a 3-of-4 Guardian Safe can freeze it at once, a 7-day timelock can replace it."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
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
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Freeze chain 1 on the router at once, and retarget it at a hash-based light client through the timelock."
evidence_level: source
checks:
- id: step
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 94
  has: "function step(LightClientStep memory update) external {"
  says: anyone may submit a step update
  for: [what, evidence-1]
- id: verify
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 163
  has: "require(verifyProofStep(proof.a, proof.b, proof.c, inputs));"
  says: a step needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: rotate
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 183
  has: "require(verifyProofRotate(proof.a, proof.b, proof.c, inputs));"
  says: so does a sync-committee rotation
  for: [notes]
- id: store
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 218
  has: "executionStateRoots[slot] = executionStateRoot;"
  says: a verified step stores an execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: StepVerifier.sol
  line: 129
  has: "staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: router-points
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [1]
  is: "0xaa1383Ee33c81Ef2274419dd5e0Ea5cCe4baF6cC"
  says: Telepathy's mainnet router uses this copy for chain 1
  for: [what, justification, action, evidence-2]
- id: not-frozen
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "frozen(uint32)(bool)"
  args: [1]
  is: false
  says: chain 1 is not frozen on the router
  for: [what, evidence-2]
- id: consistent
  call: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  fn: "consistent()(bool)"
  is: true
  says: the light client reports itself consistent
  for: [what, evidence-2]
- id: noupgrade
  storage: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: no EIP-1967 implementation is set; this light client has no owner of its own
  for: [upgradeable]
- id: guardian-role
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041", "0xd1999B562e74d9fbf57b4479b3fe8748BDF4e4A0"]
  is: true
  says: the Guardian Safe holds the router's GUARDIAN_ROLE, which can freeze a chain at once
  for: [justification, action]
- id: guardian-safe
  call: "0xd1999b562e74d9fbf57b4479b3fe8748bdf4e4a0"
  fn: "getThreshold()(uint256)"
  is: 3
  says: the Guardian Safe needs 3 of its owners to act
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
  for: [justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: step (LightClient.sol:94) needs a Groth16 proof (163, pairing 0x08) and stores the root (218); router uses it for chain 1, unfrozen; guardian freeze and timelock retarget confirmed"
  claims: "4142faf34d592a238668275f55989ad6d755576282ca9f8bf08ed6d74ce2ff04"
related: [lightclient-aa1383ee-sync-committee-removed]
---

## What happens

This Succinct (Telepathy) light client stores Ethereum consensus execution state roots once a Groth16 proof over
BN254 verifies. With the setup's trapdoor a quantum computer proves a false root, and any bridge that reads this
client accepts messages proven against it.

## Evidence

- In the [verified source](https://etherscan.io/address/0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc#code), step (open to anyone) verifies a Groth16 proof and stores the execution state root for the slot.
- Telepathy's [mainnet router](https://etherscan.io/address/0x41EA857C32c8Cb42EEFa00AF67862eCFf4eB795a#code) is wired to use this copy for chain 1, is not frozen for it, and the copy reports itself consistent.

## Reviewer notes

### Mechanism

step and rotate (LightClient.sol 94-128) verify Groth16 proofs (StepVerifier and RotateVerifier, pairing precompile
0x08) over the sync committee's Poseidon commitment and store finalized header and execution state roots; step is
permissionless. Telepathy's mainnet TelepathyRouter currently points its chain-1 entry at this exact address (not
frozen, and the light client reports consistent), so a forged step could store an arbitrary root that the router's
executeMessage/executeMessageFromLog would accept once the slot's delay has passed. The light client itself has no
owner or upgrade path; the router's GUARDIAN_ROLE (a 3-of-4 Gnosis Safe) can freeze chain 1 at once, and its
TIMELOCK_ROLE (a 7-day timelock) can retarget chain 1 at a different light client. Three other copies of this code
family exist in the census rows.

### Checks

- Block 26,588,000: the source lines above; the router's lightClients, frozen, hasRole and the light client's
  consistent and EIP-1967 slot; the Guardian Safe's threshold and the timelock's delay; the scaffold's header facts.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; the mainnet router is wired to this copy for chain 1 and not
  frozen; its Guardian Safe (3-of-4) can freeze it at once and its timelock (7 days) can replace it: MEDIUM.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; a forged root lets executeMessage accept a message as if
  the router itself sent it, releasing funds an app trusts it for: impact corrected from funds-locked to funds-loss.
