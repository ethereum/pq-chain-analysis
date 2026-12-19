---
id: contract-050d83f5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signed permit stops for an owner that takes real code; approve by the owner still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x050d83f5015c8755354c2332f860566295e9aab7'
  code: bytecode
  code_url: https://etherscan.io/address/0x050d83f5015c8755354c2332f860566295e9aab7#code
  copies: 83
  family: 4fcac61b463c4b85f8d81fbb5bf6c971
  admin: '0x1bfd64ab61eacf714b2aa37347057203f3aca71f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve from the account before moving it to real code, instead of relying on
  a signed permit.
evidence_level: source
checks:
- id: ecr
  source: '0xdf9832fd5583f3ed52c28d401cde96ba51bd1b41'
  file: src/base/ERC20.sol
  line: 345
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xdf9832fd5583f3ed52c28d401cde96ba51bd1b41'
  file: src/base/ERC20.sol
  line: 351
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x050d83f5015c8755354c2332f860566295e9aab7'
  fn: totalSupply()(uint256)
  is: 1000000000000
  says: the token has a nonzero total supply
  for:
  - notes
- id: live
  call: '0x050d83f5015c8755354c2332f860566295e9aab7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xC913Fb952b1216257788258f3e307EB0B8933042'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0x7d8d4624f25112ee082dc8c681af4bf47f6d2c6e0e56fef96a89a5aeee80ffc9'
  - '0x13c8bd5eb4b3e7e0b2520953a26e7c797d799ef4ee38ca24bf000ed4a9efe59a'
  is: 0
  says: permit accepts a valid signature by a throwaway owner
  for:
  - what
- id: junk
  call: '0x050d83f5015c8755354c2332f860566295e9aab7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xC913Fb952b1216257788258f3e307EB0B8933042'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xddafbaef'
  says: the same call with a bad signature reverts
  for:
  - what
- id: stubrev
  call: '0x050d83f5015c8755354c2332f860566295e9aab7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xC913Fb952b1216257788258f3e307EB0B8933042'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xddafbaef'
  override:
    '0xc913fb952b1216257788258f3e307eb0b8933042':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner the bad signature reverts the same way
  for:
  - justification
  - what
- id: approve
  call: '0x050d83f5015c8755354c2332f860566295e9aab7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xC913Fb952b1216257788258f3e307EB0B8933042'
  is: true
  override:
    '0xc913fb952b1216257788258f3e307eb0b8933042':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the owner with that code can still call approve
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
- who: r-0x050d83f5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified clone code): permit recovers with
    ecrecover only and compares the result to the owner, no ERC-1271 branch, approve works; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner equality (ERC20.sol:345,351); at the token a valid sig passes, a bad one reverts InvalidPermit with or without ERC-1271 code, approve works"
  claims: "35271642ded0e8b04af3e3b8acdaf5160f0cca9df1cf5219297f2ec68fa3f2fe"
related: []
---

## What happens

The token's permit recovers the signer with the ecrecover precompile and accepts it only if it equals the owner. An owner with code that answers ERC-1271 is not asked: a bad signature still reverts, so a holder whose account takes real code loses permit. The holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0xdf9832fd5583f3ed52c28d401cde96ba51bd1b41#code) recovers with ecrecover and compares the result to the owner.

## Reviewer notes

### Mechanism

ecr and cmp show permit recovers with ecrecover and compares the result with the owner argument. live: a valid signature by a throwaway owner passes at the block. junk and stubrev: the same bad signature reverts with and without ERC-1271-answering code at the owner. approve: the owner's direct call works. supply: total supply is nonzero.

### Checks

- Header facts: this address alone, at block 26,438,999; 83 addresses run this code.
- Ruled out: An ERC-1271 branch for owners with code: stubrev reverts like junk when the owner answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
