---
id: lulupunk-620de236-signed-shortcut-lost
format: 2
title: Signed meta-transactions stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for such holders while the direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  name: lulupunk
  code: verified
  code_url: https://etherscan.io/address/0x620de236fcce1e061725f382be3d1bf689f29a5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe8511a197b8295d4ae68cfea009d20c0369a3422'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve directly instead of signing a meta-transaction before moving their account
  to real code.
evidence_level: source
checks:
- id: exec
  source: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  file: lulupunk.sol
  line: 132
  has: function executeMetaTransaction(
  says: the signed entry point
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  file: lulupunk.sol
  line: 198
  has: ecrecover(
  says: verify compares the signer argument with the ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  file: lulupunk.sol
  line: 1257
  has: function approve(address to, uint256 tokenId)
  says: approve is the direct call
  for:
  - action
- id: valid-sig
  call: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0xa22cb4650000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001'
  - '0xc307cdf666f355e483b061d0bfa177c81843938d5c998f33152889080f9a65e1'
  - '0x4610f7877ac12c8c71b119012574e54c752d403868a2898345cac09e6f491cc4'
  - 27
  says: a valid signature by a key with no code is accepted
  is: 0x
  for:
  - what
- id: stub-bad
  call: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0xa22cb4650000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001'
  - '0xc307cdf666f355e483b061d0bfa177c81843938d5c998f33152889080f9a65e1'
  - '0x4610f7877ac12c8c71b119012574e54c752d403868a2898345cac09e6f491cc4'
  - 28
  says: with a stub answering the ERC-1271 magic value at the user, a signature recovering to another address reverts
  reverts: true
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: plain-bad
  call: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0xa22cb4650000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001'
  - '0xc307cdf666f355e483b061d0bfa177c81843938d5c998f33152889080f9a65e1'
  - '0x4610f7877ac12c8c71b119012574e54c752d403868a2898345cac09e6f491cc4'
  - 28
  says: the same call without the stub also reverts
  reverts: true
  for:
  - justification
  - what
- id: approve
  call: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  fn: approve(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 1
  from: '0x20c21c1af8cf060482c3f6d02d1b64a1b4b5413f'
  is: []
  says: approve from the holder of token 1 does not revert
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x620de236fcce1e061725f382be3d1bf689f29a5c'
  fn: totalSupply()(uint256)
  is: 219
  says: total supply is 219
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x620de236, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: a relayed call accepts only an ECDSA recovery equal to the user, the holder''s
    own approval works; live (tokens exist, a valid signature accepted); refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() (lulupunk.sol:198) requires signer == ecrecover; stub-bad and plain-bad both revert; valid-sig accepted; approve works from a holder; no ERC-1271 path in source."
  claims: "e8e0ebf5119c4661aef88f99d82c0e5a05f2391530b56354e6ad21110a5adab8"
related: []
---

## What happens

executeMetaTransaction acts for a user only when ECDSA recovery returns that user's address. Code at the user that answers the ERC-1271 magic value changes nothing: the same bad signature reverts either way. A holder can still call approve directly. 219 tokens exist; a valid signature is accepted.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x620de236fcce1e061725f382be3d1bf689f29a5c#code) accepts the call only if the recovered address equals the user.

## Reviewer notes

### Mechanism

exec and ecrec show the signed entry and its comparison; valid-sig is accepted; stub-bad and plain-bad are the same call with and without a stub at the user and both revert; approve works from a holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub-bad against plain-bad: a user with code answering the magic value does not change the result.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
