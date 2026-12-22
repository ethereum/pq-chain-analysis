---
id: feralfileexhibitionv4-3-81c882c5-rotate-signer-before-migrating
format: 2
title: Feral File CRAWL sale signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Sales stop if the signer takes real code; the owner can replace the signer or take back unsold artworks.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  name: FeralfileExhibitionV4_3
  code: verified
  code_url: https://etherscan.io/address/0x81c882c59799ea442317d020c39174aaaa8d7fc7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  file: contracts/ECDSASigner.sol
  line: 27
  has: address reqSigner = ECDSA.recover(
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: compare
  source: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  file: contracts/ECDSASigner.sol
  line: 33
  has: return reqSigner == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  file: contracts/ECDSASigner.sol
  lines:
  - 38
  - 41
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: buy-sig
  source: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  file: contracts/FeralfileArtworkV4_1.sol
  lines:
  - 113
  - 115
  has: if (!isValidSignature(message, r_, s_, v_)) {
  says: buyArtworks reverts unless the signature is valid
  for:
  - evidence-1
  - what
- id: stop-transfer
  source: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 265
  - 268
  has: function stopSaleAndTransfer(
  says: the owner can send the unsold tokens out without a signature
  for:
  - justification
  - whose
- id: owner
  call: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  fn: owner()(address)
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the contract has a set owner
  for:
  - action
  - justification
- id: owner-eoa
  nonce: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  min: 576
  says: the owner key has sent transactions, so it is live
  for:
  - action
  - justification
- id: signer
  call: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the signer has no code today, so it still recovers
  for:
  - what
- id: selling
  call: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  fn: selling()(bool)
  is: 'true'
  says: the sale is open at the block
  for:
  - what
- id: held
  call: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  is: '277'
  says: the contract holds 277 unsold artworks for sale
  for:
  - what
  - whose
- id: name
  call: '0x81c882c59799ea442317d020c39174aaaa8d7fc7'
  fn: name()(string)
  is: CRAWL
  says: the collection's name is CRAWL
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-81c882c5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Feral File CRAWL buyArtworks needs an ECDSA signature from the stored
    signer, which the live owner can replace (setSigner); unsold artworks still move via stopSaleAndTransfer. Same
    signer as the FeralfileVault card 0x455464f0. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyArtworks reverts unless recovery equals stored signer, owner setSigner; state stated: selling open, signer code-less, 277 artworks held"
  claims: "be605b3cb9d70b4f467eb57ce28d332e767c538ecf4b0dfd28f0d4cbd0d3fad1"
related: []
---

## What happens

The CRAWL collection sells the artworks it holds when the stored signer signed the sale data with ECDSA. The sale is open and the signer has no code today. If the signer's account takes real code, every purchase reverts; an EIP-7702 delegation keeps working.

## Evidence

- [buyArtworks](https://etherscan.io/address/0x81c882c59799ea442317d020c39174aaaa8d7fc7#code) reverts unless the signature recovers to the stored signer; the owner can change it with setSigner.

## Reviewer notes

### Mechanism

buyArtworks (FeralfileArtworkV4_1.sol, lines 92-183) requires _selling and a token balance, validates the sale data (expiry), optionally has the vault pay, hashes chain id, this address and the sale data, and reverts with InvalidSignature unless isValidSignature (ECDSASigner.sol, lines 21-34) returns true: ECDSA.recover over the eth-signed hash, compared with the stored _signer. It then transfers the listed tokens from the contract to the destination and pays revenue shares. setSigner (lines 38-41) is onlyOwner. At block 26,438,999: signer 0xbeb9f810862c40a144925f568b1853d72acc492f (no code, nonce 25,740), owner 0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6 (no code, nonce 576), selling() true, mintable() false, the contract holds 277 of its own tokens and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares the ECDSA-recovered address (ECDSASigner.sol lines 27-33).
- Ruled out: path closed: selling() is true and the contract holds 277 unsold tokens at the block; the owner can pause or resume the sale.
- Ruled out: locked artworks: stopSaleAndTransfer (lines 265-299) lets the owner send the unsold tokens out without any signature.
- Ruled out: fixed gas: the recovery uses OpenZeppelin ECDSA, which calls the precompile with the call's full gas.
- Ruled out: a rechecked signature: the sale signature is used once, at purchase, by the buyer who submits it; nothing holds it for a later check.
- Ruled out: the vault path (payByVaultContract) checks the same signer in the separate FeralfileVault card at 0x455464f0d369dac13002e81e9fab857f6ad21795.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
