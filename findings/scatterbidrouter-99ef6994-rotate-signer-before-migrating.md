---
id: scatterbidrouter-99ef6994-rotate-signer-before-migrating
format: 2
title: "Affiliate fee authorizations stop if the fee authorizer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee authorizer's account takes real code; the owner can set another authorizer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  name: "ScatterBidRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x99ef699424e3311bf22fa752dc295d2cfbfe87d8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8952caf7e5bf1fe63ebe94148ca802f3ef127c98"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh fee authorizer with setFeeAuthorizer before the current key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  file: ScatterBidRouter.sol
  line: 601
  has: 'if (ECDSA.recover(digest, signature) != feeAuthorizer) revert InvalidFeeAuthorization();'
  says: the fee check recovers the authorizer with ECDSA and requires it to equal the stored feeAuthorizer
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: pause-gate
  source: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  file: ScatterBidRouter.sol
  line: 549
  has: whenNotPaused
  says: the fill path's global guard is the pause flag
  for: [what]
- id: not-paused
  call: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block, so the signed path runs
  for: [what]
- id: signer-key
  call: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  fn: feeAuthorizer()(address)
  is: "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383"
  says: the stored fee authorizer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383"
  is: empty
  says: the fee authorizer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  file: ScatterBidRouter.sol
  line: 604
  has: 'function setFeeAuthorizer(address newFeeAuthorizer) external onlyOwner {'
  says: setFeeAuthorizer replaces the authorizer and only the owner can call it
  for: [action, evidence-2, justification]
- id: owner
  call: "0x99ef699424e3311bf22fa752dc295d2cfbfe87d8"
  fn: owner()(address)
  is: "0x8952caf7e5bf1fe63ebe94148ca802f3ef127c98"
  says: the owner who can set a fresh authorizer
  for: [action, justification]
sources:
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "skylenet:T-01a261d8-cdfb-7694-8f39-e9ea814d49bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the not-paused read, the plain-key fee authorizer and the owner-only setter all read as the card states."
  claims: "55474264611b19a11ad80f7592ea25b17cc0f9527a37157497b970ce06259082"
related: []
---

## What happens

This bid router accepts an affiliate's fee only with an authorization signed by its fee authorizer key, recovered with ECDSA. The path is live: the router is not paused and the authorizer is a plain key. If that key's account takes real code, affiliate fees fail until the owner sets another.

## Evidence

- [the fee check](https://etherscan.io/address/0x99ef699424e3311bf22fa752dc295d2cfbfe87d8#code) recovers the authorizer with ECDSA and requires it to equal the stored feeAuthorizer (line 601).
- [the contract](https://etherscan.io/address/0x99ef699424e3311bf22fa752dc295d2cfbfe87d8#readContract) names its fee authorizer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

_validateFeeAuthorization (src/ScatterBidRouter.sol, line 588) is called from the fill path at line 556; it recovers the signature's signer (line 601) and requires it to equal feeAuthorizer. The fill path's global guard is whenNotPaused (line 549); the rest are per-fill (deadline, fills hash). setFeeAuthorizer (line 604) is onlyOwner and refuses a zero address; owner() is 0x8952...7c98. Under EIP-8151 a signer whose account has real code is not recovered, so a fill that names an affiliate reverts InvalidFeeAuthorization.

### Checks

- Header facts at block 26,590,000; row 622 of the post-snapshot rows (#465, task #1437), family 0xb92fe2ad.
- feeAuthorizer() is 0x1f28...9383, a plain key with nonce 1; the owner is a plain key.
- paused() is false at the block, so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (the router is not paused, the stored authorizer is a plain key) and filed from checks re-run there.
