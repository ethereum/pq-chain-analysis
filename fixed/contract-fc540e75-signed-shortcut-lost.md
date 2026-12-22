---
id: contract-fc540e75-signed-shortcut-lost
format: 2
title: STON holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Signed permit and delegation stop for a holder whose account takes real code; approve and delegate
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc540e754f76bda4f62dbf2cfc0575927de9eed7'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc540e754f76bda4f62dbf2cfc0575927de9eed7#code
  copies: 19
  family: 6f34b40e179f8f32bbca4e74f1ec1617
  upgradeable: 'no'
  admin: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Holders approve and delegate by a direct call, not by signature, before moving their account to real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xfc540e754f76bda4f62dbf2cfc0575927de9eed7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: dsig
  selector: '0xfc540e754f76bda4f62dbf2cfc0575927de9eed7'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xfc540e754f76bda4f62dbf2cfc0575927de9eed7'
  fn: approve(address,uint256)
  says: the code has approve, a direct call
  for:
  - action
  - justification
  - what
- id: delegate
  selector: '0xfc540e754f76bda4f62dbf2cfc0575927de9eed7'
  fn: delegate(address)
  says: the code has delegate, a direct call
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xfc540e754f76bda4f62dbf2cfc0575927de9eed7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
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
- who: r-fc540e75, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: STON holders whose accounts take real code lose permit and signed delegation. A signed shortcut
    (permit or signed relay) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed as candidate.
    Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit d505accf and delegateBySig c3cda520 present, isValidSignature 1626ba7e absent, approve and delegate direct twins present; fits PQ-19 as a bytecode candidate; no balance claim made"
  claims: "6620555bf53399ae82e1ef0f18ded5b341ea081ab864ce1e3dc508db67ef43f7"
related: []
---

## What happens

StonksCoin (STON) lets a holder approve spending by signature (permit) or delegate votes by signature (delegateBySig). It has no ERC-1271 path, so a holder whose account takes real code can no longer sign; approve and delegate by direct call still work.

## Evidence

- [The code](https://etherscan.io/address/0xfc540e754f76bda4f62dbf2cfc0575927de9eed7#code) has permit and delegateBySig, and no ERC-1271 isValidSignature.

## Reviewer notes

### Mechanism

Unverified code, judged from its function selectors (bytecode only, no source read): permit(d505accf) and delegateBySig(c3cda520) take (v,r,s) and, as in the standard OpenZeppelin permit and votes token this matches, compare the recovered address with the named owner or signer. The selector of isValidSignature(bytes32,bytes) is absent, so a signer with real code is never asked. approve and delegate act for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: ERC-1271 path: selector 0x1626ba7e absent from the code.
- Ruled out: fixed gas: the scanner finds one recovery and no constant gas amount (PQ-14 not shown).
- Ruled out: a signature held by another party and rechecked later: permit and delegateBySig act at once (PQ-15 does not apply).
- Ruled out: paused: paused() is false at the block.
- Ruled out: holds nothing / only exit: not claimed; the card says nothing about balances.

### Questions

- The recovered-address comparison was not read from source (unverified code); the card stays a candidate until a second reading of the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
