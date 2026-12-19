---
id: contract-a7e4b074-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose the signed permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831'
  code: bytecode
  code_url: https://etherscan.io/address/0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct approve call before moving the account to real code.
evidence_level: bytecode
checks:
- id: live
  call: '0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831'
  data: '0xd505accf000000000000000000000000e37f69cc61e13d7c80bcc81c57c444e062a32f8100000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001bb9d6b6534d14b1456db1b9c60839d6ae9c84d3d13c1ee2e7f7519a032938a72b1089072b463f6874c802479ad7fa6c69f1343ae401ab48bd965d051270212112'
  is: ''
  says: a permit signed by the owner's own key is accepted when the owner holds no code
  for:
  - justification
  - what
- id: stubok
  call: '0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831'
  data: '0xd505accf000000000000000000000000e37f69cc61e13d7c80bcc81c57c444e062a32f8100000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001bb9d6b6534d14b1456db1b9c60839d6ae9c84d3d13c1ee2e7f7519a032938a72b1089072b463f6874c802479ad7fa6c69f1343ae401ab48bd965d051270212112'
  is: ''
  override:
    '0xe37f69cc61e13d7c80bcc81c57c444e062a32f81':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same valid permit is accepted when the owner address holds the stub code
  for:
  - notes
- id: bad
  call: '0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831'
  data: '0xd505accf000000000000000000000000e37f69cc61e13d7c80bcc81c57c444e062a32f8100000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b87d040491d502a8b0c6723179a8f24aec403c72d43666668ac1a22c9fcbc354546a482008c1b4b0650b455daad08cd68449eaa3335dd44cc09140a625bbbecd8'
  reverts: true
  says: a permit signed by another key is refused when the owner holds no code
  for:
  - what
- id: badstub
  call: '0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831'
  data: '0xd505accf000000000000000000000000e37f69cc61e13d7c80bcc81c57c444e062a32f8100000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b87d040491d502a8b0c6723179a8f24aec403c72d43666668ac1a22c9fcbc354546a482008c1b4b0650b455daad08cd68449eaa3335dd44cc09140a625bbbecd8'
  reverts: true
  override:
    '0xe37f69cc61e13d7c80bcc81c57c444e062a32f81':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit signed by another key is still refused when the owner address holds the stub code that answers
    the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0xe37f69cc61e13d7c80bcc81c57c444e062a32f81'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0xe37f69cc61e13d7c80bcc81c57c444e062a32f81':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code at the owner address returns a 32-byte word that starts with the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: direct
  call: '0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000005'
  from: '0xe37f69cc61e13d7c80bcc81c57c444e062a32f81'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner approves a spender by a direct call and the call returns success
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831'
  fn: totalSupply()(uint256)
  is: 2010000000
  says: total supply reads 2010000000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa7e4b074, the row's refuter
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
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: live/stubok/bad/badstub/no1271/direct/supply read word for word: owner-signed permit accepted, other key refused with and without ERC-1271 stub, direct approve works, supply 2010000000."
  claims: "beaf8c72d41394aadc67c00ee5059d6ca91d282f00a1e9cdee411c76df36b10d"
related: []
---

## What happens

A permit signed with the owner's key is accepted by this token, and a signature from another key is refused even when the owner address holds code that answers ERC-1271. An owner can also approve by a direct call. Total supply reads 2010000000.

## Evidence

- [Contract code](https://etherscan.io/address/0xa7e4b074ab2e8cbafbf09b760dc1496f7e11a831#code) refuses a permit that another key signed, even with ERC-1271 code at the owner.

## Reviewer notes

### Mechanism

live: a valid owner-signed permit is accepted; bad vs badstub: the other key's permit is refused with and without stub code at the owner, so no ERC-1271 answer is used; no1271: the selector is absent; direct: approve works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: badstub shows the stub's answer is not used, no1271 shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
