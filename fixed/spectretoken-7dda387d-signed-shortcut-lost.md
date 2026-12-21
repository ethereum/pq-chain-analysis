---
id: spectretoken-7dda387d-signed-shortcut-lost
format: 2
title: Delegation by signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed route is lost; delegate still works, and no token exists yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7dda387d56184be0b03d4872c519226a43ec3e35'
  name: SpectreToken
  code: verified
  code_url: https://etherscan.io/address/0x7dda387d56184be0b03d4872c519226a43ec3e35#code
  copies: 3
  family: 2540ba5dd465e5574dd6de0bf444d673
  upgradeable: 'no'
  admin: '0x3e47064c1206527da5f4a04c497a3e05a1607f55'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes with the delegate function before moving an account to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x7dda387d56184be0b03d4872c519226a43ec3e35'
  file: SpectreToken.sol
  line: 1016
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig takes the signer from ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x7dda387d56184be0b03d4872c519226a43ec3e35'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: sig-live
  call: '0x7dda387d56184be0b03d4872c519226a43ec3e35'
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be414f15a205b4382edbaba005d4765cb6d8180420c798dcdd9c682dabac1a7f718b35cccd0154f9d530ba0e5a52f2f2aecd187896ca7dbde43a4a74a78e0d1ee'
  is: 0x
  says: delegateBySig accepts a valid signature from a throwaway key at the block
  for:
  - what
- id: direct
  call: '0x7dda387d56184be0b03d4872c519226a43ec3e35'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0c5631CAa03D8A5B61EA3eA112a4D54b71f7c2B1'
  is: 0x
  says: delegate succeeds when called by the holder itself
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x7dda387d56184be0b03d4872c519226a43ec3e35'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists
  for:
  - justification
  - what
- id: mint
  source: '0x7dda387d56184be0b03d4872c519226a43ec3e35'
  file: SpectreToken.sol
  line: 913
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: mint is owner-only
  for:
  - what
- id: owner
  call: '0x7dda387d56184be0b03d4872c519226a43ec3e35'
  fn: owner()(address)
  is: '0x3e47064C1206527DA5f4a04C497a3E05a1607F55'
  says: the owner is this address
  for:
  - what
- id: owner-eoa
  code: '0x3e47064c1206527da5f4a04c497a3e05a1607f55'
  is: empty
  says: the owner account has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7dda387d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers via ecrecover only (SpectreToken.sol:1016), no 1271 selector, delegate works directly, totalSupply 0 and mint onlyOwner (line 913) state dormant"
  claims: "860f765d12788ea707ae74ca3bd5ae1c3b9217fa44c3fa32cfba0bc66d6f1f03"
related: []
---

## What happens

The token lets a holder delegate votes by an ECDSA signature or by calling delegate. The signed route asks only ecrecover and has no ERC-1271 path, so a holder whose account takes real code loses it. Total supply is 0 and only the owner can mint, so the route is dormant.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x7dda387d56184be0b03d4872c519226a43ec3e35#code) recovers the signer with ecrecover alone.

## Reviewer notes

### Mechanism

ecrecover shows the signer is recovered by ecrecover only; no1271 shows no ERC-1271 selector in the code; sig-live shows a valid signature is accepted; direct shows delegate works from the holder; supply and mint show the dormant state.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: owner-eoa shows the owner account has no code, so no contract-owner path was assumed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
