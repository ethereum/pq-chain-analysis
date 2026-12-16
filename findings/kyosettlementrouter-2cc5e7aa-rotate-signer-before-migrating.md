---
id: kyosettlementrouter-2cc5e7aa-rotate-signer-before-migrating
format: 2
title: Settlement router refuses listed signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trusted key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  name: KyoSettlementRouter
  code: verified
  code_url: https://etherscan.io/address/0x2cc5e7aaedbd450340049f387d2655954ac3f8f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an identity signer with setIdentitySigner before its account takes real code; an owner moving to
  code must answer isValidSignature.
evidence_level: source
checks:
- id: sigfn
  source: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  file: KyoSettlementRouter.sol
  lines:
  - 281
  - 282
  has: address signer = _recoverEOASigner(hash, signature);
  says: isValidSignature, with no pause guard, recovers the signer of the hash
  for:
  - evidence-1
  - what
- id: match
  source: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  file: KyoSettlementRouter.sol
  line: 283
  has: if (signer != address(0) && (signer == owner || identitySigners[signer])) {
  says: the recovered address counts only if it is the owner or a listed identity signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  file: KyoSettlementRouter.sol
  line: 896
  has: return ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: fallback
  source: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  file: KyoSettlementRouter.sol
  lines:
  - 287
  - 289
  has: owner.staticcall(abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature));
  says: only an owner with code is asked through ERC-1271
  for:
  - action
  - what
- id: setter
  source: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  file: KyoSettlementRouter.sol
  lines:
  - 275
  - 278
  has: identitySigners[signer] = allowed;
  says: the owner lists or removes an identity signer
  for:
  - action
  - evidence-2
  - justification
- id: transfer
  source: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  file: KyoSettlementRouter.sol
  lines:
  - 250
  - 262
  has: function transferOwnership(address newOwner) external onlyOwner {
  says: the owner can hand over ownership to a new key
  for:
  - evidence-2
  - justification
- id: owner
  call: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 42
  says: the owner key has sent 42 transactions, so it is live
  for:
  - evidence-2
- id: paused
  call: '0x2cc5e7aaedbd450340049f387d2655954ac3f8f7'
  fn: paused()(bool)
  is: true
  says: the router is paused at the block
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
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KyoSettlementRouter isValidSignature accepts ECDSA from the owner (with an ERC-1271 fallback)
    or from a listed identity signer (no fallback); INFORMATIONAL notice. Corrections: the refuter was unsure only
    whether any identity signer is listed; a public explorer''s log index shows no IdentitySignerSet event through
    the block, so none is listed and the path for listed signers is dormant until the owner adds one; the card claims
    nothing about the list, so both open questions were dropped. The action now says an owner moving to code must
    answer isValidSignature, as the refuter noted, instead of transferring ownership'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (KyoSettlementRouter.sol:281-296) accepts an ecrecover result equal to owner or identitySigners, with ERC-1271 only for the owner; setIdentitySigner (275) lets the owner rotate."
  claims: "68ffbcc0edd3896a222e583b648c12913508988650e3d345d579382189ad304b"
related: []
---

## What happens

This router answers signature checks made in its name: it accepts an ECDSA signature from its owner or from an identity signer it lists. A listed signer whose account takes real code stops counting; only the owner is also asked through its own code. It is paused, which does not stop this check.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x2cc5e7aaedbd450340049f387d2655954ac3f8f7#code) recovers an ECDSA signature and accepts the owner or a listed identity signer.
- The [owner](https://etherscan.io/address/0x7b99bed47a9faba58a431d5456d5edfde012d3a3), an account without code, can list or remove identity signers and hand over ownership.

## Reviewer notes

### Mechanism

isValidSignature (lines 281-296) has no pause guard. It calls _recoverEOASigner (lines 876-897), which rejects non-65-byte, high-s and bad-v signatures and returns ecrecover's result. The recovered address is accepted when it equals owner or identitySigners[signer] is true (line 283). Only when owner has code does the function ask owner.isValidSignature through ERC-1271 (lines 287-293); a listed identity signer gets no such fallback. setIdentitySigner (line 275) and transferOwnership/acceptOwnership (lines 250-262) are onlyOwner or pending-owner functions. The router uses its own address as the solver identity in LI.FI fills (line 515). At the block it is paused (setPaused, line 270, owner only); the owner is an account without code with nonce 42.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas (line 896).
- Ruled out: the deposit and withdraw paths: they pass a signature to the depository 0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5, which checks it; this router recovers nothing there (lines 421-432).
- Ruled out: an ERC-1271 path for identity signers with code: only the owner is asked (lines 287-293).
- Ruled out: a proxy or upgrade path: the tool read no proxy slot and no upgrade selector; the router is paused but the owner can unpause it, so the path is not closed for good.
- Ruled out: copies: the dossier lists none; no study leads were available for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
