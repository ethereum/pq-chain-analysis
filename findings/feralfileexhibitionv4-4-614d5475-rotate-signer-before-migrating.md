---
id: feralfileexhibitionv4-4-614d5475-rotate-signer-before-migrating
format: 2
title: Feral File artwork sale stops if its sale signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Sales break only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  name: FeralfileExhibitionV4_4
  code: verified
  code_url: https://etherscan.io/address/0x614d5475fe81ef4b6dd8093b5c73efeee03167e0#code
  copies: 1
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the sale signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  file: contracts/ECDSASigner.sol
  line: 27
  has: address reqSigner = ECDSA.recover(
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: compare
  source: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  file: contracts/ECDSASigner.sol
  line: 33
  has: return reqSigner == _signer;
  says: the recovered address must equal the one stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  file: contracts/ECDSASigner.sol
  line: 38
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy-sig
  source: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  file: contracts/FeralfileArtworkV4_1.sol
  line: 113
  has: if (!isValidSignature(message, r_, s_, v_)) {
  says: buyArtworks reverts when the signature check fails
  for:
  - evidence-1
  - what
- id: owner
  call: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  fn: owner()(address)
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the owner who can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  min: 576
  says: the owner is a key that has sent transactions, so it is live
  for:
  - action
  - justification
- id: signer
  call: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the stored sale signer at the block
  for:
  - notes
- id: signer-code
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the signer has no code yet, so it signs today
  for:
  - notes
- id: selling
  call: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  fn: selling()(bool)
  is: true
  says: the sale is open at the block
  for:
  - what
- id: stock
  call: '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x614d5475fe81ef4b6dd8093b5c73efeee03167e0'
  is: 63
  says: the contract holds 63 of its own tokens for sale
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-614d5475, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: buyArtworks reverts unless ECDSA recovery equals the stored signer (FeralfileArtworkV4_1.sol 113, ECDSASigner.sol 27-33), setSigner is owner-only (38) and the owner is a live key, the signer has no code, and selling() is true with 63 of its own tokens held for sale."
  claims: "4d385ad4e18e9d230e6b32bd130bc699da5a577b595c0260dd80896a0bff75ba"
related: []
---

## What happens

This artwork contract sells the NFTs it holds through buyArtworks, which accepts a sale only when one stored signer key signed it with ECDSA. If that signer's account takes real code, every sale fails; an EIP-7702 delegation keeps working, and the owner can replace the signer.

## Evidence

- [buyArtworks](https://etherscan.io/address/0x614d5475fe81ef4b6dd8093b5c73efeee03167e0#code) reverts unless the recovered address equals the stored signer; setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

buyArtworks (FeralfileArtworkV4_1.sol, lines 92-140) requires _selling (line 98), then hashes chainid, the contract address and the sale data and calls isValidSignature (line 113). isValidSignature (ECDSASigner.sol, lines 21-34) recovers the signer with OpenZeppelin ECDSA.recover over the eth-signed hash and returns reqSigner == _signer; there is no ERC-1271 branch. setSigner (line 38) is onlyOwner and replaces _signer with any non-zero address. At the block the sale is open (selling() true, mintable() false), the contract holds 63 of 165 tokens, the signer is 0xbeb9f810862c40a144925f568b1853d72acc492f (no code, nonce 25,740) and the owner is 0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6 (no code, nonce 576), so the owner is a live key. Under EIP-8151 a signer with real code recovers nothing and every buyArtworks reverts with InvalidSignature; the owner can still pause the sale or move the unsold tokens out with stopSaleAndTransfer (FeralfileArtworkV4.sol, lines 265-300), so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature has none (ECDSASigner.sol, lines 21-34).
- Ruled out: a rechecked signature (another party acting on it before the check): the buyer pays in the same transaction that checks the signature, so a failed check returns everything.
- Ruled out: funds locked: the owner can stop the sale and transfer the unsold tokens out (stopSaleAndTransfer, onlyOwner), and the owner is a live EOA.
- Ruled out: the vault path (payByVaultContract) calls the vault contract 0x455464f0d369dac13002e81e9fab857f6ad21795, which may check the signature itself; that is the vault's own row, not this card.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas; no replay of this family is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
