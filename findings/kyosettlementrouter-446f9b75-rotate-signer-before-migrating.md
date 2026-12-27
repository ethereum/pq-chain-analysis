---
id: kyosettlementrouter-446f9b75-rotate-signer-before-migrating
format: 2
title: 'Retired router: an identity signer stops counting once it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a listed signer takes real code; none is listed, and the live owner can replace one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x446f9b752907bcdd190877d648060644c02ae406'
  name: KyoSettlementRouter
  code: verified
  code_url: https://etherscan.io/address/0x446f9b752907bcdd190877d648060644c02ae406#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an identity signer's key with setIdentitySigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x446f9b752907bcdd190877d648060644c02ae406'
  file: KyoSettlementRouter.sol
  line: 896
  has: return ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x446f9b752907bcdd190877d648060644c02ae406'
  file: KyoSettlementRouter.sol
  line: 283
  has: if (signer != address(0) && (signer == owner || identitySigners[signer])) {
  says: the recovered address must be the owner or a stored identity signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x446f9b752907bcdd190877d648060644c02ae406'
  file: KyoSettlementRouter.sol
  lines:
  - 287
  - 289
  has: owner.staticcall(abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature));
  says: only the owner is asked through ERC-1271 when it has code
  for:
  - evidence-1
  - what
- id: setter
  source: '0x446f9b752907bcdd190877d648060644c02ae406'
  file: KyoSettlementRouter.sol
  lines:
  - 275
  - 278
  has: function setIdentitySigner(address signer, bool allowed) external onlyOwner {
  says: the owner sets or clears identity signers
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x446f9b752907bcdd190877d648060644c02ae406'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the owner that can replace identity signers
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  min: 42
  says: the owner key has sent transactions
  for:
  - notes
- id: paused
  call: '0x446f9b752907bcdd190877d648060644c02ae406'
  fn: paused()(bool)
  is: true
  says: the router is paused at the block
  for:
  - what
- id: nodep1271
  bytecode: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  has: 1626ba7e
  absent: true
  says: the depository's code does not contain the ERC-1271 selector
  for:
  - notes
- id: nogate
  source: '0x446f9b752907bcdd190877d648060644c02ae406'
  file: KyoSettlementRouter.sol
  line: 281
  has: function isValidSignature(bytes32 hash, bytes calldata signature) external view returns (bytes4) {
  says: isValidSignature carries no whenNotPaused modifier
  for:
  - notes
- id: nolog1
  logs: '0x446f9b752907bcdd190877d648060644c02ae406'
  topic: '0x3018f7a5849364f55c855c025f901eb26934eb4e1971f0517a25cbbe85a1b306'
  from: 24984954
  to: 24998084
  count: 0
  says: no IdentitySignerSet log from the router in blocks 24,984,954-24,998,084
  for:
  - justification
  - what
- id: nolog2
  logs: '0x446f9b752907bcdd190877d648060644c02ae406'
  topic: '0x3018f7a5849364f55c855c025f901eb26934eb4e1971f0517a25cbbe85a1b306'
  from: 25041725
  to: 25041841
  count: 0
  says: no IdentitySignerSet log from the router in blocks 25,041,725-25,041,841
  for:
  - justification
  - what
- id: nolog3
  logs: '0x446f9b752907bcdd190877d648060644c02ae406'
  topic: '0x3018f7a5849364f55c855c025f901eb26934eb4e1971f0517a25cbbe85a1b306'
  from: 25183424
  to: 25184124
  count: 0
  says: no IdentitySignerSet log from the router in blocks 25,183,424-25,184,124
  for:
  - justification
  - what
- id: nolog4
  logs: '0x446f9b752907bcdd190877d648060644c02ae406'
  topic: '0x3018f7a5849364f55c855c025f901eb26934eb4e1971f0517a25cbbe85a1b306'
  from: 25246099
  to: 25246177
  count: 0
  says: no IdentitySignerSet log from the router in blocks 25,246,099-25,246,177
  for:
  - justification
  - what
- id: nonce1
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 12
  at: 24984953
  says: the owner had sent 12 transactions by block 24,984,953
  for:
  - justification
  - what
- id: nonce2
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 21
  at: 24998084
  says: the owner had sent 21 transactions by block 24,998,084
  for:
  - justification
  - what
- id: nonce3
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 21
  at: 25041724
  says: the owner had sent 21 transactions by block 25,041,724
  for:
  - justification
  - what
- id: nonce4
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 24
  at: 25041841
  says: the owner had sent 24 transactions by block 25,041,841
  for:
  - justification
  - what
- id: nonce5
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 24
  at: 25183423
  says: the owner had sent 24 transactions by block 25,183,423
  for:
  - justification
  - what
- id: nonce6
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 38
  at: 25184124
  says: the owner had sent 38 transactions by block 25,184,124
  for:
  - justification
  - what
- id: nonce7
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 38
  at: 25246098
  says: the owner had sent 38 transactions by block 25,246,098
  for:
  - justification
  - what
- id: nonce8
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 42
  at: 25246177
  says: the owner had sent 42 transactions by block 25,246,177
  for:
  - justification
  - what
- id: nonce9
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 42
  says: the owner has sent 42 transactions by the block
  for:
  - justification
  - what
- id: newrouter
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementRouter()(address)
  is: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  says: the depository uses another router at the block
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
- who: r-446f9b75, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title/justification/action: no identity signer has ever been set (owner''s 30 txs since
    deploy: only setWrappedNative and setPaused hit the router), so there is no key to refuse or rotate; severity/pattern:
    the only accepted key is the owner, covered by the ERC-1271 branch (lines 287-293) if it moves to code; the
    row should be removed as not affected; what-3: it omits that the router is retired; the depository now trusts
    router 0xdd17d921 and reverts Unauthorized for this one (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The refuter''s objections are fixed: the card now says that no identity signer is listed and that
    the depository uses a newer router. Kept like its sister router 0xfbc6afa8'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature takes the owner or a listed signer; nonces and logs show none was listed; the depository uses another router: PQ-17, INFORMATIONAL."
  claims: "bd047ad35fbcd1e3a145c2e79b18c7eca6c8e2b6e2478ae813fc366d03dc2617"
related: []
---

## What happens

This router vouches for a signature in its own name (ERC-1271) when its owner or a listed identity signer signs with ECDSA. No identity signer is listed; one the owner adds stops counting once its account takes real code. It is paused, and its depository uses a newer router.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x446f9b752907bcdd190877d648060644c02ae406#code) recovers the signer with ecrecover and accepts the owner or a stored identity signer; only the owner is also asked via ERC-1271.
- The [owner](https://etherscan.io/address/0x7b99bed47a9faba58a431d5456d5edfde012d3a3) adds or removes identity signers with setIdentitySigner.

## Reviewer notes

### Mechanism

isValidSignature (lines 281-296) calls _recoverEOASigner (lines 876-897), which runs ecrecover on a 65-byte signature, and returns the ERC-1271 magic value when the recovered address is the owner or identitySigners[signer] is true (line 283). Only when that fails and the owner has code does it ask the owner through ERC-1271 (lines 287-293); identity signers get no such fallback. setIdentitySigner (lines 275-279, onlyOwner) sets or clears an identity signer. The withdraw paths of the router send a separate depositorySignature to the depository, which checks it itself; the router does not check it. No identity signer was ever listed: the owner's nonces show that it sent transactions only in blocks 24,984,954-24,998,084, 25,041,725-25,041,841, 25,183,424-25,184,124 and 25,246,099-25,246,177, and none of these windows holds an IdentitySignerSet log from the router.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for identity signers: isValidSignature asks only the owner through ERC-1271 (lines 287-293).
- Ruled out: the owner as the affected key: the owner is an EOA with no code at the block, and if it takes real code the router asks it through ERC-1271.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all remaining gas (line 896).
- Ruled out: the depository as a caller of this ERC-1271: the depository's runtime code at 0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5 does not contain the selector 0x1626ba7e.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
