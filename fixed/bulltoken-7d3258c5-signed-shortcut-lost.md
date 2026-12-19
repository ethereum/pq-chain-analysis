---
id: bulltoken-7d3258c5-signed-shortcut-lost
format: 2
title: BULL holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Only signed vote delegation is lost, for holders who move to real code; a direct call still delegates.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d3258c5f0ef16598458c99b8af2154e74aeb5b0'
  name: BullToken
  code: verified
  code_url: https://etherscan.io/address/0x12c3ec5a78e526f90ab914e873f3b274b03474c2#code
  proxy_of: '0x12c3ec5a78e526f90ab914e873f3b274b03474c2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe99134135e9a6607cdc40e18a3cd94238e917080'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell BULL holders whose accounts take real code to delegate votes by calling delegate directly instead of
  signing.
evidence_level: source
checks:
- id: ecdsa
  source: '0x12c3ec5a78e526f90ab914e873f3b274b03474c2'
  file: BullToken.sol
  lines:
  - 1104
  - 1114
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover, checks it is non-zero, its nonce and the expiry, and delegates
    the signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x12c3ec5a78e526f90ab914e873f3b274b03474c2'
  file: BullToken.sol
  line: 1113
  has: 'require(now <= expiry, "Bull::delegateBySig: signature expired");'
  says: the last guard on the signed path is the signer's own expiry
  for:
  - notes
- id: direct
  source: '0x12c3ec5a78e526f90ab914e873f3b274b03474c2'
  file: BullToken.sol
  lines:
  - 1066
  - 1068
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-sig
  selector: '0x12c3ec5a78e526f90ab914e873f3b274b03474c2'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has delegateBySig
  for:
  - evidence-1
- id: sel-direct
  selector: '0x12c3ec5a78e526f90ab914e873f3b274b03474c2'
  fn: delegate(address)
  says: the running implementation has delegate
  for:
  - action
  - evidence-1
- id: no-permit
  selector: '0x12c3ec5a78e526f90ab914e873f3b274b03474c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the implementation has no permit
  for:
  - notes
- id: name
  call: '0x7d3258c5f0ef16598458c99b8af2154e74aeb5b0'
  fn: name()(string)
  args: []
  is: BULL
  says: the token's name is BULL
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
- who: r-7d3258c5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (proxy or token in use behind a removed row): ECDSA-only signed path beside a direct
    call, a migration notice, INFORMATIONAL (was LOW). Author and refuter agree.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c1dda7177e5099b3bbe08e5f5feea8a13d33c05ed93c71621e8669aa17757542"
related: []
---

## What happens

The BULL token lets a holder delegate its votes with an ECDSA signature that anyone can submit, or by calling delegate itself. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x12c3ec5a78e526f90ab914e873f3b274b03474c2#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The proxy runs BullToken at 0x12c3ec5a. delegateBySig (lines 1079-1115) builds an EIP-712 digest over the delegatee, nonce and expiry, recovers the signatory with ecrecover (line 1104), requires it to be non-zero, its nonce to match and the expiry not to have passed (lines 1105-1113), then calls _delegate(signatory, delegatee) (line 1114). No pause, role or owner check stands on this path. delegate (lines 1066-1068) calls _delegate(msg.sender, delegatee), so the same act is open to any holder by a direct call. Under EIP-8151 ecrecover returns nothing for a signer with real code, so the zero-address require fails and only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig has none (lines 1079-1115).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all remaining gas; nothing breaks with nobody migrating.
- Ruled out: a permit: the implementation's code has no permit selector, so approvals are by direct call only.
- Ruled out: a signature another party relies on later: the signature is checked and used in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
