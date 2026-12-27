---
id: evmzkmptvalidator-276816f1-proof-verifier
format: 2
title: zkBridge receipt validator accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'The oracle''s Safe can switch validators, but only to one that checks post-quantum proofs, which must be built first.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  name: "EvmZkMptValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x276816f1931afac123bdaea54aff02be6fd73e14#code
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
action: 'Build hash-based receipt proofs and have the oracle''s owner Safe set the new validator with setDefaultZkValidator.'
evidence_level: source
checks:
- id: verify
  source: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  file: EvmZkMptValidator.sol
  line: 24
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid zkProof\");"
  says: verifyTx returns a receipt only if its Groth16 proof verifies
  for: [what, evidence-1]
- id: pairing
  source: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  file: EvmZkMptVerifier.sol
  line: 132
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the check ends in the BN254 pairing precompile
  for: [what]
- id: default-validator
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "defaultZkValidator()(address)"
  is: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  says: this is the default zk validator of an active zkBridge oracle
  for: [what, justification]
- id: eid-30102
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "getZkValidator(uint32)(address)"
  args: ["30102"]
  is: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  says: eid 30102, the eid of the oracle's most recent inbound call, resolves to this validator too
  for: [what, justification]
- id: oracle-owner
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "owner()(address)"
  is: "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7"
  says: the oracle's owner (a Safe, shared with sibling zkBridge oracles) can set a different default validator
  for: [justification, action]
- id: oracle-admin
  storage: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000e16d201ca134345601631d327a971a3741646b0d"
  says: the oracle's EIP-1967 admin, a live contract, can upgrade it
  for: [justification, action]
- id: setter-no-restriction
  source: "0xdff54e8d2b31a197dc5859739e7177aa31fc3390"
  file: contracts/oracle/ZkBridgeOracleV2.sol
  line: 415
  has: "function setDefaultZkValidator(address _newDefaultZkValidator) external onlyOwner {"
  says: the owner can replace the default zk validator at any time; unlike the ACE's setProof, there is no restriction once set
  for: [justification, action]
- id: safe-threshold
  call: "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7"
  fn: "getThreshold()(uint256)"
  is: "3"
  says: the oracle's owner is a 3-of-N Gnosis Safe, a known operator
  for: [justification]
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
  note: "tools/verify_card.py, another model, from --prepare: verifyTx returns the receipt only after a BN254 Groth16 check (EvmZkMptValidator.sol 24, verifier 132); oracle 0x8ddf05f9 uses it by default, and its 3-of-N Safe can replace it (V2 415)"
  claims: "c580ad198b3c28fa2c1be2e46c65d4cfd95541f87ab9c1e477639745ebe1e201"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: oracle owner Safe (3-of-N) can call setDefaultZkValidator, but only to a validator with post-quantum proofs, which nobody has built; verifyTx is dormant but is the default."
  claims: "dbe852500d15a82aafe370df4b2f813c4192ef4d8318b41d4697892eb755f10f"
related: []
---

## What happens

This Polyhedra zkBridge validator returns a source-chain receipt to its caller when a Groth16 proof over BN254 of
its inclusion verifies. With the setup's trapdoor a quantum computer proves a receipt that never happened.

## Evidence

- In the [verified source](https://etherscan.io/address/0x276816f1931afac123bdaea54aff02be6fd73e14#code), verifyTx decodes a Groth16 proof and returns the receipt only if it verifies.

## Reviewer notes

### Mechanism

verifyTx (EvmZkMptValidator.sol 16-30) decodes the proof and inputs, verifies it (pairing precompile 0x08) and
returns the parsed receipt; it holds nothing and has no owner. Its own transaction history (direct and internal,
Blockscout) has exactly one item ever: its own creation at block 21,077,569 -- `verifyTx` has never once executed.
It is nonetheless the zkBridge oracle 0x8ddf...cb24's configured `defaultZkValidator` and the validator
`getZkValidator` returns for eids 30101 and 30102 (checked at the block); that oracle is active (50 `verifyByTx`
calls through its separate tx-receipt path, the last at block 26,259,865, and 50 `OracleNotified` outbound events,
the last at block 26,396,664 -- both via a different function than the one that would call this validator). Anyone
can call the oracle's `verify()`, which would call this validator and, on a verifying proof, mark a packet verified
at whatever receive library the destination OApp uses. The oracle's owner (a 3-of-N Gnosis Safe, 0xa926...a6d7,
getThreshold, shared with the sibling zkBridge oracles already carded) can replace the default zk validator at any
time with setDefaultZkValidator (ZkBridgeOracleV2.sol 415, onlyOwner, no restriction once set -- unlike the ACE's
setProof for the AZTEC validators, which refuses to modify an existing proof id); its proxy admin (0xe16d...46b0d,
live) can also upgrade the whole oracle. The setting can only name another validator, and one with post-quantum proofs has to be built first: MEDIUM.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts; the oracle calls and storage above.
- The validator's complete transaction history (Blockscout, direct + internal): 1 item, its own creation.
- The oracle's complete transaction history (Blockscout, 50 items): all `verifyByTx`, none plain `verify()`.
- Activity from XATU traces, grouped by call type.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: checked for #666 by CPerezz:01a257f1; closed the question (the oracle is this validator's default
  and active, though verify() itself has never been called); rated MEDIUM (reachable, owner/admin can fix), confirmed.
- 2026-12-09: re-rated for #666 by CPerezz:01a257f1 from MEDIUM to LOW; the oracle owner Safe (3-of-N) can replace
  the default zk validator at any time via setDefaultZkValidator, a known operator changing a setting.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
