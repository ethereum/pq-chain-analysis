---
id: tarotcards-e7801065-rotate-signer-before-migrating
format: 2
title: "TarotCards signed claims, mints and redemptions stop if its signer takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the quote signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  name: "TarotCards"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe7801065a91aa8e472dffe893dfb29d2c3d4798a#code
  proxy_of:
  copies: 1
  family: "0x34a06b45f585829d2a4665f37a9c4588d93894776947d303d70363a83f2662ab"
  upgradeable: "no"
  admin: "0x710028a55e9c7170f2ba5b95ddcd73f7a1da9f53"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Set another quote signer through the sale controller's setQuoteSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: claim-signer
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  line: 492
  has: "if (ECDSA.recoverCalldata(digest, signature) != quoteSigner) revert InvalidAuthorization();"
  says: _checkSignature requires a signature that recovers with ECDSA to the stored quoteSigner
  for: [what, evidence-1, justification]
- id: claim-uses
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  line: 355
  has: "_checkSignature(_hashTypedDataV4(keccak256(abi.encode(CLAIM_TYPEHASH, recipient, tokenId, deadline))), signature);"
  says: claim and claimTo pass their quote through _checkSignature
  for: [what, evidence-1]
- id: mint-uses
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  lines: [173, 175]
  has: "MINT_TYPEHASH, quote.recipient, keccak256(abi.encode(cardIds)), quote.authorizationId, quote.deadline"
  says: mintToAuthorized passes its quote through _checkSignature
  for: [what, evidence-1]
- id: redeem-uses
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  line: 201
  has: "_checkSignature(_redemptionDigest(inputCardIds, outputCardIds, receiptIds, quote), signature);"
  says: redeem passes its quote through _checkSignature
  for: [what, evidence-1]
- id: no-erc1271
  bytecode: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, notes]
- id: no-erc1271-shifted
  bytecode: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  has: "0b135d3f"
  absent: true
  says: the code holds no ERC-1271 selector in the shifted form either
  for: [what, notes]
- id: signer
  call: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  fn: quoteSigner()(address)
  is: "0xef2dce4856be44b2061251c0286791d0e66331e9"
  says: the stored quote signer at the block
  for: [what, notes]
- id: signer-code
  code: "0xef2dce4856be44b2061251c0286791d0e66331e9"
  is: empty
  says: the quote signer has no code, so an ECDSA key controls it
  for: [what, notes]
- id: signer-nonce
  nonce: "0xef2dce4856be44b2061251c0286791d0e66331e9"
  is: 0
  says: the quote signer has never sent a transaction; it signs off chain
  for: [notes]
- id: minting-open
  call: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  fn: mintingPaused()(bool)
  is: false
  says: claims and mints are not paused at the block
  for: [what, notes]
- id: redemptions-open
  call: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  fn: redemptionsPaused()(bool)
  is: false
  says: redemptions are not paused at the block
  for: [what, notes]
- id: signer-set
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  lines: [285, 288]
  has: "function setQuoteSigner(address signer) external onlyOwner {"
  says: the owner rotates the quote signer
  for: [evidence-2, justification, action]
- id: owner
  call: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  fn: owner()(address)
  is: "0x710028a55e9c7170f2ba5b95ddcd73f7a1da9f53"
  says: the owner is the DMXSaleControllerV2 contract, verified on Sourcify
  for: [evidence-2, action]
- id: controller-rotate
  source: "0x710028a55e9c7170f2ba5b95ddcd73f7a1da9f53"
  file: src/DMXSaleControllerV2.sol
  lines: [210, 212]
  has: "collection.setQuoteSigner(signer);"
  says: the sale controller forwards setQuoteSigner from its own owner
  for: [evidence-2, justification, action]
- id: controller-owner
  call: "0x710028a55e9c7170f2ba5b95ddcd73f7a1da9f53"
  fn: owner()(address)
  is: "0xd58d143ca63d9baccc33fdf69ea203f59c58ae93"
  says: the sale controller's owner
  for: [evidence-2, notes]
- id: controller-owner-live
  nonce: "0xd58d143ca63d9baccc33fdf69ea203f59c58ae93"
  min: 1
  says: the controller's owner has sent transactions, so the rotation can be made
  for: [justification, notes]
- id: mintto-owner-only
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  line: 159
  has: "function mintTo(address recipient, uint256[] calldata cardIds) external onlyOwner nonReentrant {"
  says: the unsigned mint is for the owner only, not for the quote signer's key
  for: [notes]
- id: whose
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  line: 431
  has: "config.totalReceived += msg.value;"
  says: redemption fees paid in are booked to a config whose receivers the owner registers
  for: [whose]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim, mintToAuthorized and redeem reach _checkSignature (src/TarotCards.sol:492), ECDSA-only to stored quoteSigner; setQuoteSigner via live controller owner; nothing paused"
  claims: "43a7d3ad39f7a4b2ed911e7df83d6b1e8f4cd048d9a0aa9d15f033756f1b7b16"
related: []
---

## What happens

This NFT contract lets users claim, mint and redeem cards with a quote signed by one stored signer key, checked with ECDSA only. If that signer's account takes real code, every such quote fails until the owner sets another signer; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xe7801065a91aa8e472dffe893dfb29d2c3d4798a#code), used by claims, authorized mints and redemptions, requires the signature to recover to the stored quoteSigner.
- [setQuoteSigner](https://etherscan.io/address/0xe7801065a91aa8e472dffe893dfb29d2c3d4798a#code) replaces the signer; the owner is a [sale controller](https://etherscan.io/address/0x710028a55e9c7170f2ba5b95ddcd73f7a1da9f53#code) whose own owner can call it.

## Reviewer notes

### Mechanism

claim and claimTo check a quote-signer signature over the token id and deadline before minting the claimed card; mintToAuthorized checks a MINT_TYPEHASH signature over the recipient, card ids, authorization id and deadline, and marks the authorization used; redeem (line 201) checks a REDEMPTION_TYPEHASH signature over the wallet (the caller), recipient, input, output and receipt ids, order id, fee, deadline and config id, then burns the inputs and mints the outputs. All three reach _checkSignature (line 492), which requires ECDSA.recoverCalldata(digest, signature) to return the stored quoteSigner; there is no ERC-1271 path. setQuoteSigner (onlyOwner) rotates it. The owner is DMXSaleControllerV2 0x7100…9f53, whose setQuoteSigner (lines 210-212, onlyOwner) forwards the call; its owner is 0xd58d…ae93. Under EIP-8151 a quote signer whose account has real code is not recovered, so those paths revert InvalidAuthorization until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 337 of the post-snapshot rows (#465 scan, #527 file, task #535), family `34a06b45`, 1 address of the sweep runs this code.
- Block 26,590,000 (confirmer): quoteSigner 0xef2d…31e9 has no code and nonce 0 (never sent a transaction; presumed live). mintingPaused and redemptionsPaused are both false, so all three signed paths are open. Balance 0; redemptionConfigCount 0, so no fee receiver is registered yet. The controller's owner 0xd58d…ae93 has no code and nonce 79; pendingOwner is empty on both contracts. No EIP-1967 implementation slot; the code holds no ERC-1271 selector.
- Pattern: no function lets the quote signer's key do the same acts directly. mintTo (line 159) is onlyOwner and is the controller's sale path (buy), not the signer's; claims and redemptions have no unsigned twin. So the stored, rotatable signer key decides, as in the fixed-signer pattern, not a signed shortcut.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): added redeem, which redemptionsPaused (false) leaves open and the card had left out; dropped "the direct mintTo keeps working" (owner only, not the signer's twin); named the sale controller as the owner that rotates the signer, with its source and owner; set whose to operator; added signer, pause, ERC-1271 and owner checks; split Evidence into two bullets.
