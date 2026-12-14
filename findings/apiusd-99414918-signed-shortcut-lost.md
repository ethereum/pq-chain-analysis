---
id: apiusd-99414918-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve from the account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x994149189a99d76e816862913c7a8bf3546c6715'
  name: APIUSD
  code: verified
  code_url: https://etherscan.io/address/0x994149189a99d76e816862913c7a8bf3546c6715#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaff58640036e6c343e772d6b268c00faa9265fc1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly from the account instead of signing a permit once it takes real code.
evidence_level: source
checks:
- id: name
  source: '0x994149189a99d76e816862913c7a8bf3546c6715'
  file: src/APIUSD.sol
  line: 16
  has: contract APIUSD is ERC20
  says: the contract is named APIUSD
  for:
  - name
- id: recover
  source: '0x994149189a99d76e816862913c7a8bf3546c6715'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 62
  has: ECDSA.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x994149189a99d76e816862913c7a8bf3546c6715'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: good
  call: '0x994149189a99d76e816862913c7a8bf3546c6715'
  data: '0xd505accf000000000000000000000000fc918f8b35f07ef61f53dd5a097a9fcab7c5dede000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b2f1703f6f84b01bfaa02fa6c231a4d2a525a9211595ee896657e0ef0755c3ec3113f2361e0c31dd555220d671230ae8f66ebde0571c6b5ff44636f1ca58ad2ec'
  is: 0x
  says: permit with a valid signature by the owner's key succeeds
  for:
  - what
- id: bad
  call: '0x994149189a99d76e816862913c7a8bf3546c6715'
  data: '0xd505accf000000000000000000000000fc918f8b35f07ef61f53dd5a097a9fcab7c5dede000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001c04f4709226622976e09ffef4c26edf580416014d599b2f0713d3ed8c46e30c64196c9c787c2e955901cd1cb0c296c644c674c641c92cbd9e3345ef660109aed8'
  reverts_with: '0x4b800e46'
  says: permit with a signature by another key reverts with the invalid-signer error
  for:
  - justification
  - what
- id: badstub
  call: '0x994149189a99d76e816862913c7a8bf3546c6715'
  data: '0xd505accf000000000000000000000000fc918f8b35f07ef61f53dd5a097a9fcab7c5dede000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001c04f4709226622976e09ffef4c26edf580416014d599b2f0713d3ed8c46e30c64196c9c787c2e955901cd1cb0c296c644c674c641c92cbd9e3345ef660109aed8'
  override:
    '0xfc918f8b35f07ef61f53dd5a097a9fcab7c5dede':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: the same call with code answering the ERC-1271 magic value at the owner reverts the same way
  for:
  - justification
  - what
- id: approve
  call: '0x994149189a99d76e816862913c7a8bf3546c6715'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0xfc918f8b35f07ef61f53dd5a097a9fcab7c5dede'
  override:
    '0xfc918f8b35f07ef61f53dd5a097a9fcab7c5dede':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve from an owner address that holds code returns true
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
- who: r-0x99414918, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA only (ERC20Permit.sol:59-62); badstub reverts like bad; approve from code owner returns true; supply 0 and valid permit accepted state the path is live"
  claims: "5106f34077293406c87fa5cea942073b0c2fa3fead0ecde64dce13da0f229682"
related: []
---

## What happens

The permit accepts only a signature that recovers to the owner with ECDSA; ERC-1271 is not asked. Approve works directly from an owner address that holds code. Total supply is 0, and a valid permit signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x994149189a99d76e816862913c7a8bf3546c6715#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

recover: permit recovers the signer with ECDSA and compares it with the owner. good: a valid signature is accepted. bad and badstub: a signature by another key is refused identically with and without ERC-1271-answering code at the owner. approve: direct approve from the owner address with that code returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub shows the same refusal as bad with code answering the magic value at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
