---
id: contract-69e0ae2d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code can no longer use permit; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75'
  code: bytecode
  code_url: https://etherscan.io/address/0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: bytecode
checks:
- id: live
  call: '0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75'
  says: a valid signature from the owner's key is accepted by permit
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b2f015e3de1b6d214c30010a672ff4b74d4383a48486fae303e51827de1c72fbb4bc93f917dce368247ec68f0c500e8c1d42354679880b874764804b14e3c3341'
  is: 0x
  for:
  - action
  - justification
  - what
- id: nostubbad
  call: '0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000abc'
  - '5'
  - '99999999999'
  - '27'
  - '0x2f015e3de1b6d214c30010a672ff4b74d4383a48486fae303e51827de1c72fbb'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x4b800e46000000000000000000000000512d96dae78570c6177ffa9e08631a9164a4c43700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: a bad signature is refused for an owner without code
  for:
  - what
- id: stubbad
  call: '0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000abc'
  - '5'
  - '99999999999'
  - '27'
  - '0x2f015e3de1b6d214c30010a672ff4b74d4383a48486fae303e51827de1c72fbb'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000512d96dae78570c6177ffa9e08631a9164a4c43700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: the same bad signature is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - '5'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the direct approve call works from an account with that code
  for:
  - action
  - justification
  - what
- id: selpermit
  selector: '0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
- id: selapprove
  selector: '0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75'
  fn: approve(address,uint256)
  says: the code has the approve function
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x69e0ae2d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: live permit accepted (0x); same bad-signature revert 0x4b800e46 with and without ERC-1271 stub on the owner; approve from the stubbed account returns true; selectors 0xd505accf and 0x095ea7b3 present."
  claims: "fd3ad3fc58a5de588b2d07de8359a2b3c212697d3fa1d8d04617182a3606cace"
related: []
---

## What happens

This token accepts a permit signed by the owner's key; a valid one is accepted at the block. A bad signature is refused even when the owner's code answers ERC-1271, so there is no ERC-1271 branch. Holders whose accounts take real code lose permit under EIP-8151; approve still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x69e0ae2d4ef2ba30d8047886df51a97c3a5eed75#code) is unverified; permit and approve selectors are in its bytecode.

## Reviewer notes

### Mechanism

Check live: a valid owner signature runs permit without reverting. Check nostubbad vs stubbad: the same call with an invalid signature reverts with the same data whether or not the owner has code answering the ERC-1271 magic value, so no ERC-1271 branch is asked. Check approve: the direct call works from an account with that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stubbad shows the refused signature stays refused when the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
