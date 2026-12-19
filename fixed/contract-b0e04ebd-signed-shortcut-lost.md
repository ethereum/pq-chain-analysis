---
id: contract-b0e04ebd-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0e04ebd34a12488df91447dd6d8239eec468888'
  code: bytecode
  code_url: https://etherscan.io/address/0xb0e04ebd34a12488df91447dd6d8239eec468888#code
  proxy_of: '0xd8e9f7891ee7cd7cab847af646b2918b673d3c3b'
  copies: 2
  family: 371ad5dd66f07cb1ccb324d75b4fe78a
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with the direct approve call, not a permit signature, before moving the holder's account
  to real code.
evidence_level: bytecode
checks:
- id: clone
  code: '0xb0e04ebd34a12488df91447dd6d8239eec468888'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, a minimal clone
  for:
  - evidence-1
- id: recov
  bytecode: '0xd8e9f7891ee7cd7cab847af646b2918b673d3c3b'
  has: 855afa158015
  says: the implementation has a staticcall recovery call pattern
  for:
  - what
- id: no1271
  bytecode: '0xd8e9f7891ee7cd7cab847af646b2918b673d3c3b'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permitok
  call: '0xb0e04ebd34a12488df91447dd6d8239eec468888'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 99999999999
  - 28
  - '0xb6c927cb24e5d48cfd9bb8e6394eca0b7a4a81489a33fd8042f50d6507416c0e'
  - '0x3ee04feb7c4b1b0036dcb8dc8c6687d37df812d271dd9989b83907d83cd39f62'
  is: ''
  says: a valid permit signature of a throwaway owner is accepted
  for:
  - evidence-1
  - justification
  - what
- id: badplain
  call: '0xb0e04ebd34a12488df91447dd6d8239eec468888'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 99999999999
  - 27
  - '0xabababababababababababababababababababababababababababababababab'
  - '0xabababababababababababababababababababababababababababababababab'
  reverts: true
  says: a bad signature reverts
  for:
  - what
- id: badstub
  call: '0xb0e04ebd34a12488df91447dd6d8239eec468888'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 99999999999
  - 27
  - '0xabababababababababababababababababababababababababababababababab'
  - '0xabababababababababababababababababababababababababababababababab'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature reverts with ERC-1271-answering code at the owner
  for:
  - what
- id: approvestub
  call: '0xb0e04ebd34a12488df91447dd6d8239eec468888'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the owner with ERC-1271-answering code calls approve directly and it returns true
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
- who: r-0xb0e04ebd, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permitok accepts a valid signature (path live); badplain vs badstub revert alike with ERC-1271 stub at owner; no1271 absent; approvestub returns true"
  claims: "e1f1736259a55ed0db731eb56742378ebfb6bd6b6cbab8724285cd6cd9d7ef9e"
related: []
---

## What happens

Permit accepts an ECDSA signature from the holder. A holder address with code that answers ERC-1271 is not asked; a bad signature still reverts. The holder's direct approve call works from that address.

## Evidence

- [The clone's page](https://etherscan.io/address/0xb0e04ebd34a12488df91447dd6d8239eec468888#code) runs code that accepts a valid permit signature and never asks ERC-1271.

## Reviewer notes

### Mechanism

clone: the address holds a minimal clone of the implementation. recov: the implementation has a recovery call pattern. permitok: a valid signature from a throwaway key is accepted. badplain and badstub: the same bad signature reverts alike with and without ERC-1271-answering code at the owner. no1271: the implementation has no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: approvestub: the direct approve call from the owner with ERC-1271-answering code returns true, so only the signed path is affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
