---
id: nativerfqpool-363860d3-rotate-signer-before-migrating
format: 2
title: Pool refuses quotes once a listed signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a listed signer moves to real code, and the owner can list a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x363860d30cb88e5987174ccd4c875a25b6800f64'
  name: NativeRfqPool
  code: verified
  code_url: https://etherscan.io/address/0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e#code
  proxy_of: '0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e'
  copies: 6
  family: 1457937afb4de95e730f14b29865bcb6
  upgradeable: 'yes'
  admin: '0x33e110c0bf9294d49575f5b9d7fbeee6481931c7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: List a new quote signer with updateSigner before a listed signer moves its account to real code.
evidence_level: source
checks:
- id: router
  source: '0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e'
  file: contracts/NativeRfqPool.sol
  line: 94
  has: function tradeRFQT(RFQTQuote memory quote) external override onlyRouter {
  says: trades enter only through the router
  for:
  - what
- id: listed
  source: '0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e'
  file: contracts/NativeRfqPool.sol
  lines:
  - 175
  - 177
  has: if (!isSigner[quote.signer]) {
  says: the quote's signer must be on the stored signer list
  for:
  - evidence-1
  - what
- id: recover
  source: '0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e'
  file: contracts/NativeRfqPool.sol
  lines:
  - 198
  - 199
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, quote.signature);
  says: the signature is recovered with ECDSA and must equal the listed signer
  for:
  - evidence-1
  - justification
  - what
- id: ozzero
  source: '0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, so recover reverts
  for:
  - what
- id: update
  source: '0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e'
  file: contracts/NativeRfqPool.sol
  lines:
  - 139
  - 141
  has: function updateSigner(address signer, bool value) external onlyOwner {
  says: the owner adds or removes signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x363860d30cb88e5987174ccd4c875a25b6800f64'
  fn: owner()(address)
  is: '0x33e110c0bf9294d49575f5b9d7fbeee6481931c7'
  says: the owner that can change the signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x33e110c0bf9294d49575f5b9d7fbeee6481931c7'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: paused
  call: '0x363860d30cb88e5987174ccd4c875a25b6800f64'
  fn: paused()(bool)
  is: 'false'
  says: trading is not paused at the block
  for:
  - what
- id: routerset
  call: '0x363860d30cb88e5987174ccd4c875a25b6800f64'
  fn: router()(address)
  is: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  says: the router allowed to call tradeRFQT
  for:
  - notes
- id: ownernotsigner
  call: '0x363860d30cb88e5987174ccd4c875a25b6800f64'
  fn: isSigner(address)(bool)
  args:
  - '0x33e110c0bf9294d49575f5b9d7fbeee6481931c7'
  is: 'false'
  says: the owner itself is not a listed signer
  for:
  - notes
- id: wethallow
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x7427b4fd78974ba1c3b5d69e2f1b8acf654feb44'
  - '0x363860d30cb88e5987174ccd4c875a25b6800f64'
  is: '0'
  says: the treasury has not approved WETH to this pool
  for:
  - notes
- id: mmcomment
  source: '0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e'
  file: contracts/interfaces/INativeRfqPool.sol
  line: 48
  has: Signature provided by the market maker
  says: the quote signature comes from the market maker
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-363860d3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (listed signers not all established): NativeRFQPool settles quotes
    signed by a listed signer; owner can updateSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "4dd4583b0fff564a007606f9c79383da650777e4f7e6f5e7d9d898f659c5f619"
related: []
---

## What happens

This pool settles a trade from its router only if the quote is signed with ECDSA by an address on its signer list. Trading is not paused. A listed signer whose account takes real code is refused until the owner lists another; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e#code) requires a listed signer and compares it with the ECDSA-recovered address.
- [updateSigner](https://etherscan.io/address/0x48a6fe0fa8dff6d290bd21ab6bcc1ddaeb9f2d0e#code) lets the [owner](https://etherscan.io/address/0x33e110c0bf9294d49575f5b9d7fbeee6481931c7) add or remove signers.

## Reviewer notes

### Mechanism

The proxy runs NativeRfqPool. tradeRFQT is onlyRouter (router 0xead0...8a76 at the block), reverts when paused (false at the block), then calls verifySignature: isSigner[quote.signer] must be true, the EIP-712 digest of the quote is recovered with ECDSAUpgradeable.recover and must equal quote.signer. Then the nonce must be unused, and the buyer token is pulled from the treasury with transferFrom to the recipient. OZ recover reverts when ecrecover returns zero, which is what EIP-8151 gives for a signer with real code, so the trade reverts. There is no ERC-1271 branch. updateSigner(address,bool) is onlyOwner and sets isSigner; owner() is an EOA at the block. The pool factory 0x85b0...8ef9 can also upgrade the implementation (_authorizeUpgrade requires msg.sender == poolFactory).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature has none (lines 175-200).
- Ruled out: a direct path without the signature: tradeRFQT is the only function that pays out, and it always calls verifySignature (line 105).
- Ruled out: a dead owner: owner() is an EOA (no code) with nonce 0; a key that never sent a transaction is presumed live.
- Ruled out: the owner, treasury, router, factory and the zero address are not on the signer list at the block (isSigner false for each).

### Questions

- Which addresses are on the signer list (isSigner) at block 26,438,999? initialize sets one without an event; updateSigner emits SignerUpdated. The initialization call and the SignerUpdated logs of this proxy name them, and whether any is still listed.
- Is this pool still used? The treasury 0x7427...eb44 (an EOA) shows a zero allowance to this pool for WETH, USDC, USDT, WBTC and DAI at the block; which tokens, if any, can it pay out?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
