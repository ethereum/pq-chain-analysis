---
id: contract-be93c974-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: 'Same request: own key''s signature passes the signature check, a different signature fails it.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe93c9747fa13a8647988c61e186e1bfe14b2123'
  code: bytecode
  code_url: https://etherscan.io/address/0xbe93c9747fa13a8647988c61e186e1bfe14b2123#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: own
  call: '0xdc1f854bd17f847b5c6498ea3607f43054b4869e'
  data: '0xbb92aa62000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000dc1f854bd17f847b5c6498ea3607f43054b4869e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041168188f3878fa3886e9f07f46e036ce9ddc499f6851af53cb194fab58525d0b9215824aa9ff6d24039e616ee9ab60ad2e45ef7e8d2a81c18935a9f58a8d4104c1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: swap failed
  override:
    '0xdc1f854bd17f847b5c6498ea3607f43054b4869e':
      code: '0xef0100be93c9747fa13a8647988c61e186e1bfe14b2123'
      stateDiff:
        '0xb803f0eed85cadba44917cc76331ec30fde78ee31796d820b7237cda7b5ff818': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an account given the delegation (one slot set) passes the signature check for its own key, reverts later
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xdc1f854bd17f847b5c6498ea3607f43054b4869e'
  data: '0xbb92aa62000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000dc1f854bd17f847b5c6498ea3607f43054b4869e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a8d3d2621084a2972f389506de7d3b1b3553ee2a38e59c7d85e94a36df2d02e47bb6559239f9e3e13648a8b36add7a6edd95587635a1adef1f6bf362cfff19121b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: bad sig
  override:
    '0xdc1f854bd17f847b5c6498ea3607f43054b4869e':
      code: '0xef0100be93c9747fa13a8647988c61e186e1bfe14b2123'
      stateDiff:
        '0xb803f0eed85cadba44917cc76331ec30fde78ee31796d820b7237cda7b5ff818': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same request with a different signature reverts with bad sig
  for:
  - evidence-1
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
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter was unsure, objections: action empty and no live/dormant state stated from guards read; what the code
    does after the signature check (''swap failed'') and whether anything uses this address are not established
    (wording, fixed or accepted by the reader).'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both differential calls ran at the block: own signature reverts 'swap failed', altered signature reverts 'bad sig'; calldata differs only in signature bytes, slot condition stated."
  claims: "8bed584af81b48de396abb01eb3703bf99c95495e56c39d7e51d2e63dcae91c0"
related: []
---

## What happens

An account given only an EIP-7702 delegation to this address, with one storage slot set, reverts with 'swap failed' for a request signed by its own key, and with 'bad sig' for the same request with a different signature.

## Evidence

- [The code](https://etherscan.io/address/0xbe93c9747fa13a8647988c61e186e1bfe14b2123#code) is unverified bytecode; the two calls on an account given the delegation differ only in the signature.

## Reviewer notes

### Mechanism

own and other call the same request on a throwaway account whose code is overridden to the delegation to this address with one storage slot set; they differ only in the signature bytes, and only the second reverts with 'bad sig'.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
