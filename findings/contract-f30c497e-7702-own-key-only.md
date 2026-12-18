---
id: contract-f30c497e-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: confirmed
severity: INFORMATIONAL
justification: A signature by another key was refused, so the account's own key must stay the signer.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf30c497ef8c3757172da97a25b7e66eebfc4fea5'
  code: bytecode
  code_url: https://etherscan.io/address/0xf30c497ef8c3757172da97a25b7e66eebfc4fea5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the account's own key as signer; do not move the account to real code first.
evidence_level: bytecode
checks:
- id: sel
  selector: '0xf30c497ef8c3757172da97a25b7e66eebfc4fea5'
  fn: executeBatch((address,uint256,bytes)[],bytes)
  says: the runtime code carries this function's selector
  for:
  - evidence-1
- id: own
  call: '0xe3e9d0f7340e0e5215666abfc60ef241c05e297f'
  data: '0x5885bbcf0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b33765c30358d47cd0397967cb6e33d3b177b8f809977c6f72fc86980705fe9226086237e85800ca53ced6c9e1c106764e8fe9ba7d8f155b3405d265083c191b1b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xe3e9d0f7340e0e5215666abfc60ef241c05e297f':
      code: '0xef0100f30c497ef8c3757172da97a25b7e66eebfc4fea5'
  says: an account given only this delegation accepts a batch call whose signature is its own key's over the digest
    the code recovers against
  for:
  - action
  - justification
  - what
- id: other
  call: '0xe3e9d0f7340e0e5215666abfc60ef241c05e297f'
  data: '0x5885bbcf0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417fa9a64ffd299645545646fbf3cfbf251e644dde955686602daa70bd96d63f0c5b2bc350932c95d4e0a3e2c3713fc5e9b79c3e055100d8ad6d3981a9ec7c2acb1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'BatchCallRescue: invalid signer'
  override:
    '0xe3e9d0f7340e0e5215666abfc60ef241c05e297f':
      code: '0xef0100f30c497ef8c3757172da97a25b7e66eebfc4fea5'
  says: the same call with the signature of another key over the same digest reverts with the revert text in the
    code
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: rb-0xf30c497e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and other calls (same override, same digest, same data) differ only in the signature's r,s words; own returns 0x, other reverts 'BatchCallRescue: invalid signer', backing the card."
  claims: "48d0005410c4bd5bd059fa7dca5b964d86eeb8b62b161bee26ffdb3a917fa8a0"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Code page of the delegated logic. All 3 checks re-ran ok on the node at block 26,438,999."
  claims: "f52ddb704945914d09ddd845895507ff409e56624105f7c70e59283539993cf1"
related: []
---

## What happens

An account given this delegation accepts a batch call when the signature recovers to the account's own key, and reverts for another key's signature.

## Evidence

- [Code page](https://etherscan.io/address/0xf30c497ef8c3757172da97a25b7e66eebfc4fea5#code) of the delegated logic.

## Reviewer notes

### Mechanism

own: an account given only this delegation accepts the call with its own key's signature; other: the same call with another key's signature reverts. sel: the runtime carries the entry's selector.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
