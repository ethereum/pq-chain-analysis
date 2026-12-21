---
id: contract-52afcbf6-signed-shortcut-lost
format: 2
title: Squeek Chain signed approvals stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the signed approval; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  code: bytecode
  code_url: https://etherscan.io/address/0x52afcbf6f130d796266c449d094d4d1db628148b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3edf11ff94afff8e18a3fd1b876f4efa33343b8b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders to approve directly, not by signature, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  fn: name()(string)
  is: Squeek Chain
  says: the token's name
  for:
  - what
- id: supply
  call: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  fn: totalSupply()(uint256)
  is: '210000000000000000000000000'
  says: the supply is not zero, so the token has holders
  for:
  - what
- id: valid
  call: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0xf8fc6652b45231fc8f379c193dc3e9bf870b751d4322bb01d34a8ffcb9575ddd'
  - '0x1ab934401d1744db2634e023186f5bea70e5a0ed027bf9fcff88804c0a479582'
  says: a valid signature by the owner's key is accepted, so the signed approval runs
  is: ''
  for:
  - what
- id: today
  call: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0xf8fc6652b45231fc8f379c193dc3e9bf870b751d4322bb01d34a8ffcb9575ddd'
  - '0x1ab934401d1744db2634e023186f5bea70e5a0ed027bf9fcff88804c0a479582'
  says: the same signature is accepted with real code at the owner today, so only the recovered address is tested
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  for:
  - notes
- id: stubrefused
  call: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1563915e194d8cfba1943570603f7606a3115508'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0xf8fc6652b45231fc8f379c193dc3e9bf870b751d4322bb01d34a8ffcb9575ddd'
  - '0x1ab934401d1744db2634e023186f5bea70e5a0ed027bf9fcff88804c0a479582'
  says: a signature of another key is refused for an account whose code answers the ERC-1271 magic value
  reverts_with: '0x4b800e46'
  override:
    '0x1563915e194d8cfba1943570603f7606a3115508':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noerc1271
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature call
  selector: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  for:
  - evidence-1
  - justification
  - what
- id: expired
  call: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 1
  - 27
  - '0xf8fc6652b45231fc8f379c193dc3e9bf870b751d4322bb01d34a8ffcb9575ddd'
  - '0x1ab934401d1744db2634e023186f5bea70e5a0ed027bf9fcff88804c0a479582'
  says: an expired deadline is refused
  reverts_with: '0x62791302'
  for:
  - what
- id: approve
  call: '0x52afcbf6f130d796266c449d094d4d1db628148b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 1
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an account that holds code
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
- who: r-52afcbf6, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): Squeek Chain signed approvals stop for holders whose accounts
    take real code. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the
    magic value is refused; the holder''s direct call still works); path state as the card states it from the guards
    read: The signed approval runs today. Evidence: bytecode evidence (unverified code), a candidate. No reader
    corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only the owner's key: stubrefused reverts 0x4b800e46 for a code-holding stub, noerc1271 finds no isValidSignature, approve works from code, valid/expired show it is live."
  claims: "930be721c15a5e6b54a8b9d8ae5e1aae0fce5570256a923efff08c75058fd035"
related: []
---

## What happens

Squeek Chain accepts a signed approval when the signature recovers to the owner, and asks no signer with code through ERC-1271. A holder whose account takes real code loses the signed approval but can still call approve. The signed approval runs today.

## Evidence

- [Contract code](https://etherscan.io/address/0x52afcbf6f130d796266c449d094d4d1db628148b#code): a stub account that answers the ERC-1271 magic value is still refused as signer.

## Reviewer notes

### Mechanism

stubrefused: the same signature fails for an account holding a stub that answers the ERC-1271 magic value, with the invalid-signer error, so the recovered address is the only test. valid and today show the path runs for a signature of the owner, with or without code at it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: noerc1271 finds no isValidSignature call, stubrefused shows it is not used.
- Ruled out: direct path: approve works from an account holding code (approve).
- Ruled out: dormant or closed: valid passes, expired refuses an old deadline, supply is not zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
