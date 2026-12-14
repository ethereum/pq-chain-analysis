---
id: contract-8c175743-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c1757433897c63d8d07b31775f8fc15f91dc7d7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe866933716e29d229680bf0c068326af527c4af8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve instead of a permit signature before moving the account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  fn: name()(string)
  is: Pepe
  says: the token's name() returns Pepe
  for:
  - evidence-1
  - what
- id: supply
  call: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply is 1e27, so tokens exist
  for:
  - what
- id: no1271
  selector: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: live
  call: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001c315dc3029676afe8584150ca16776179188e9a6841ac9d39f710cb269afdd90129c026f42d80a0d33fee2cda4ec6b503ad2f9bd177c303a679a900e4048fced2'
  is: 0x
  says: a permit signed by the owner key is accepted at this block
  for:
  - justification
  - what
- id: wrong
  call: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001c315dc3029676afe8584150ca16776179188e9a6841ac9d39f710cb269afdd90129c026f42d80a0d33fee2cda4ec6b503ad2f9bd177c303a679a900e4048fced2'
  reverts: true
  says: the same signature naming another owner is refused
  for:
  - notes
- id: garb
  call: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a permit with a bad signature for an owner address reverts
  for:
  - what
- id: garbstub
  call: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xf645eedf'
  says: the same permit reverts the same way when the owner has code that answers the ERC-1271 magic value, so the
    owner is never asked
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x8c1757433897c63d8d07b31775f8fc15f91dc7d7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve succeeds from an owner whose account has code that answers ERC-1271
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
- who: r-0x8c175743, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the tested signature is 65 zero bytes, not an empty one; justification: its live check
    says the key holds no code, but 0x19e7 carries an EIP-7702 delegation at the block (the card was edited after
    this answer)'
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.
    The first refuter disagreed on wording (a sampled owner carries an EIP-7702 delegation; the tested signature
    is 65 zero bytes); the author corrected the card and resubmitted.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: name() returned Pepe, totalSupply 1e27, live permit accepted, garbstub reverts like garb with ERC-1271 stub at owner, approve works from it; no isValidSignature selector."
  claims: "a4dbd5ac98c9e35c7af835e63e5195079915e3f0cb8833ae880a2e37b0369de4"
related: []
---

## What happens

The token called Pepe accepts a permit signed by the owner's ECDSA key; total supply is 1e27. It never asks an owner that has code: with ERC-1271 code at the owner, a bad signature still reverts. A holder whose account takes real code loses permit; approve still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x8c1757433897c63d8d07b31775f8fc15f91dc7d7#code) on Etherscan.

## Reviewer notes

### Mechanism

live accepts a valid owner signature; wrong refuses another owner; garb and garbstub revert identically with and without ERC-1271 code at the owner; direct shows approve works from such an owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: garbstub reverts like garb, and no1271 finds no isValidSignature selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
