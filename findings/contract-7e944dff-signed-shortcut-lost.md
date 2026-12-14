---
id: contract-7e944dff-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses the signed path; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  code: bytecode
  code_url: https://etherscan.io/address/0x7e944dff0d18038f02d8fed5cce5b326566538b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by calling the token directly, before moving the account to real code; an EIP-7702 delegation is
  not affected.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: selapp
  selector: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  fn: approve(address,uint256)
  says: the code has the approve function
  for:
  - notes
- id: supply
  call: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply reads 1000000000000000000000000000
  for:
  - what
- id: good
  call: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  data: '0xd505accf000000000000000000000000ff6e169811c5b845e8fdd839489320a2e58402110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b869245933d0affd73c7fbb9798c2ebb04c8fb5180772d918eba3514f04cb5c463a29780364c4c5da9e30c66dd32d8ffc6190d14b04eb51f84e22490edf2424dc'
  says: a permit signed by the owner's own key is accepted
  is: 0x
  for:
  - what
- id: goodstub
  call: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  data: '0xd505accf000000000000000000000000ff6e169811c5b845e8fdd839489320a2e58402110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b869245933d0affd73c7fbb9798c2ebb04c8fb5180772d918eba3514f04cb5c463a29780364c4c5da9e30c66dd32d8ffc6190d14b04eb51f84e22490edf2424dc'
  says: the owner's own signature is accepted when the owner address holds code that answers ERC-1271
  override:
    '0xff6e169811c5b845e8fdd839489320a2e5840211':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  for:
  - evidence-1
- id: bad
  call: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  data: '0xd505accf000000000000000000000000ff6e169811c5b845e8fdd839489320a2e58402110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b5b19966c316d1b0a76282de103589205e00472920f99dd2e3c9b5a1236fcbe211139cb1751e22c0f3f37be9b6c835f090682681fa60cc0382f05de985e60c4db'
  says: a permit signed by another key is refused
  reverts_with: '0x4b800e46'
  for:
  - what
- id: badstub
  call: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  data: '0xd505accf000000000000000000000000ff6e169811c5b845e8fdd839489320a2e58402110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b5b19966c316d1b0a76282de103589205e00472920f99dd2e3c9b5a1236fcbe211139cb1751e22c0f3f37be9b6c835f090682681fa60cc0382f05de985e60c4db'
  says: another key's signature is still refused when the owner address holds code that answers ERC-1271
  override:
    '0xff6e169811c5b845e8fdd839489320a2e5840211':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x7e944dff0d18038f02d8fed5cce5b326566538b4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0xff6e169811c5b845e8fdd839489320a2e5840211'
  override:
    '0xff6e169811c5b845e8fdd839489320a2e5840211':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: an owner address that holds code can still approve by calling directly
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
- who: r-0x7e944dff, the row's refuter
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
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: good/goodstub accept the owner's permit, bad/badstub revert for another key with an ERC-1271 stub at the owner, direct approve returns true; supply read."
  claims: "72d10e40f03b3c5cf1152519c9e4d0428d5eddd4859525368833b8d7cb89888d"
related: []
---

## What happens

The token accepts a permit signed by the owner's key; total supply is 1000000000000000000000000000. It refuses another key's signature even when the owner address holds code that answers ERC-1271, so it never asks the owner. A direct approve from such an owner still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x7e944dff0d18038f02d8fed5cce5b326566538b4#code) accepts a valid permit and refuses a foreign signature when the owner holds code.

## Reviewer notes

### Mechanism

good and goodstub: the owner's own signature passes with or without code at the owner. bad and badstub: another key's signature is refused in both, so one changed variable (code at the owner) changes nothing. direct: approve from that owner works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: badstub shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
