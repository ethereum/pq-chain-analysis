---
id: sibo-a51c19b3-signed-shortcut-lost
format: 2
title: Signed permit approvals stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost; holders whose accounts take real code can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa51c19b3ef27ecc11b6df8f34c83adabfdb4cc7a'
  name: SIBO
  code: verified
  code_url: https://etherscan.io/address/0x1878a8031eb6709c1a9609d6d65840d7908515b2#code
  proxy_of: '0x1878a8031eb6709c1a9609d6d65840d7908515b2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcce08f543a8e50742ce8a1a817b93c1a4bf2f8d2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve by calling approve, not by signing a permit.
evidence_level: onchain
checks:
- id: ecdsa
  source: '0x1878a8031eb6709c1a9609d6d65840d7908515b2'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x1878a8031eb6709c1a9609d6d65840d7908515b2'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: a recovered signer that is not the owner reverts
  for:
  - evidence-1
  - what
- id: approve
  call: '0xa51c19b3ef27ecc11b6df8f34c83adabfdb4cc7a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  from: '0xBb5700989F455e37Bb3Aa3aC2bc60f8fA0775Da9'
  is: 'true'
  says: a holder with no balance and no code can approve a spender by calling approve
  for:
  - action
  - justification
  - what
- id: valid
  call: '0xa51c19b3ef27ecc11b6df8f34c83adabfdb4cc7a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xBb5700989F455e37Bb3Aa3aC2bc60f8fA0775Da9'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x373bf2e5f1b61c8c5808e256a214b885401f958aa70895c1fe0377c0f31d03a9'
  - '0x05e8b4c8a1a6e365032f7bc0c4fc34bc1302be9a492996aab81e3a25d376fa9c'
  says: permit accepts a signature made by the owner's own key
  is: ''
  for:
  - what
- id: wrong
  call: '0xa51c19b3ef27ecc11b6df8f34c83adabfdb4cc7a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xBb5700989F455e37Bb3Aa3aC2bc60f8fA0775Da9'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xc7f32954ea5ccc3d0fa087191ef0dc8875829083939e7a75d1151e5b560c0649'
  - '0x08f34aef28ebedddf72d3f584f3a69d6ec7ed962461929492ee3eeaca7ac99f3'
  reverts_with: '0x4b800e460000000000000000000000007b657203c643ac3dd7fb18feadd595e515bc338b000000000000000000000000bb5700989f455e37bb3aa3ac2bc60f8fa0775da9'
  says: permit refuses a signature made by another key
  for:
  - what
- id: wrongstub
  call: '0xa51c19b3ef27ecc11b6df8f34c83adabfdb4cc7a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xBb5700989F455e37Bb3Aa3aC2bc60f8fA0775Da9'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xc7f32954ea5ccc3d0fa087191ef0dc8875829083939e7a75d1151e5b560c0649'
  - '0x08f34aef28ebedddf72d3f584f3a69d6ec7ed962461929492ee3eeaca7ac99f3'
  reverts_with: '0x4b800e460000000000000000000000007b657203c643ac3dd7fb18feadd595e515bc338b000000000000000000000000bb5700989f455e37bb3aa3ac2bc60f8fa0775da9'
  override:
    '0xbb5700989f455e37bb3aa3ac2bc60f8fa0775da9':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call, with the owner given code that answers the ERC-1271 magic value, refuses the same way
  for:
  - justification
  - what
- id: supply
  call: '0xa51c19b3ef27ecc11b6df8f34c83adabfdb4cc7a'
  fn: totalSupply()(uint256)
  is: '20000000'
  says: total supply is 20000000
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa51c19b3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless signer == owner (ERC20PermitUpgradeable.sol:64-65); wrongstub shows an ERC-1271-answering owner is refused the same; valid shows path live."
  claims: "f4354195f0b03fd099e0e5197a580780d61325276d07c5b03864a2c5a97a8f75"
related: []
---

## What happens

A holder sets an allowance by calling approve, or by signing a permit that anyone submits. Permit accepts only a signature that recovers to the owner with ECDSA; an owner with code that answers ERC-1271 is not asked. A holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0x1878a8031eb6709c1a9609d6d65840d7908515b2#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

ecdsa and cmp: permit recovers with ECDSA and compares with the owner. valid: a signature by the owner's key is accepted. wrong and wrongstub: a signature by another key is refused identically with and without ERC-1271-answering code at the owner. approve: the direct path works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: wrong and wrongstub show the owner's code is not asked.
- Ruled out: Dormancy: valid shows a signature is accepted at the block; supply shows a non-zero total supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
