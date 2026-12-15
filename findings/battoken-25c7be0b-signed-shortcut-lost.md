---
id: battoken-25c7be0b-signed-shortcut-lost
format: 2
title: Signed delegation stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: delegateBySig recovers with ecrecover and has no ERC-1271 selector; the holder's own delegate call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25c7be0bbd547387697da03dc72352be83474f37'
  name: BatToken
  code: verified
  code_url: https://etherscan.io/address/0x25c7be0bbd547387697da03dc72352be83474f37#code
  copies: 2
  family: 7ada64a749ca9d80d1a9b3230ecaa6e2
  upgradeable: 'no'
  admin: '0x09ac5da875eef9f47b8e28c9ef09940f46ebb781'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask holders whose accounts will take real code to call delegate directly instead of signing for delegateBySig.
evidence_level: source
checks:
- id: cname
  source: '0x25c7be0bbd547387697da03dc72352be83474f37'
  file: BatToken.sol
  line: 770
  has: contract BatToken is
  says: the contract is BatToken
  for:
  - name
- id: sigh
  source: '0x25c7be0bbd547387697da03dc72352be83474f37'
  file: BatToken.sol
  lines:
  - 980
  - 1021
  has: function delegateBySig(
  says: the whole delegateBySig function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x25c7be0bbd547387697da03dc72352be83474f37'
  file: BatToken.sol
  line: 1016
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sact
  source: '0x25c7be0bbd547387697da03dc72352be83474f37'
  file: BatToken.sol
  line: 1020
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates for the recovered signer
  for:
  - evidence-1
  - what
- id: dir
  source: '0x25c7be0bbd547387697da03dc72352be83474f37'
  file: BatToken.sol
  line: 967
  has: function delegate(address delegatee) external {
  says: delegate header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dira
  source: '0x25c7be0bbd547387697da03dc72352be83474f37'
  file: BatToken.sol
  line: 968
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x25c7be0bbd547387697da03dc72352be83474f37'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x25c7be0bbd547387697da03dc72352be83474f37'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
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
- who: r-0x25c7be0b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: delegateBySig recovers with ecrecover and has no ERC-1271 selector; the
    holder''s own delegate call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (BatToken.sol:980-1021) recovers via ecrecover (1016) and calls _delegate(signatory) (1020); delegate (967-968) does the same for msg.sender; 1626ba7e absent."
  claims: "af19eec5b151c9ca91f395937b7243b01ac78bf6b263175f04f7d8435fc5d160"
related: []
---

## What happens

delegateBySig recovers the signer with ecrecover and delegates for that signer. The holder's own delegate call also delegates. Total supply reads 0.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x25c7be0bbd547387697da03dc72352be83474f37#code) recovers with ecrecover, then calls _delegate for the recovered signer.
- [delegate](https://etherscan.io/address/0x25c7be0bbd547387697da03dc72352be83474f37#code) calls _delegate for the caller.

## Reviewer notes

### Mechanism

delegateBySig (sigh) recovers with ecrecover (rec) and calls _delegate for the recovered signer (sact); the runtime has no 1626ba7e selector (noerc); delegate (dir, dira) does the same act for the caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: the whole delegateBySig body (sigh) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
