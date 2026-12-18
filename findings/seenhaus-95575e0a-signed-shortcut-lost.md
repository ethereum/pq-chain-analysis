---
id: seenhaus-95575e0a-signed-shortcut-lost
format: 2
title: Holders with real-code accounts lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses signed delegation; a direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  name: SeenHaus
  code: verified
  code_url: https://etherscan.io/address/0x95575e0a107f7244d5855728b5f979b3d80b0a67#code
  copies: 2
  family: 0cbf5c894977986cfab3334a9443cd97
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to delegate by calling delegate themselves; their signed delegations
  stop working.
evidence_level: source
checks:
- id: ecrecover
  source: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  file: SeenHaus.sol
  line: 249
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig takes the delegator from an ECDSA recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-guards
  source: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  file: SeenHaus.sol
  lines:
  - 250
  - 252
  has: 'require(block.timestamp <= expiry, "Comp::delegateBySig: signature expired");'
  says: the signed path requires a non-zero signer, its current nonce and an unexpired message
  for:
  - evidence-1
  - what
- id: sig-delegate
  source: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  file: SeenHaus.sol
  line: 253
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: delegate-body
  source: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  file: SeenHaus.sol
  lines:
  - 307
  - 315
  has: _moveDelegates(currentDelegate, delegatee, delegatorBalance);
  says: _delegate sets the delegate and moves the delegator's votes, with no flag or pause
  for:
  - evidence-2
  - what
- id: direct
  source: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  file: SeenHaus.sol
  lines:
  - 232
  - 234
  has: return _delegate(msg.sender, delegatee);
  says: delegate does the same act for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: sel-sig
  selector: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - evidence-1
- id: sel-direct
  selector: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  fn: delegate(address)
  says: the deployed code has delegate
  for:
  - evidence-2
  - what
- id: code
  code: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  is: contract
  says: the address holds contract code at the block
  for:
  - what
- id: supply
  call: '0x95575e0a107f7244d5855728b5f979b3d80b0a67'
  fn: totalSupply()(uint256)
  is: '10000000000000000000'
  says: the token has 10 tokens in circulation, so holders have votes to delegate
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
- who: r-95575e0a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): SeenHaus''s delegateBySig recovers the
    delegator with ECDSA only; delegate does the same directly. Live: only the signature, nonce and expiry guard
    it, with tokens minted. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (SeenHaus.sol:245-254) recovers only by ecrecover with nonce/expiry guards; delegate (232-234) does the same act directly; no 1271, owner or pause"
  claims: "1792c6d961fd133980295cb3b2d38ea550ef3e5e163e77471cdaea79da6ba789"
related: []
---

## What happens

Holders choose who votes with their balance by a direct call or an ECDSA-signed message; the signed path has no pause or switch, just a signature, nonce and expiry check. A holder whose account takes real code loses the signed path but can still call delegate; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x95575e0a107f7244d5855728b5f979b3d80b0a67#code) recovers the signer with ecrecover, checks nonce and expiry, then moves its votes; no ERC-1271 path.
- [delegate](https://etherscan.io/address/0x95575e0a107f7244d5855728b5f979b3d80b0a67#code) moves the caller's votes to the address it names, with no signature.

## Reviewer notes

### Mechanism

delegateBySig (SeenHaus.sol, lines 245-254) builds the EIP-712 digest, recovers the signatory with ecrecover (line 249), requires it non-zero, its nonce to match (incremented) and the expiry not passed (lines 250-252), then calls _delegate(signatory, delegatee) (line 253). _delegate (lines 307-315) sets delegates[delegator] and moves the delegator's balance in votes with _moveDelegates (lines 330-346), which has only arithmetic overflow checks. delegate (lines 232-234) does the same for msg.sender with no signature. No flag, phase, pause or owner exists on this path; the contract has no owner role. The guards are per signature: the signer's nonce and the message's expiry.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: delegateBySig has none (lines 245-254), and the runtime code has no 0x1626ba7e.
- Ruled out: an implementation not in use: the contract is set up by its constructor, the tool reads no proxy, and 10 tokens are in circulation at the block.
- Ruled out: a pause or switch on the signed path: none in lines 245-254, 307-315 and 330-346.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
