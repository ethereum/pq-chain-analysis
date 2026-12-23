---
id: synthwaveclaim-4744feb4-sender-gas-limits
format: 2
title: Synth Wave claims sent with a tight gas limit will run out of gas under EIP-8151
status: confirmed
severity: LOW
justification: A claim sent with a tight gas limit fails; the sender can raise the limit, and the contract is unchanged.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4744feb48a74cd8c3e7f6ba9ba97cd377416ba78'
  name: SynthwaveClaim
  code: verified
  code_url: https://etherscan.io/address/0x4744feb48a74cd8c3e7f6ba9ba97cd377416ba78#code
  copies: 1
  upgradeable: 'no'
  admin: '0x323211cd8c4dc8d678035cdd3cdab0b9b9927936'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Re-estimate the gas limit of claim transactions under EIP-8151 and leave more margin.
evidence_level: executed
checks:
- id: recover
  source: '0x4744feb48a74cd8c3e7f6ba9ba97cd377416ba78'
  file: src/SynthwaveClaim.sol
  line: 94
  has: ECDSA.tryRecover(claimDigest(c), signature)
  says: the voucher signature is recovered with OpenZeppelin ECDSA, which calls ecrecover with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-ok
  tx: '0x367e28b0754b8f0dbd379afd7ea6aeec2fd886444bb0d918e1348932740bab0e'
  to: '0x4744feb48a74cd8c3e7f6ba9ba97cd377416ba78'
  ok: true
  says: a real claim to this contract succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0x367e28b0754b8f0dbd379afd7ea6aeec2fd886444bb0d918e1348932740bab0e'
  run: today
  ok: true
  says: with today's price the claim succeeds with the gas its sender gave
  for:
  - justification
  - what
- id: replay-new
  replay: '0x367e28b0754b8f0dbd379afd7ea6aeec2fd886444bb0d918e1348932740bab0e'
  run: eip8151
  ok: false
  says: with EIP-8151's price the same claim reverts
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
- who: r-4744feb4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card). PQ-18 LOW stays LOW.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _claim (SynthwaveClaim.sol:94) uses ECDSA.tryRecover with all gas and a real claim tx succeeded; PQ-18 fits, no fixed gas, no other signed path, no other card on this issue."
  claims: "f43bde2125e1a2ec0ffe75c3057bc11bcf162c56cac1177664329a667910ecf2"
related: []
---

## What happens

This contract hands out NFTs against vouchers signed by a backend key, checked with ECDSA recovery. Each recovery costs more gas under EIP-8151. A real claim sent with a tight gas limit succeeds today and fails in the replay with the new price.

## Evidence

- [_claim](https://etherscan.io/address/0x4744feb48a74cd8c3e7f6ba9ba97cd377416ba78#code) recovers the voucher signer with ECDSA and forwards all remaining gas.
- [This claim](https://etherscan.io/tx/0x367e28b0754b8f0dbd379afd7ea6aeec2fd886444bb0d918e1348932740bab0e) succeeded; the study's replay with the new price reverts.

## Reviewer notes

### Mechanism

_claim (SynthwaveClaim.sol line 94) calls OpenZeppelin ECDSA.tryRecover, which uses the built-in ecrecover and so forwards all remaining gas to the precompile; no gas amount is fixed in the code. Under EIP-8151 the recovery costs up to 3,100 more, so a transaction whose gas limit leaves too little margin runs out of gas. The replay of tx 0x367e28b0 (block 26390852) succeeds as sent today and reverts under eip8151. The dossier has no eip8151_more_gas run for it, so that more gas fixes it rests on the code forwarding all gas, and the card stays a candidate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the code uses ecrecover through OpenZeppelin and forwards all gas (line 94).
- Ruled out: the signer's migration: the signer is a stored key (setSigner, onlyOwner) and is a separate notice, not part of this card.
- Ruled out: another replay, 0x11c06507, passes under eip8151 as sent, so only the tight-limit transaction fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
