---
id: uni-1f9840a8-sender-gas-limits
format: 2
title: UNI signed delegations with gas limits estimated before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: Delegations whose tight limit was estimated before activation run out of gas; the sender sets the
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  name: Uni
  project: uniswap
  code: verified
  code_url: https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 448859
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Relayer 0x9b4b7bd2c83b4116c2f08d2b01ae56fa55e761e1: re-estimate delegateBySig limits after activation;
  resend any that ran out.'
evidence_level: executed
checks:
- id: bysig-recover
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 446
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with a plain ecrecover, no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  file: Uni.sol
  line: 450
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
  - whose
- id: tx
  tx: '0x04d967fb5be8449f715f75e2ca71f0b154a4f855ce746c4f8862975d5e3a2526'
  to: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  ok: true
  says: a real delegateBySig sent directly to this address succeeds today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-older
  tx: '0x1b03b68844f2c49158853c34b1f2b460f26cb7af3d50d264d5312e3ca63342c1'
  to: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  ok: true
  says: an earlier delegateBySig from the same sender, with the same limit, succeeds
  for:
  - what
- id: delegator
  logs: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  topic: '0x3134e8a2e6d97e929a7e54011ea5485d7d196dd5f0ba4d4ef95803e8e3fc257f'
  topics:
  - '0x0000000000000000000000009c57027b1eca93093a6f446422c59c85a5a3fa52'
  from: 26426725
  to: 26426725
  count: 1
  says: in that block the delegation moved the votes of holder 0x9c57...fa52, not of the sender
  for:
  - action
  - evidence-2
  - what
  - whose
- id: sender
  code: '0x9b4b7bd2c83b4116c2f08d2b01ae56fa55e761e1'
  is: empty
  says: the sender is an account without code, which sets its own gas limit
  for:
  - action
  - justification
  - what
- id: sender-nonce
  nonce: '0x9b4b7bd2c83b4116c2f08d2b01ae56fa55e761e1'
  is: 1495
  says: the sender has nonce 1495 at the block
  for:
  - notes
- id: r-today
  replay: '0x04d967fb5be8449f715f75e2ca71f0b154a4f855ce746c4f8862975d5e3a2526'
  run: today
  ok: true
  says: replayed today the delegation reproduces its receipt (126,978 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x04d967fb5be8449f715f75e2ca71f0b154a4f855ce746c4f8862975d5e3a2526'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 128,065 limit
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
- who: r-1f9840a8-gas, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: the UNI token (no admin, not upgradeable). delegateBySig recovers with
    ecrecover given all gas. LOW PQ-18, impact liveness, candidate: the replayed delegateBySig 0x04d9...2526 (sent
    directly to UNI by relayer 0x9b4b...61e1 for holder 0x9c57...fa52; limit 128,065, used 126,978) runs out of
    gas under EIP-8151; the relayer''s limits sit ~0.9% above use (it estimates each call), so only calls estimated
    before activation fail; holders can always call delegate() directly. No more-gas run exists, so no figure. Replay
    record copied into this row''s dossier by the author. Refuter agreed with no objection; on its wording point
    the reader made the action say to re-estimate after activation and resend (reopened once to fix the action''s
    length), and resubmitted ACCEPTED.'
related: []
---

## What happens

UNI's delegateBySig recovers a holder's signature with ecrecover, given all gas, and moves that holder's votes. A real one sent by a relayer with a tight limit runs out of gas replayed under EIP-8151. That relayer's limits track the gas used, so its delegations estimated before activation fail.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984#code) recovers the signer with ecrecover, with no gas amount set in code, and delegates that signer's votes.
- [A real delegation](https://etherscan.io/tx/0x04d967fb5be8449f715f75e2ca71f0b154a4f855ce746c4f8862975d5e3a2526) sent by a relayer for a holder succeeds today and runs out of gas replayed under EIP-8151.

## Reviewer notes

### Mechanism

delegateBySig (Uni.sol 442-451) recovers the signer with Solidity's ecrecover (line 446; all remaining gas, no gas amount in code), requires a non-zero result and the signer's nonce, and delegates the signer's votes (450). Anyone may send it; the sender sets the gas limit. 0x04d967fb...2526 (block 26,426,725) was sent by 0x9b4b7bd2c83b4116c2f08d2b01ae56fa55e761e1 (no code; has nonce 1495 at the block) for delegator 0x9c57027b1eca93093a6f446422c59c85a5a3fa52. Limit 128,065, used 126,978 today. Replays (copied from the removed 0x448a9c8a25dc1ec8af43c351bdd0919acbc5be7e row): today reproduces the receipt; under EIP-8151 it runs out of gas at its limit. No eip8151_more_gas run exists, so no extra-gas figure is given. In blocks 25,788,999 to 26,438,999 this token's DelegateChanged logs show 11 delegateBySig transactions sent to it directly, all from 0x9b4b...61e1, with limits that track gas used: 10 were 1,025 to 1,087 above it (e.g. 0x1b03b688...42c1, limit 128,065, used 126,978), one 5,223 above. So that sender estimates per transaction: its delegations estimated before activation and mined after fail. A holder can still call delegate directly, which recovers nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: line 446 is Solidity's plain ecrecover, which forwards all gas.
- Ruled out: a bundled step that checks the same signer: 0x04d967fb calls delegateBySig on this address directly; its receipt logs only from this address.
- Ruled out: a lasting stop: the sender's limits track the gas used, so limits estimated after activation include the new price.
- Ruled out: other direct delegateBySig senders: none in that range besides 0x9b4b...61e1; permit senders were not surveyed (Approval logs do not tell a permit from an approve).
- Ruled out: the signer replay 0xca6bb5cb7acacc8e4c3ae57f73ae3b6dbd7bc77771881e9924c857c35d3987a5 is a transaction to 0xa8c1c98aaf99a5dfc907d61b892b2ad624901185; the study recorded it passing under EIP-8151 alone.
- Ruled out: the holders' migration notice is the separate card uni-1f9840a8-signed-shortcut-lost, not folded here.

### Questions

- A replay of 0x04d967fb5be8449f715f75e2ca71f0b154a4f855ce746c4f8862975d5e3a2526 with 300,000 more gas (run eip8151_more_gas) would show that the sender's limit alone decides and give the extra gas it used; the dossier has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
