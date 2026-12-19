---
id: romiddleescrow-3f8ecd78-rotate-signer-before-migrating
format: 2
title: "Escrow funding stops if the order signer's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the order signer's account takes real code; the owner can replace it after a delay."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3f8ecd78ef874edf838c6ee3af7362974e5cc4b1"
  name: "RoMiddleEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f8ecd78ef874edf838c6ee3af7362974e5cc4b1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x17bd8ff6ab1dc93cab2c9bcd97dc01e5e8d766ab"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Queue and apply a fresh order signer (Param.Signer) before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x3f8ecd78ef874edf838c6ee3af7362974e5cc4b1"
  file: "src/RoMiddleEscrow.sol"
  line: 264
  has: "if (ECDSA.recover(orderId, signature) != orderSigner) revert BadSignature();"
  says: "funding requires the stored order signer's signature"
  for: [what, evidence-1]
- id: setter
  source: "0x3f8ecd78ef874edf838c6ee3af7362974e5cc4b1"
  file: "src/RoMiddleEscrow.sol"
  lines: [547, 553]
  has: "if (param == Param.Signer) orderSigner = a;"
  says: "applying the pending signer replaces orderSigner"
  for: [justification, action]
- id: signer
  call: "0x3f8ecd78ef874edf838c6ee3af7362974e5cc4b1"
  fn: "orderSigner()(address)"
  is: "0x9e067e93ae985a51b1cad70a5d6f32316213b7a4"
  says: "the order signer is 0x9e06...b7a4"
  for: [evidence-2]
- id: signer-code
  code: "0x9e067e93ae985a51b1cad70a5d6f32316213b7a4"
  is: "empty"
  says: "the order signer is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fund (RoMiddleEscrow.sol:264) requires ECDSA.recover == stored orderSigner, a plain key; applyParam (547-553) after TIMELOCK replaces it; matches PQ-17, no other funding path."
  claims: "55aa76c514cfad054627217a3f40c3dcabcf069fa9f07f1dc399b5d4a0a65521"
related: [romiddleescrow-4618783b-rotate-signer-before-migrating]
---

## What happens

This escrow funds an order only with a signature by its order signer over the order id, recovered with ECDSA. If that signer's account takes real code, funding stops until the owner proposes and applies a new signer.

## Evidence

- [fund](https://etherscan.io/address/0x3f8ecd78ef874edf838c6ee3af7362974e5cc4b1#code) recovers the order id's signature and requires the stored order signer.
- [propose](https://etherscan.io/address/0x3f8ecd78ef874edf838c6ee3af7362974e5cc4b1#code) and applyParam replace the signer after a timelock.

## Reviewer notes

### Mechanism

fund (258-291) checks the pause flag and deadline, then requires ECDSA.recover(orderId, signature) == orderSigner (264). The signer is set in the constructor (215) and replaced by propose(Param.Signer) (535-539) followed by applyParam after TIMELOCK (547-553), both owner-driven. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 43 of the post-snapshot rows (#465, task #1436).
- The order signer is a plain key with nonce 0; the contract is not paused and holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
