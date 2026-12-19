---
id: contract-a426e678-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder's signed permit stops working once the account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  code: bytecode
  code_url: https://etherscan.io/address/0xa426e678e9a6cd35f45de49e8ef1024ea134210b#code
  proxy_of: '0xf8b2a65f0b2ed47c24b6597c3f0005136423e628'
  copies: 2
  family: 2cf028e989ebe92ac56d1b4af5ef17c7
  upgradeable: 'yes'
  admin: '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit before moving the account to real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  fn: name()(string)
  says: the token's name() returns CapyFi
  is: CapyFi
  for:
  - notes
- id: supply
  call: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  fn: totalSupply()(uint256)
  says: total supply is 1e26, so holders exist
  is: '100000000000000000000000000'
  for:
  - evidence-1
  - what
- id: paused
  call: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  fn: paused()(bool)
  says: paused() reads false
  is: false
  for:
  - evidence-1
  - what
- id: permitok
  call: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c4ae0c97f20349fb999ea94ab21bc5194106c030a7d523a01ebf5b965ec5d09852d16c0db5d115129bb228e9b3fea00c180c4a8c87a1ee4706770659afccbcb94'
  says: a permit signed by a throwaway key for its own address is accepted with no code at that address
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- id: permitokstub
  call: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c4ae0c97f20349fb999ea94ab21bc5194106c030a7d523a01ebf5b965ec5d09852d16c0db5d115129bb228e9b3fea00c180c4a8c87a1ee4706770659afccbcb94'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit is accepted when that address holds a stub that answers the ERC-1271 magic value, so today's
    recovery does not look at code
  is: 0x
  for:
  - notes
- id: permitbad
  call: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b1dd5cedbba09db2b5e32edab102fea3c5c0951a36d1b0a98c8e07630ae6d931601ad2c4ad82943d59768dbe9281935c5d6237e7f994b1e8ba8fdbc75bd0890af'
  reverts_with: '0x4b800e46'
  says: a permit for that owner signed by a different key reverts with no code at the owner
  for:
  - what
- id: permitbadstub
  call: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b1dd5cedbba09db2b5e32edab102fea3c5c0951a36d1b0a98c8e07630ae6d931601ad2c4ad82943d59768dbe9281935c5d6237e7f994b1e8ba8fdbc75bd0890af'
  reverts_with: '0x4b800e46'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the same bad permit still reverts when the owner holds the stub that answers the ERC-1271 magic value:
    no ERC-1271 is asked'
  for:
  - action
  - justification
  - what
- id: approve
  call: '0xa426e678e9a6cd35f45de49e8ef1024ea134210b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an address holding the stub calls approve directly and it returns true
  is: true
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xf8b2a65f0b2ed47c24b6597c3f0005136423e628'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation behind the proxy has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa426e678, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permitok/permitbadstub show ecrecover-only permit (stub ERC-1271 never asked), no1271 absent, approve works direct; supply nonzero and paused false state the path is live."
  claims: "2e0a20571326243d14df30f4fcb98dcc94b4c5a98439b483761b30bced4aabce"
related: []
---

## What happens

The token accepts a permit signed by the holder's key, read back as a signer address. A holder whose account takes real code loses that path: a signer with code is never asked through ERC-1271. Direct approve by the holder still works.

## Evidence

- [Token code](https://etherscan.io/address/0xa426e678e9a6cd35f45de49e8ef1024ea134210b#code) takes a permit signature and has no ERC-1271 selector; total supply is nonzero and paused() reads false.

## Reviewer notes

### Mechanism

permitok and permitokstub show a valid signature passes with or without code at the owner. permitbad and permitbadstub show a bad signature is refused with or without ERC-1271-answering code at the owner. no1271 shows the selector is absent from the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: permitbadstub refuses with the stub in place, and no1271 finds no selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
