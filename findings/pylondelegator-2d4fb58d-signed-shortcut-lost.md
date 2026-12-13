---
id: pylondelegator-2d4fb58d-signed-shortcut-lost
format: 2
title: PYLON signed vote delegation stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to delegate votes is lost; a direct call to delegate stays open to the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d4fb58d600916ef11ccdbbb667d801a788fb983'
  name: PYLONDelegator
  code: verified
  code_url: https://etherscan.io/address/0x2d4fb58d600916ef11ccdbbb667d801a788fb983#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Delegate votes with a direct delegate call before moving the account to real code; an EIP-7702 delegation
  keeps signing.
evidence_level: source
checks:
- id: recover
  source: '0x2d4fb58d600916ef11ccdbbb667d801a788fb983'
  file: browser/PYLONGovernance.sol
  line: 80
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer of a delegation is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0x2d4fb58d600916ef11ccdbbb667d801a788fb983'
  file: browser/PYLONGovernance.sol
  line: 31
  has: function delegate(address delegatee) external {
  says: a holder can delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fwd
  source: '0x2d4fb58d600916ef11ccdbbb667d801a788fb983'
  file: browser/PYLONDelegator.sol
  line: 302
  has: function delegateBySig(
  says: the token forwards delegateBySig to its implementation
  for:
  - what
- id: impl
  call: '0x2d4fb58d600916ef11ccdbbb667d801a788fb983'
  fn: implementation()(address)
  is: '0x0821F0EB6Dff16dcb683c0F2A121C187e56A518a'
  says: the implementation at the block
  for:
  - what
- id: sel
  selector: '0x0821f0eb6dff16dcb683c0f2a121c187e56a518a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the delegateBySig function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2d4fb58d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): delegateBySig recovers the signer with ecrecover
    in the implementation, no ERC-1271 branch; a direct delegate call stays open.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig forwards to the implementation (PYLONDelegator.sol:302); PYLONGovernance.sol:80 recovers with ecrecover, :31 delegate(msg.sender) stays open; no 1271 override found"
  claims: "4c9c0f2ea77f6315169e53ce14d165346439bc103008a641e39dfd7936576dec"
related: []
---

## What happens

The token forwards delegateBySig to its implementation, which recovers the signer with ecrecover. A holder whose account takes real code can no longer delegate by signature; a direct delegate call still works.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2d4fb58d600916ef11ccdbbb667d801a788fb983#code) recovers the signer with ecrecover and delegates that account's votes.
- [delegate](https://etherscan.io/address/0x2d4fb58d600916ef11ccdbbb667d801a788fb983#code) lets the holder delegate by calling it directly.

## Reviewer notes

### Mechanism

The token contract keeps its implementation address in storage and forwards delegateBySig to it (PYLONDelegator.sol lines 302-315). The governance code (PYLONGovernance.sol lines 44-56) builds an EIP-712 digest, recovers the signatory with ecrecover and calls _delegate for it. The implementation's own source is not in the bundle; the match rests on the implementation address holding the delegateBySig selector. delegate(address) (line 31) delegates for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: direct path: delegate(address) exists (PYLONGovernance.sol line 31).
- Ruled out: no fixed gas amount on the ecrecover call (line 80), so no gas finding.
- Ruled out: the implementation's verified source was not read here; only its delegateBySig selector was checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
