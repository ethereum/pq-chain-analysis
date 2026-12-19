---
id: contract-9fc50fb7-signed-shortcut-lost
format: 2
title: HeyPerps permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses signed approvals; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9fc50fb79a86e067cf0ba76281814d62f5a0726a'
  code: bytecode
  code_url: https://etherscan.io/address/0x9fc50fb79a86e067cf0ba76281814d62f5a0726a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x9fc50fb79a86e067cf0ba76281814d62f5a0726a'
  fn: name()(string)
  is: HeyPerps
  says: the contract names itself HeyPerps
  for:
  - what
- id: selpermit
  selector: '0x9fc50fb79a86e067cf0ba76281814d62f5a0726a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: no1271
  selector: '0x9fc50fb79a86e067cf0ba76281814d62f5a0726a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - justification
  - what
- id: permitok
  call: '0x9fc50fb79a86e067cf0ba76281814d62f5a0726a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xaaef377bfed525a96c5fba118094f8c77626d50b6dfab83c123523b8d4dea356'
  - '0x262b1c9881873770434faee410eca924649d62e2c87918f1230d71425a134c33'
  is: []
  says: a valid signature by the owner key passes permit
  for:
  - evidence-1
  - justification
  - what
- id: approvestub
  call: '0x9fc50fb79a86e067cf0ba76281814d62f5a0726a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0x3333333333333333333333333333333333333333'
  is: true
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  says: an account with code can still call approve itself
  for:
  - action
  - justification
  - what
- id: nocode
  call: '0x9fc50fb79a86e067cf0ba76281814d62f5a0726a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xaaef377bfed525a96c5fba118094f8c77626d50b6dfab83c123523b8d4dea356'
  - '0x262b1c9881873770434faee410eca924649d62e2c87918f1230d71425a134c33'
  says: a permit whose signature is not the named owner's is refused by the recovered-signer check
  reverts_with: invalid
  for:
  - evidence-1
  - justification
  - what
- id: withcode
  call: '0x9fc50fb79a86e067cf0ba76281814d62f5a0726a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xaaef377bfed525a96c5fba118094f8c77626d50b6dfab83c123523b8d4dea356'
  - '0x262b1c9881873770434faee410eca924649d62e2c87918f1230d71425a134c33'
  says: the same call is refused with the same error when the named owner's account has code that answers the ERC-1271
    magic value
  reverts_with: invalid
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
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
- who: r-9fc50fb7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): unverified token whose permit recovers with ECDSA only: a differential
    with identical calls (another key''s signature for an owner address) is refused with the token''s own error
    whether or not the named owner''s account has code answering the ERC-1271 magic value; no isValidSignature selector;
    approve stays open to an account with code; the permit path is live (a valid signature passes). Evidence: bytecode
    (unverified code), a candidate. Reader corrections after three reviewer rejections (unproven): the first stub
    differential changed both owner and code, so it was rebuilt with identical calls; the precompile byte pattern
    was dropped; the refuter agreed on the draft before those edits, with no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok passes a valid ECDSA signature; nocode and withcode refuse a wrong signer identically with ERC-1271 code at the owner; no1271 absent; approvestub shows a direct approve works."
  claims: "a9685269763a7a9be21e1406465c9816233639058ca0ef10c2e682f9b824246c"
related: []
---

## What happens

HeyPerps lets a holder approve a spender with an ECDSA-signed permit or a direct approve. The signed path is live: a valid signature passes. Another key's signature is refused the same way with or without ERC-1271 code at the owner. A holder whose account takes real code loses the signed path only.

## Evidence

- [Contract code](https://etherscan.io/address/0x9fc50fb79a86e067cf0ba76281814d62f5a0726a#code): permit accepts a valid signature, and refuses another key's signature with the same error whether or not the named owner has code.

## Reviewer notes

### Mechanism

permitok: a valid signature passes. nocode and withcode: the same wrong-signer call reverts with the same error with and without ERC-1271-answering code at the named owner. no1271: the ERC-1271 selector is absent. approvestub: a direct approve from that account works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second ERC-1271 path: no1271 shows the selector absent; withcode shows the same refusal with ERC-1271-answering code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
