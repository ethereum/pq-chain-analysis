---
id: cubixlesbuilderminter-35ad1b49-rotate-signer-before-migrating
format: 2
title: Cubixles builder mints stop if the quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca'
  name: CubixlesBuilderMinter
  code: verified
  code_url: https://etherscan.io/address/0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca#code
  copies: 1
  admin: '0xb0036a6092a183d80f1c0a32e73dcf304c0ac4d7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new quote signer with setQuoteSigner before moving the current quote signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca'
  file: src/builders/CubixlesBuilderMinter.sol
  lines:
  - 456
  - 460
  has: address recovered = ECDSA.recover(digest, signature);
  says: the quote is recovered with ECDSA and must match quoteSigner, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: mint1
  source: '0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca'
  file: src/builders/CubixlesBuilderMinter.sol
  line: 184
  has: _validateQuote(refs, floorsWei, quote, signature, expectedTotalFloorWei)
  says: mintBuilders validates the signed quote
  for:
  - what
- id: mint2
  source: '0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca'
  file: src/builders/CubixlesBuilderMinter.sol
  line: 231
  has: _validateQuote(refs, floorsWei, quote, signature, expectedTotalFloorWei)
  says: mintBuildersWithMetadata validates the signed quote
  for:
  - what
- id: setter
  source: '0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca'
  file: src/builders/CubixlesBuilderMinter.sol
  lines:
  - 269
  - 274
  has: function setQuoteSigner(address signer) external onlyOwner {
  says: the owner replaces the quote signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca'
  fn: quoteSigner()(address)
  is: '0x741d3e8ad3b5145cf4e4b171c2c0e829d3be2c8a'
  says: the stored quote signer at the block
  for:
  - what
- id: signercode
  code: '0x741d3e8ad3b5145cf4e4b171c2c0e829d3be2c8a'
  is: empty
  says: the quote signer has no code at the block
  for:
  - what
- id: owner
  call: '0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca'
  fn: owner()(address)
  is: '0xb0036a6092a183d80f1c0a32e73dcf304c0ac4d7'
  says: the owner that can call setQuoteSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xb0036a6092a183d80f1c0a32e73dcf304c0ac4d7'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xb0036a6092a183d80f1c0a32e73dcf304c0ac4d7'
  is: 55
  says: the owner has sent 55 transactions, so it is live
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-35ad1b49, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CubixlesBuilderMinter. Both builder mints need a quote signed by one stored key; the owner, a live
    key, can replace it with setQuoteSigner. PQ-17, INFORMATIONAL. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both builder mints require the quote to recover to quoteSigner; the live owner replaces it with setQuoteSigner; 9 minted at the block."
  claims: "8a3707fb2b970f97d000ad3b0b8647aadc91404e8e23c6c1e425217d398906bc"
related: []
---

## What happens

Both builder mint functions need a price quote signed with ECDSA by the stored quote signer, an account without code at the block. If that account takes real code, every builder mint reverts; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [verified source](https://etherscan.io/address/0x35ad1b49c956c0236adcd2e7051c3c4e78d4fcca#code) recovers the quote signature with ECDSA and reverts unless it matches quoteSigner.
- The [owner](https://etherscan.io/address/0xb0036a6092a183d80f1c0a32e73dcf304c0ac4d7), an account without code that has sent 55 transactions, can replace the signer with setQuoteSigner.

## Reviewer notes

### Mechanism

mintBuilders (line 184) and mintBuildersWithMetadata (line 231) call _validateQuote, which requires quoteSigner to be set, checks chain id, expiry, nonce and floor total, hashes the quote with EIP-712 and recovers it with OpenZeppelin ECDSA.recover (line 457); a mismatch with quoteSigner reverts with InvalidQuoteSigner (lines 458-460). There is no ERC-1271 path. setQuoteSigner (lines 269-275, onlyOwner) replaces the stored signer with any non-zero address. At block 26,438,999 quoteSigner is 0x741d3e8a...2c8a, an account without code (nonce 108); owner is 0xb0036a60...c4d7, an account without code (nonce 55); totalMinted is 9.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _validateQuote uses ECDSA.recover only (lines 456-460).
- Ruled out: a direct mint without a signature: both public mint functions call _validateQuote (lines 184, 231); no owner mint exists in the source.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all available gas, so the change breaks nothing with nobody migrating.
- Ruled out: the owner path: setQuoteSigner checks msg.sender through onlyOwner, not a signature, so it keeps working if the owner's account takes code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
