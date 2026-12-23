---
id: bridgemintertl-d8878a2e-sender-gas-limits
format: 2
title: Neptune bridge mints sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate fixes
  it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  name: BridgeMinterTL
  code: verified
  code_url: https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90cf5721a285e71425752b86df434aafe7b259a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Ask whoever sends bridge calls to re-estimate their gas limit under EIP-8151 and leave margin.
evidence_level: executed
checks:
- id: bridge
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  line: 105
  has: require(checkEncoding(approvedMessage, messageHash, hashToVerify, approver)
  says: bridge checks the approver's signature through checkEncoding, which recovers it
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  file: BridgeMinterTL.sol
  line: 175
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover builtin, with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0x8a97ad42d54644c847a69c455dc9cfa1c4c71704e7dc9a6d61440e6dc0844240'
  to: '0xd8878a2ec434d1661940d4b2591b03cbef486ca8'
  ok: true
  says: a real bridge call to this address succeeded as sent
  for:
  - evidence-2
  - what
- id: today
  replay: '0x8a97ad42d54644c847a69c455dc9cfa1c4c71704e7dc9a6d61440e6dc0844240'
  run: today
  ok: true
  says: the call replays as sent under today's rules
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip8151
  replay: '0x8a97ad42d54644c847a69c455dc9cfa1c4c71704e7dc9a6d61440e6dc0844240'
  run: eip8151
  ok: false
  says: the same call fails under EIP-8151 alone
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8878a2e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Refuter agreed.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge (BridgeMinterTL.sol:105-106) checks both signatures via tryRecover's plain ecrecover builtin (line 175), no fixed gas, no pause flag or other path: a PQ-18 sender gas limit."
  claims: "e8042aa5c8c4b426c382c27d3b0f798ea25821debe8c970a1b889a49281bace9"
related: []
---

## What happens

BridgeMinterTL mints tokens for a bridge user once an approver and a notary sign, recovering both signatures with ECDSA and no fixed gas amount. A real bridge call sent here succeeds, and fails under EIP-8151 on its sender's gas limit.

## Evidence

- [bridge](https://etherscan.io/address/0xd8878a2ec434d1661940d4b2591b03cbef486ca8#code) checks both signatures with the ecrecover builtin, which forwards all but 1/64 of the gas.
- [A real bridge call](https://etherscan.io/tx/0x8a97ad42d54644c847a69c455dc9cfa1c4c71704e7dc9a6d61440e6dc0844240) succeeds as sent and fails when replayed under EIP-8151.

## Reviewer notes

### Mechanism

bridge (lines 96-125) calls checkEncoding twice (lines 105-106); tryRecover (lines 164-181) calls the ecrecover builtin at line 175, which forwards all but 1/64 of the remaining gas. The traced call 0x8a97... had a gas limit of 99,931 and used 94,916 today; the EIP-8151 replay reverts. No more-gas replay is in the dossier, so that more gas fixes it rests on the code forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the builtin ecrecover gives none (line 175).
- Ruled out: the approver and notary are stored keys with no setter in the source (lines 13-14, 33-40); a migration notice on them is a separate finding if the reader links one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
