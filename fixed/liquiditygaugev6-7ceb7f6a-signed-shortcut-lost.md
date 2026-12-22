---
id: liquiditygaugev6-7ceb7f6a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ecrecover only; the holder's own approve still works, so only the signed path
  is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the account instead of a signed permit once it takes real code; EIP-7702 delegations still
  recover.
evidence_level: source
checks:
- id: supply
  call: '0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: good
  call: '0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 4102444800
  - 28
  - '0xf021a6842db66f5c80daf861a7cce0c103c014bbad9b02f1e9553c740513cb16'
  - '0x04554a6f768242324ac4084ec0d8557685729cc51833bd8e53481595a9aeb281'
  is: true
  says: permit accepts a valid signature by a throwaway key
  for:
  - what
- id: badplain
  call: '0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x0000000000000000000000000000000000000001'
  - 2
  - 4102444800
  - 28
  - '0xf021a6842db66f5c80daf861a7cce0c103c014bbad9b02f1e9553c740513cb16'
  - '0x04554a6f768242324ac4084ec0d8557685729cc51833bd8e53481595a9aeb281'
  reverts: true
  says: the same signature with another value reverts
  for:
  - what
- id: badstub
  call: '0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x0000000000000000000000000000000000000001'
  - 2
  - 4102444800
  - 28
  - '0xf021a6842db66f5c80daf861a7cce0c103c014bbad9b02f1e9553c740513cb16'
  - '0x04554a6f768242324ac4084ec0d8557685729cc51833bd8e53481595a9aeb281'
  reverts: true
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: true
  says: approve from the holder succeeds
  for:
  - action
  - justification
  - what
- id: src
  source: '0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7ceb7f6a, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573), no isValidSignature call; badstub reverts, direct approve returns true; supply 0, killed false, good signature accepted."
  claims: "21299d2f5f1fae8c9f82bc811bb8de84a8f3c0b7e93638a12e8eb3f388b0116e"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner, and asks no ERC-1271 contract. A holder whose account takes real code can no longer permit, but approve from the holder still works. Total supply reads 0, the killed flag reads false and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x7ceb7f6afee266a1a39cde474c5fe8b34e7996ae#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

src shows permit compares ecrecover's result with the owner. badplain and badstub are the same call with a signature that does not match, with and without ERC-1271-answering code at the owner: both revert. good shows a matching signature is accepted. direct shows approve from the holder returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: badstub reverts like badplain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
