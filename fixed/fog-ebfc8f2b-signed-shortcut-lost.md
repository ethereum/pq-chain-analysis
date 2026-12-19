---
id: fog-ebfc8f2b-signed-shortcut-lost
format: 2
title: FOG holders whose accounts take real code lose vote delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still delegate by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xebfc8f2b475c4f952665039b85c3499246d27874'
  name: FOG
  label: 'Liquid: FOG Token'
  code: verified
  code_url: https://etherscan.io/address/0xebfc8f2b475c4f952665039b85c3499246d27874#code
  copies: 2
  family: bc2c81068bfaa9302d8fe7e096a4d865
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Delegate FOG votes by signature before moving your account to real code, or call delegate directly afterwards.
evidence_level: source
checks:
- id: ecrecover
  source: '0xebfc8f2b475c4f952665039b85c3499246d27874'
  file: FOG.sol
  line: 1259
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0xebfc8f2b475c4f952665039b85c3499246d27874'
  file: FOG.sol
  lines:
  - 1260
  - 1264
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated to the delegatee
  for:
  - evidence-1
  - what
- id: direct
  source: '0xebfc8f2b475c4f952665039b85c3499246d27874'
  file: FOG.sol
  lines:
  - 1210
  - 1212
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unpaused
  call: '0xebfc8f2b475c4f952665039b85c3499246d27874'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ebfc8f2b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FOG''s delegateBySig takes the signer only from ecrecover; delegate does the same by direct call:
    INFORMATIONAL under PQ-19 (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signatory with ecrecover (FOG.sol:1259) with no ERC-1271 path, and delegate (FOG.sol:1210-1212) does the same act for msg.sender with no pause guard"
  claims: "98f089c31b4a5e9e089b9fd5396769356ed0b2bf86fc5b1682d2e5611e193554"
related: []
---

## What happens

The FOG token lets a holder delegate its votes with an ECDSA signature that anyone submits, or by calling delegate itself. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working, and the direct call stays open.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xebfc8f2b475c4f952665039b85c3499246d27874#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (FOG.sol, lines 1223-1265) builds an EIP-712 digest over the delegatee, nonce and expiry, recovers the signatory with ecrecover (line 1259), checks it is not zero, bumps its nonce, checks expiry and calls _delegate(signatory, delegatee). delegate (lines 1210-1212) calls _delegate(msg.sender, delegatee) with no signature and no pause modifier. Under EIP-8151 a signatory with real code recovers nothing, so delegateBySig reverts on the zero check for it; the direct call still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (lines 1223-1265), and ecrecover appears once in the source.
- Ruled out: a pause blocking the direct path: delegate has no whenNotPaused modifier, and paused() is false at the block.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
