---
id: ussev2pair-752c25d5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x752c25d58e027a501912c47b50d4c3aedc27b073'
  name: USSEV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x752c25d58e027a501912c47b50d4c3aedc27b073#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the account instead of permit before moving the account to real code.
evidence_level: source
checks:
- id: src
  source: '0x752c25d58e027a501912c47b50d4c3aedc27b073'
  file: contracts/USSEV2ERC20.sol
  lines:
  - 168
  - 169
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x752c25d58e027a501912c47b50d4c3aedc27b073'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: valid
  call: '0x752c25d58e027a501912c47b50d4c3aedc27b073'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - '5'
  - '4000000000'
  - '27'
  - '0xf8a6a89400a1c42475984f470092ef9800ed70283c3c99fb5acf43d001d1f502'
  - '0x3864d6ab1fe3b279b1316fd8cecec24e7147c9d367b73d75449755c8ef80cf20'
  says: a valid signature by the owner's key is accepted with no stub
  is: []
  for:
  - what
- id: badnostub
  call: '0x752c25d58e027a501912c47b50d4c3aedc27b073'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - '5'
  - '4000000000'
  - '28'
  - '0x5c4bf0d28b3f5f781e0381dc91a39b7f6346ce0e332608797fedc77570d5e063'
  - '0x123ce5afddb99f727f4dad56a7463143581a0bc8b2211ab5380116a35ce05a09'
  says: a signature by another key is refused
  reverts_with: 'USSEV2: INVALID_SIGNATURE'
  for:
  - what
- id: badstub
  call: '0x752c25d58e027a501912c47b50d4c3aedc27b073'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - '5'
  - '4000000000'
  - '28'
  - '0x5c4bf0d28b3f5f781e0381dc91a39b7f6346ce0e332608797fedc77570d5e063'
  - '0x123ce5afddb99f727f4dad56a7463143581a0bc8b2211ab5380116a35ce05a09'
  says: the same refusal when the owner's account has code answering the ERC-1271 magic value
  reverts_with: 'USSEV2: INVALID_SIGNATURE'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: directstub
  call: '0x752c25d58e027a501912c47b50d4c3aedc27b073'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '5'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 'true'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve from an account with that code succeeds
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
reviews:
- who: r-0x752c25d5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (contracts/USSEV2ERC20.sol:168-169); valid owner signature accepted, wrong one refused even with ERC-1271 stub; approve from stub account succeeds"
  claims: "2e953c0efef0e577833b4ae28b9e9e5d5343e92320de88fbf5c3974a161b736d"
related: []
---

## What happens

Permit accepts a signature only when ecrecover returns the owner. Total supply reads 0, so no one holds a balance yet. Holders whose accounts take real code lose permit; approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x752c25d58e027a501912c47b50d4c3aedc27b073#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

src shows permit recovering with ecrecover and comparing to the owner. valid: a signature by the owner's key is accepted. badnostub and badstub: a signature by another key is refused the same way whether or not the owner's account holds code that answers the ERC-1271 magic value. directstub: approve from such an account succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub refuses a wrong signature although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
