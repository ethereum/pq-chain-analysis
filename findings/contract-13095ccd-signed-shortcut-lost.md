---
id: contract-13095ccd-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Permit asks only the ECDSA signer while approve still works: a migration notice.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd'
  code: bytecode
  code_url: https://etherscan.io/address/0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set allowances with approve instead of permit before moving the account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply is above 0
  for:
  - justification
  - what
- id: has-permit
  selector: '0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit selector
  for:
  - evidence-1
- id: permit-ok
  call: '0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd'
  says: a valid ECDSA signature by the owner is accepted by permit
  data: '0xd505accf000000000000000000000000164e9027fb2f16891c99b753b3f385cda59da2a200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b948f213048a622a14651010e06a345ac52eb2ef20806067d82bb42599170f1ff48422f91aafb87873cde3a292e3235db430577f41ffef3c72147828bb74a70e4'
  is: 0x
  for:
  - justification
  - what
- id: bad-plain
  call: '0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x164E9027fB2f16891C99b753b3f385CdA59Da2a2'
  - '0x1111111111111111111111111111111111111111'
  - '5'
  - '99999999999'
  - '27'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x4b800e46'
  says: a bad signature reverts
  for:
  - justification
  - what
- id: bad-stub
  call: '0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x164E9027fB2f16891C99b753b3f385CdA59Da2a2'
  - '0x1111111111111111111111111111111111111111'
  - '5'
  - '99999999999'
  - '27'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0x164e9027fb2f16891c99b753b3f385cda59da2a2':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: the same bad signature reverts the same when the owner has code answering the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '5'
  from: '0x164E9027fB2f16891C99b753b3f385CdA59Da2a2'
  is: 'true'
  says: the holder's own approve works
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
- who: r-0x13095ccd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit is ECDSA-only, a
    valid signature passes and a stub at the owner changes nothing, approve works; live (supply above 0); refuter
    agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts a valid ECDSA signature at supply>0 (live), bad-stub reverts like bad-plain with an ERC-1271 stub, no1271 absent, approve-ok works: every claim is read."
  claims: "8d01b159aec5c8e208dd383df3e269519c019746ef4f4bb31f5e25cb1b50ca2d"
related: []
---

## What happens

Permit sets a spender's allowance from the owner's ECDSA signature; total supply is above 0 and a valid signature is accepted. An owner with ERC-1271 code is not asked: a bad signature reverts the same either way. approve from the holder still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x13095ccd2001ab44e1ebae4ea5ec832461f06ccd#code) has the permit selector and no ERC-1271 selector.

## Reviewer notes

### Mechanism

has-permit: the permit selector is in the code. permit-ok accepts a valid signature at supply above 0 (supply). bad-plain and bad-stub revert alike with and without an ERC-1271 answering stub at the owner; no1271: that selector is absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271 shows the selector absent and bad-stub shows the stub does not rescue a bad signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
