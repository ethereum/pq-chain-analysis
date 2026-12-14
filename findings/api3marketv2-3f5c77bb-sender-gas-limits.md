---
id: api3marketv2-3f5c77bb-sender-gas-limits
format: 2
title: API3 Market hash updates sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all remaining gas, so a new estimate fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  name: Api3MarketV2
  code: verified
  code_url: https://etherscan.io/address/0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811#code
  copies: 1
  admin: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Re-estimate the gas limit of registerHash calls, batched or not, after EIP-8151 activates.
evidence_level: executed
checks:
- id: register
  source: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  file: contracts/access/HashRegistry.sol
  line: 131
  has: function registerHash(
  says: registerHash is the entry point that checks signatures
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  file: contracts/access/HashRegistry.sol
  line: 153
  has: signers[ind] = ECDSA.recover(
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ec-all-gas
  source: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  file: contracts/vendor/@openzeppelin/contracts@5.0.2/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ecrecover is called with all remaining gas, no fixed amount
  for:
  - evidence-1
  - justification
- id: tx-ok
  tx: '0x7aef73ffd7af1e2203a4fe16b25e15cce1e082940aea4b20849899703fad0293'
  to: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  ok: true
  says: the real batch to this contract succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x7aef73ffd7af1e2203a4fe16b25e15cce1e082940aea4b20849899703fad0293'
  run: today
  ok: true
  says: the batch replays as sent under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x7aef73ffd7af1e2203a4fe16b25e15cce1e082940aea4b20849899703fad0293'
  run: eip8151
  ok: false
  says: the same batch fails under EIP-8151 alone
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
- who: r-3f5c77bb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Refuter agreed with the card; its wording was corrected after the card reviewer''s rejection (mechanism
    no longer says the card stays a candidate; the gas figures left the card text).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x7aef\u20260293 (gas limit 113,952, used 103,157) holds 7 ECDSA.recover calls; 4 cold recoveries add 12,400 gas under EIP-8151, above the 10,795 headroom."
  claims: "8109e971a58d5f95312d1f2460a98391a5f116d784af28f95f9e70d0fbf7f808"
related: []
---

## What happens

API3 Market V2 registers a hash when listed signers sign it, recovering each signature with ECDSA. A real batch of registerHash calls succeeds today but fails under EIP-8151 at its sender's gas limit.

## Evidence

- [registerHash](https://etherscan.io/address/0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811#code) recovers each signature with ECDSA and forwards all remaining gas.
- [A real batch](https://etherscan.io/tx/0x7aef73ffd7af1e2203a4fe16b25e15cce1e082940aea4b20849899703fad0293) succeeded in block 26,434,597 and runs out of gas under EIP-8151.

## Reviewer notes

### Mechanism

registerHash (HashRegistry.sol, lines 131-186) recovers every signature with OpenZeppelin 5.0.2 ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142). Under EIP-8151 each recovery costs up to 6,100 gas instead of 3,000, so a call sent with a tight limit runs out. The sample transaction is a tryMulticall containing registerHash; it has a gas limit of 113,952 and used 103,157 today. The replay record lacks a run with more gas; that more gas fixes it rests on the code forwarding all gas (ECDSA.sol line 142).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Recovered signers in that transaction are plain accounts with no code, so the signer-migration effect (a separate notice) is not claimed here.
- Ruled out: No fixed gas amount is given to ecrecover: ECDSA.sol line 142 forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
