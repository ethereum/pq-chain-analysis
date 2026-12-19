---
id: contract-a5646ba7-rotate-signer-before-migrating
format: 2
title: Claim contract's signing key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the signing key's account takes real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5646ba7f8fa7339f3de65d08d9667451abcb024'
  code: bytecode
  code_url: https://etherscan.io/address/0xa5646ba7f8fa7339f3de65d08d9667451abcb024#code
  proxy_of: '0x843e8d29dea53b29fb9815237579b246c887f601'
  copies: 2
  family: 84c7bf48c50b5f65d6834ef000b98bd7
  upgradeable: 'yes'
  admin: '0xda427b8522f319f1b56cb496466f5aa9ca6e161b'
value:
  usd: 20454
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSignOwner before the signing account moves to real code.
evidence_level: bytecode
checks:
- id: claim
  tx: '0xee4c890370afe6f277378c45216e192188b218985d11d595eb6acc9e05acd269'
  to: '0xa5646ba7f8fa7339f3de65d08d9667451abcb024'
  ok: true
  says: a claim with selector 0xce77c573 to this contract succeeded in 2023
  for:
  - evidence-2
  - what
- id: recover
  bytecode: '0x843e8d29dea53b29fb9815237579b246c887f601'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x843e8d29dea53b29fb9815237579b246c887f601'
  has: 6008549091506001600160a01b03808316911614
  says: the recovered address is compared with the address stored in slot 8
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x843e8d29dea53b29fb9815237579b246c887f601'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the implementation, so signers are never asked
  for:
  - justification
  - what
- id: setter
  selector: '0x843e8d29dea53b29fb9815237579b246c887f601'
  fn: setSignOwner(address)
  says: the implementation has the setSignOwner selector
  for:
  - action
  - justification
- id: adminchk
  bytecode: '0x843e8d29dea53b29fb9815237579b246c887f601'
  has: 6000546001600160a01b03163314
  says: the setter path requires the caller to be the address in slot 0
  for:
  - action
  - justification
- id: zero
  bytecode: '0x843e8d29dea53b29fb9815237579b246c887f601'
  has: 6008546001600160a01b03828116911614
  says: the setter path compares the new key with the key in slot 8 and rejects an unchanged one
  for:
  - action
- id: admin
  call: '0xa5646ba7f8fa7339f3de65d08d9667451abcb024'
  fn: admin_()(address)
  is: '0xb23072040b02602a6c2f6cb8d3cff92ad6b904f6'
  says: the admin getter returns this address
  for:
  - action
  - justification
- id: signer
  call: '0xa5646ba7f8fa7339f3de65d08d9667451abcb024'
  fn: signOwner_()(address)
  is: '0xb25c8c93869bef9508b83eb254763f63530c631d'
  says: the stored signing key is this address
  for:
  - what
- id: signer-eoa
  code: '0xb25c8c93869bef9508b83eb254763f63530c631d'
  is: empty
  says: the signing key is a plain account with no code at the block
  for:
  - what
- id: paid
  logs: '0xa5646ba7f8fa7339f3de65d08d9667451abcb024'
  topic: '0x70eb43c4a8ae8c40502dcf22436c509c28d6ff421cf07c491be56984bd987068'
  from: 16383611
  to: 16383611
  count: 4
  says: the contract emitted its payout event four times in the block of that claim (one is the claim's, paid to
    the caller)
  for:
  - evidence-2
  - what
- id: slot0
  storage: '0xa5646ba7f8fa7339f3de65d08d9667451abcb024'
  slot: '0x0'
  is: '0x000000000000000000000000b23072040b02602a6c2f6cb8d3cff92ad6b904f6'
  says: slot 0, which the setter checks the caller against, holds the admin address
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5646ba7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified proxy (impl 0x843e..f601, read from bytecode): claim recovers with all gas and requires
    the stored signOwner; admin''s setSignOwner replaces it; no ERC-1271 selector; whose and the claimers'' direct
    path left unestablished; candidate INFORMATIONAL PQ-17 as filed; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: ecrecover result compared with slot-8 signer, no isValidSignature, setSignOwner admin-gated, 2023 claim succeeded"
  claims: "7a5533fd399ba4d9ab92507ab2065c15449236b0faf2d7d94cece9ed735ca83a"
related: []
---

## What happens

This contract pays out to callers who bring a signature from its stored signing key. If the signing account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0x843e8d29dea53b29fb9815237579b246c887f601#code) recovers the signer and requires it to equal the stored key.
- [A 2023 claim](https://etherscan.io/tx/0xee4c890370afe6f277378c45216e192188b218985d11d595eb6acc9e05acd269) went through the signed claim function.

## Reviewer notes

### Mechanism

Unverified proxy; implementation 0x843e...f601 (reads from bytecode and a local decompile, not verified source). The claim function (selector 0xce77c573) reverts while paused, hashes the chain id, the caller and the claim list, wraps the hash as an Ethereum signed message, recovers with ecrecover (precompile 0x01, all gas forwarded) and requires the result to equal storage slot 8 (signOwner_). It then pays the caller. setSignOwner (0xfe1977f9) is callable by the account in slot 0 (admin_) and writes a non-zero new key to slot 8.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the implementation, so a signer with real code is never asked.
- Ruled out: a fixed-gas recovery: the staticcall forwards GAS, so no gas amount is fixed.
- Ruled out: key unset or paused: slot 8 holds a key and isPaused_() is false at the block.
- Ruled out: a direct-call path for claimers: not shown; only the signed function was read for claims.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
