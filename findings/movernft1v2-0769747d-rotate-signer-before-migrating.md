---
id: movernft1v2-0769747d-rotate-signer-before-migrating
format: 2
title: Claims need a signature that recovers to a stored signer
status: confirmed
severity: INFORMATIONAL
justification: The claim signature must recover to the stored signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  name: MoverNFT1v2
  code: verified
  code_url: https://etherscan.io/address/0xcf55b32955abece275cd67406e1da6815b33da71#code
  proxy_of: '0xcf55b32955abece275cd67406e1da6815b33da71'
  copies: 2
  family: f0d3558ba00a06b8a39ee48d6d97938c
  upgradeable: 'yes'
  admin: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: "Upgrade to code that can replace the claim signer before its account moves to real code."
evidence_level: source
checks:
- id: admin-owner
  call: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  fn: owner()(address)
  is: '0xb754601d2c8c1389e6633b1449b84cce57788566'
  says: "the proxy admin's owner"
  for: [action, notes]
- id: admin-can-upgrade
  call: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  data: '0x99a88ec40000000000000000000000000769747d4cac06bc2320e0bb1efb31d53fa0aaa1000000000000000000000000cf55b32955abece275cd67406e1da6815b33da71'
  from: '0xb754601d2c8c1389e6633b1449b84cce57788566'
  is: '0x'
  says: "an upgrade of the proxy, sent by that owner, succeeds"
  for: [action, notes]
- id: claim
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  line: 2379
  has: function claimNFTToAddress(address receiver, bytes memory sig) public {
  says: claimNFTToAddress takes a receiver and a signature
  for:
  - what
- id: ecdsa
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  lines:
  - 2383
  - 2385
  has: require(signer == _custodian, "wrong signature");
  says: the recovered signer must equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  lines:
  - 2459
  - 2476
  has: return ecrecover(message, v, r, s);
  says: the recovery function's whole body returns ecrecover's result with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  lines:
  - 2253
  - 2256
  has: _custodian = custodian;
  says: initialize stores the key
  for:
  - what
- id: key
  storage: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  slot: '0x1f5'
  is: '0x0000000000000000000000004c18d1af4261dbb9e497e3dd883024e5eb51272b'
  says: the storage slot holding the stored key reads this address
  for:
  - what
- id: keycode
  code: '0x4c18d1af4261dbb9e497e3dd883024e5eb51272b'
  is: empty
  says: the stored key's account holds no code
  for:
  - what
- id: keynonce
  nonce: '0x4c18d1af4261dbb9e497e3dd883024e5eb51272b'
  min: 1102
  says: the stored key's account has sent transactions
  for:
  - what
- id: limit
  call: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  fn: _claimLimit()(uint256)
  is: 5341
  says: the claim limit
  for:
  - what
- id: claimed
  call: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  fn: _totalClaimed()(uint256)
  is: 75
  says: the claims so far
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0769747d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The claim signature must recover to the stored signer key.; the refuter
    was agree, with no objections. The wording the refuter or reviewer remarked on was fixed by the author after
    that answer and the reviewer accepts it later, so no new refuter was run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimNFTToAddress (MoverNFT1v2.sol:2379-2390) requires recoverSigner (ecrecover only) == _custodian; every sentence is backed by a check that read it."
  claims: "83015893a05fa73fe0a141d5ab5dacacb98ad23c49096f2f726723f4b4b6d315"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the claim recovery against the stored signer, the signer set only at initialization, the signer's account and the claim count, all re-read; a claim mints a free NFT the signer chooses to give and no money waits on it; INFORMATIONAL stands"
  claims: "8c5fb0571a0f6a0b7e69ade6584a993eb37739ea6cf9331747c4f1d2d93bf430"
related: []
---

## What happens

Claims mint an NFT when the signature recovers to the stored key. The signer is set at initialization. Its account holds no code and has sent transactions. The claim limit reads 5341 and 75 are claimed.

## Evidence

- [claimNFTToAddress](https://etherscan.io/address/0xcf55b32955abece275cd67406e1da6815b33da71#code) requires the recovered signer to equal the stored key.

## Reviewer notes

### Mechanism

claim: claimNFTToAddress. ecdsa: it requires the recovered signer to equal the stored key. recover: the recovery returns the precompile's result directly over its whole function body with no other branch. init: initialize stores the key.

### Checks

- What a claim is worth: a free NFT, to whomever the signer chose to sign for. No money waits on it, so the rating stays INFORMATIONAL. Claims have no end date; 75 of 5,341 were made.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: the recovery function (recover) returns ecrecover's result with nothing else in its body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: the signer is set once, at initialization, and users submit its claim signatures; only an upgrade replaces it. Moved from `fixed/` to `triage/`.
- 2026-12-28: the action is filled: only an upgrade replaces the signer, and the proxy admin's owner can send one (the census on #6181).
- 2026-12-29: the question is closed: a claim is an NFT the signer chooses to give, and no money waits on it (#6034).
- 2026-12-31: #6858: confirmed by a second reader (not the finder): the signer check, how the signer is replaced and what a claim or header is worth re-read; INFORMATIONAL stands.
