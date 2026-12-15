---
id: redshillizdropsimplerc1155-2015dbe7-rotate-signer-before-migrating
format: 2
title: RedShilliz drop mints stop if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints need the stored signer's ECDSA signature; the owner can replace that signer before it moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  name: RedShillizDropsImplERC1155
  code: verified
  code_url: https://etherscan.io/address/0x2015dbe728c1c52be92929f7042bf45e9182da27#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd57ffd8e60912b0370f192058c00dedfed106612'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the designated signer with setDesignatedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  file: utils/RedShillizDropsImplERC1155.sol
  line: 207
  has: _validateCall(mintInfo, false);
  says: mintTokens validates each mint's signed data before minting
  for:
  - what
- id: validate
  source: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  file: utils/RedShillizDropsImplERC1155.sol
  line: 70
  has: if (getSigner(signedData) != designatedSigner) revert InvalidSigner();
  says: the recovered signer must equal the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  file: utils/RedShillizDropsImplERC1155.sol
  line: 381
  has: return ECDSA.recover(digest, _signer.signature);
  says: the signer is recovered with ECDSA
  for:
  - justification
  - what
- id: rotate
  source: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  file: utils/RedShillizDropsImplERC1155.sol
  lines:
  - 256
  - 258
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner {
  says: the owner replaces the designated signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sales
  source: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  file: utils/RedShillizDropsImplERC1155.sol
  lines:
  - 115
  - 117
  has: function createSaleConditions(
  says: the owner creates sale conditions
  for:
  - what
- id: owner
  call: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  fn: owner()(address)
  is: '0xd57ffd8e60912b0370f192058c00dedfed106612'
  says: the owner that can set the signer and sales
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xd57ffd8e60912b0370f192058c00dedfed106612'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xd57ffd8e60912b0370f192058c00dedfed106612'
  is: 105
  says: the owner key has sent 105 transactions, so it is live
  for:
  - action
  - justification
  - what
- id: signer-unset
  call: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  fn: designatedSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - what
- id: no-groups
  call: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  fn: groupId()(uint8)
  is: 0
  says: no sale conditions were ever created
  for:
  - what
- id: never-minted
  call: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  fn: getTotalUniqueTokenIds()(uint256)
  is: 0
  says: no token id was ever minted
  for:
  - what
- id: supply-guard
  source: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  file: utils/RedShillizDropsImplERC1155.sol
  lines:
  - 197
  - 201
  has: revert MaxSupplyReached();
  says: mints beyond maxTokenIds revert before any signature is checked
  for:
  - what
- id: set-supply
  source: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  file: utils/RedShillizDropsImplERC1155.sol
  lines:
  - 241
  - 244
  has: external onlyOwner {
  says: setMaxSupply is owner-only
  for:
  - what
- id: supply-zero
  storage: '0x2015dbe728c1c52be92929f7042bf45e9182da27'
  slot: 4
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: supplySettings (maxTokenIds) and groupId are all zero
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
reviews: []
related: []
---

## What happens

This ERC-1155 drop mints only with an ECDSA signature from its stored signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is dormant: no signer, sale or supply cap is set and nothing was minted; its owner can set all three.

## Evidence

- [_validateCall](https://etherscan.io/address/0x2015dbe728c1c52be92929f7042bf45e9182da27#code) reverts unless the recovered signer equals designatedSigner, which the owner sets with setDesignatedSigner.

## Reviewer notes

### Mechanism

mintTokens (lines 172-239) calls _validateCall (lines 64-109) for each mint; it requires msg.sender to be the userAddress in the signed data and getSigner(signedData) to equal designatedSigner. getSigner calls _verify (lines 377-382), which hashes the EIP-712 struct and calls OpenZeppelin ECDSA.recover, which reverts on a zero result. setDesignatedSigner (lines 256-258, onlyOwner) replaces the signer. At the block designatedSigner is zero, groupId is 0 (no sale conditions, so saleEndTime 0 makes every mint revert SaleOver), and getTotalUniqueTokenIds is 0, which mintTokens increments on every new token id, so no mint ever succeeded. The owner, a plain account with nonce 105, can call setDesignatedSigner, setMaxSupply and createSaleConditions to open minting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _validateCall compares only the ECDSA recovery with designatedSigner (line 70), and the source has no isValidSignature.
- Ruled out: a mint without a signature: mintTokens is the only function that calls _mint, and it always runs _validateCall (line 207).
- Ruled out: a fixed gas amount: recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas to the precompile.
- Ruled out: path closed for good: the signer is unset, but the owner is a live plain account (no code, nonce 105) and setDesignatedSigner is onlyOwner with no other guard, so the path can be opened.
- Ruled out: copies: runs.tsv lists no proxy, clone or direct copy running this code, and copies_at_block.tsv has no entry for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
