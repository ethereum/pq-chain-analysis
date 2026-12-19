---
id: contract-899553d3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder's own approve call still works, so only the signed route is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51'
  code: bytecode
  code_url: https://etherscan.io/address/0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55164ff282b776dd267be1f8470eca552035ec1c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve themselves instead of signing a permit once their account takes real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51'
  fn: totalSupply()(uint256)
  is: '7217749953269959'
  says: total supply reads 7217749953269959
  for:
  - what
- id: valid
  call: '0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x618bDAfcC70Aafe03BaA7CCAaC72E301589e64C7'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '99999999999'
  - '28'
  - '0x7b9efe5a60d1e55dc7249f1c07330ef7e2edaa56afe120e40db805d655479a2a'
  - '0x6fb67852a709dded821b5d82a1b0c1a714326883dc7a9631f4f03e2e20919f38'
  is: ''
  says: a permit signed by the owner's key is accepted
  for:
  - justification
  - what
- id: badstub
  call: '0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x618bDAfcC70Aafe03BaA7CCAaC72E301589e64C7'
  - '0x00000000000000000000000000000000000000aa'
  - '2'
  - '99999999999'
  - '28'
  - '0x7b9efe5a60d1e55dc7249f1c07330ef7e2edaa56afe120e40db805d655479a2a'
  - '0x6fb67852a709dded821b5d82a1b0c1a714326883dc7a9631f4f03e2e20919f38'
  override:
    '0x618bdafcc70aafe03baa7ccaac72e301589e64c7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e4600000000000000000000000032282ec7a7fab0a8e944342521260d5ddc5579c7000000000000000000000000618bdafcc70aafe03baa7ccaac72e301589e64c7'
  says: a permit with a wrong signature reverts even when the owner holds code that returns the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: badreal
  call: '0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x618bDAfcC70Aafe03BaA7CCAaC72E301589e64C7'
  - '0x00000000000000000000000000000000000000aa'
  - '2'
  - '99999999999'
  - '28'
  - '0x7b9efe5a60d1e55dc7249f1c07330ef7e2edaa56afe120e40db805d655479a2a'
  - '0x6fb67852a709dded821b5d82a1b0c1a714326883dc7a9631f4f03e2e20919f38'
  reverts_with: '0x4b800e4600000000000000000000000032282ec7a7fab0a8e944342521260d5ddc5579c7000000000000000000000000618bdafcc70aafe03baa7ccaac72e301589e64c7'
  says: the same permit with the owner holding no code reverts the same way
  for:
  - what
- id: no1271
  selector: '0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - evidence-1
  - what
- id: approve
  call: '0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x618bDAfcC70Aafe03BaA7CCAaC72E301589e64C7'
  override:
    '0x618bdafcc70aafe03baa7ccaac72e301589e64c7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve called by an owner that holds code succeeds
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
- who: r-0x899553d3, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: valid permit accepted at the block (live), badstub reverts with ERC-1271 stub like badreal, no1271 absent, approve from an owner with code succeeds; each sentence is backed."
  claims: "1f13de1b2fb9947220f6fdd60d1d235dbb68f9d17d7c1769a0014b640a52da13"
related: []
---

## What happens

Total supply reads 7217749953269959 and a valid permit signature is accepted. It accepts ECDSA signatures only: an owner with code that answers ERC-1271 is not asked. Under EIP-8151 a holder whose account takes real code loses permit; its own approve still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x899553d389cde1b0cb2a2ed0b3d4360f5994ca51#code) has no ERC-1271 selector, and a permit for an owner holding code that answers ERC-1271 still reverts.

## Reviewer notes

### Mechanism

valid shows a permit signed by a throwaway key is accepted; badstub and badreal show a wrong signature reverts the same way with or without an owner that holds code answering the ERC-1271 magic value; no1271 shows the ERC-1271 selector is absent from the code; approve shows the holder's own call works from an owner that holds code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub reverts like badreal and no1271 finds no selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
