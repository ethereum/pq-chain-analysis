---
id: contract-7c3b9b1b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit; its own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c3b9b1be3e572b2adebb09a53046f840128348e'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c3b9b1be3e572b2adebb09a53046f840128348e#code
  copies: 6
  family: b47c477c3e312b1945568732369434f1
  upgradeable: 'no'
  admin: '0x694c6f3c223619c762822a3983d7ff1a0633e30a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve from the holder's own account before moving that account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x7c3b9b1be3e572b2adebb09a53046f840128348e'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: total supply is 1e24
  for:
  - what
- id: valid
  call: '0x7c3b9b1be3e572b2adebb09a53046f840128348e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xd5d382577b12128bebf5d056a682e7e5beceddd2db892ff3df93b1e3498e3b4a'
  - '0x5b1a62fd2fdd9629579612214781f635fa0cafe2bc11fd588f139b397e7c0d6d'
  is: 0x
  says: a valid signature by the owner key is accepted
  for:
  - justification
  - what
- id: badplain
  call: '0x7c3b9b1be3e572b2adebb09a53046f840128348e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xd5d382577b12128bebf5d056a682e7e5beceddd2db892ff3df93b1e3498e3b4a'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts_with: '0x4b800e46000000000000000000000000b4ae22a11801460b93da5943a7dc03118c47e62e000000000000000000000000eb4665750b1382df4aebf49e04b429aaac4d9929'
  says: a bad signature reverts for the owner key
  for:
  - notes
- id: badstub
  call: '0x7c3b9b1be3e572b2adebb09a53046f840128348e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xd5d382577b12128bebf5d056a682e7e5beceddd2db892ff3df93b1e3498e3b4a'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  override:
    '0xeb4665750b1382df4aebf49e04b429aaac4d9929':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000b4ae22a11801460b93da5943a7dc03118c47e62e000000000000000000000000eb4665750b1382df4aebf49e04b429aaac4d9929'
  says: the same bad signature reverts the same way when the owner has code answering the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approvestub
  call: '0x7c3b9b1be3e572b2adebb09a53046f840128348e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  from: '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  override:
    '0xeb4665750b1382df4aebf49e04b429aaac4d9929':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: an owner with that code can still call approve itself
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
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code). The first refuter was unsure
    because the sampled owner carries an EIP-7702 delegation; the author dropped the words ''without code'' from
    the card and resubmitted.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts a valid owner signature (valid), reverts a bad one with and without an ERC-1271 stub owner (badplain, badstub), and approve from that owner works (approvestub); all re-run ok."
  claims: "90286bb573026c2db756ce3ea57da651309193810bd236168cdcb768509f213b"
related: []
---

## What happens

Total supply is 1e24 and a valid permit signature from the owner key is accepted. An owner with code answering ERC-1271 does not make a bad signature pass; approve from that owner still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x7c3b9b1be3e572b2adebb09a53046f840128348e#code) is unverified; the calls show permit refuses a bad signature even when the owner has code that answers ERC-1271.

## Reviewer notes

### Mechanism

valid: a signature by the owner key is accepted. badplain and badstub: a bad signature reverts the same way with and without code at the owner that answers the ERC-1271 magic value, so the permit shows no ERC-1271 branch. approvestub: approve from that owner with code succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: real path closed by another guard: valid accepts a signature at the block, with supply read in supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
