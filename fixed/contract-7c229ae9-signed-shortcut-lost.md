---
id: contract-7c229ae9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder who moves to real code loses permit; a direct approve still works, so it is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c229ae92b420dfbc599806ea951356ff0ed87c4'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c229ae92b420dfbc599806ea951356ff0ed87c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbb34e77dcbe778dc78cf5be4feb8deba559e151'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x7c229ae92b420dfbc599806ea951356ff0ed87c4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit selector
  for:
  - justification
  - what
- id: supply
  call: '0x7c229ae92b420dfbc599806ea951356ff0ed87c4'
  fn: totalSupply()(uint256)
  is: '50001300000000000000000'
  says: total supply
  for:
  - what
- id: valid
  call: '0x7c229ae92b420dfbc599806ea951356ff0ed87c4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 28
  - '0x5285ef7921908d5477b006560b647f604a4a2f68a38e7fbaee1abc4bfd3dac4f'
  - '0x4a141b8ca1fecdcf4f23e0649de09b99000283b50370c19b4d70c5e9d091fae6'
  is: ''
  says: a permit signed by the owner's key executes
  for:
  - what
- id: badplain
  call: '0x7c229ae92b420dfbc599806ea951356ff0ed87c4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 28
  - '0x5285ef7921908d5477b006560b647f604a4a2f68a38e7fbaee1abc4bfd3dac4f'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts: true
  says: the same call with a bad signature reverts
  for:
  - evidence-1
  - what
- id: bad1271
  call: '0x7c229ae92b420dfbc599806ea951356ff0ed87c4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 28
  - '0x5285ef7921908d5477b006560b647f604a4a2f68a38e7fbaee1abc4bfd3dac4f'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with the owner's code answering the ERC-1271 magic value, the bad signature still reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x7c229ae92b420dfbc599806ea951356ff0ed87c4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve from the holder succeeds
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
- who: r-0x7c229ae9, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: valid permit executes at the block with supply 50001300000000000000000 (live); a bad signature reverts with and without an ERC-1271-answering owner; direct approve succeeds"
  claims: "b22d6dd4ba91b0642f042c5253e8309d8e78bdc31696ba41910eab3be737fc04"
related: []
---

## What happens

The token accepts permit signatures; a valid one executes and total supply reads 50001300000000000000000. An owner that answers ERC-1271 with a bad signature is still refused, so a holder whose account takes real code loses permit. The holder can still call approve directly.

## Evidence

- [Contract code](https://etherscan.io/address/0x7c229ae92b420dfbc599806ea951356ff0ed87c4#code): a bad permit reverts the same with or without an ERC-1271 answering owner.

## Reviewer notes

### Mechanism

valid executes a permit signed by a throwaway key; bad1271 and badplain run the same bad signature with and without ERC-1271-answering code at the owner and both revert, so there is no ERC-1271 branch; approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: bad1271 reverts the same as badplain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
