---
id: contract-5d8c0c20-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed path is lost; the holder can still approve directly, and total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200'
  code: bytecode
  code_url: https://etherscan.io/address/0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200#code
  proxy_of: '0xb76c573d0ea99a7d8f2296fc629330cc0456d5cc'
  copies: 3
  family: 49f4c9cb2016bce6699aa6d2edf02bcf
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: supply
  call: '0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0, so no one holds a balance
  for:
  - justification
  - what
- id: paused
  call: '0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200'
  fn: paused()(bool)
  is: false
  says: the paused flag reads false
  for:
  - what
- id: live
  call: '0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200'
  data: '0xd505accf0000000000000000000000002104dc53963af8c1c5a92066029eef92f6e3281f00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c1af1f22ab765883abdebe2ff62128aceed5024ff5251957d1af2f273663d431c20ceac5d731ebe03b8d34568d6d0ea62ff210428c8eddf224b176cc9ba9dde3f'
  reverts: false
  says: permit executes for a valid ECDSA signature by an account with no code (a throwaway key)
  for:
  - justification
  - what
- id: stub-bad
  call: '0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200'
  data: '0xd505accf0000000000000000000000002104dc53963af8c1c5a92066029eef92f6e3281f00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b1af1f22ab765883abdebe2ff62128aceed5024ff5251957d1af2f273663d431c20ceac5d731ebe03b8d34568d6d0ea62ff210428c8eddf224b176cc9ba9dde3f'
  override:
    '0x2104dc53963af8c1c5a92066029eef92f6e3281f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xb6ea5e61'
  says: with the owner given code that answers the ERC-1271 magic value, a signature that does not recover to it
    is refused
  for:
  - evidence-1
  - what
- id: nostub-bad
  call: '0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200'
  data: '0xd505accf0000000000000000000000002104dc53963af8c1c5a92066029eef92f6e3281f00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b1af1f22ab765883abdebe2ff62128aceed5024ff5251957d1af2f273663d431c20ceac5d731ebe03b8d34568d6d0ea62ff210428c8eddf224b176cc9ba9dde3f'
  reverts_with: '0xb6ea5e61'
  says: the same call with no code at the owner is refused the same way, so giving the owner code that answers ERC-1271
    changes nothing
  for:
  - evidence-1
  - what
- id: approve
  call: '0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - 1
  from: '0x2104dC53963aF8c1c5a92066029EEF92F6e3281f'
  is: true
  says: the holder's own approve call succeeds
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5d8c0c20, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only and an ERC-1271 stub at the owner changes nothing, approve works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit with a valid ECDSA signature runs; the same bad signature reverts 0xb6ea5e61 with and without ERC-1271 code at the owner; approve succeeds; supply 0, paused false"
  claims: "a4b586bc9aff8cefa5c429b9e9553683359b5c14e38384b1e3b29fea5365757b"
related: []
---

## What happens

The token accepts a permit only if the signature recovers to the owner by ECDSA; an owner with ERC-1271 code is not asked. A holder whose account takes real code loses permit but can still approve directly. Total supply is 0 and no one holds a balance at the block; the paused flag reads false.

## Evidence

- [The token](https://etherscan.io/address/0x5d8c0c2044a7982afb4e5239a4a0a9b6c62f6200#code) refuses a bad permit signature the same way with and without ERC-1271 code at the owner.

## Reviewer notes

### Mechanism

Checks live, stub-bad and nostub-bad: permit passes for a valid signature and gives the same refusal for a non-matching signature whether or not the owner has code answering ERC-1271. Check approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 branch for owners with code: stub-bad and nostub-bad refuse alike.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
