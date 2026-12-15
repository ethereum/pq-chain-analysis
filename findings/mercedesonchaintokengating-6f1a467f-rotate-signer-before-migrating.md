---
id: mercedesonchaintokengating-6f1a467f-rotate-signer-before-migrating
format: 2
title: Token-gated sale rejects vouchers once its signing admin moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signing admin moves to real code, and the owner can approve a new admin key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  name: MercedesOnchainTokenGating
  code: verified
  code_url: https://etherscan.io/address/0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b#code
  proxy_of: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  copies: 2
  family: 12968816377f0690cbfa2986e2c9d9f1
  upgradeable: 'yes'
  admin: '0x0be021e7d7cbc3d6522953949952fc4e36ec5e3f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve a new admin key with approveAdmin, and revoke the old one, before a signing admin's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  file: contracts/mojito/onchain/MercedesOnchainTokenGating.sol
  line: 212
  has: return digest.toEthSignedMessageHash().recover(list.signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isadmin
  source: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  file: contracts/mojito/onchain/MercedesOnchainTokenGating.sol
  line: 130
  has: require(isAdmin(signer), "Signature invalid or signer is not an admin");
  says: buy accepts the voucher only when the recovered signer is an admin
  for:
  - evidence-1
  - what
- id: adminfn
  source: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  file: contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol
  line: 88
  has: return (owner() == admin || _admins.contains(admin));
  says: an admin is the owner or a member of the stored admin set
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  file: contracts/mojito/onchain/MercedesOnchainTokenGating.sol
  line: 188
  has: nftTokenId = IERC721CreatorCore(_tokenContract).mintExtension(_buyer);
  says: a purchase mints an NFT to the buyer
  for:
  - what
- id: approve
  source: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  file: contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol
  lines:
  - 67
  - 72
  has: function approveAdmin(address admin) external override onlyOwner {
  says: the owner adds an admin to the set
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  file: contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol
  lines:
  - 77
  - 82
  has: function revokeAdmin(address admin) external override onlyOwner {
  says: the owner removes an admin from the set
  for:
  - action
  - evidence-2
- id: owner
  call: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  fn: owner()(address)
  is: '0x0be021e7d7cbc3d6522953949952fc4e36ec5e3f'
  says: the owner at the block
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x0be021e7d7cbc3d6522953949952fc4e36ec5e3f'
  is: 513
  says: the owner has sent 513 transactions, so its key is live
  for:
  - justification
- id: ownercode
  code: '0x0be021e7d7cbc3d6522953949952fc4e36ec5e3f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: admins
  call: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  fn: getAdmins()(address[])
  is:
  - '0xc105c15cee09c6aa4bb337577f4c3a8e2596750f'
  says: one admin is approved at the block
  for:
  - evidence-2
- id: adminnonce
  nonce: '0xc105c15cee09c6aa4bb337577f4c3a8e2596750f'
  is: 0
  says: the approved admin has sent no transaction
  for:
  - notes
- id: tryapprove
  call: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  data: '0x6d73e6690000000000000000000000002222222222222222222222222222222222222222'
  from: '0x0be021e7d7cbc3d6522953949952fc4e36ec5e3f'
  is: 0x
  says: a call from the owner to approveAdmin goes through the proxy and succeeds
  for:
  - action
  - evidence-2
- id: closed
  call: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  fn: buy((address,address,uint16,uint64,bytes))()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '0x18051bd03be4a438e27adc94702bb3b8e5592e8c'
    - 1
    - 1
    - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Sale has been Closed
  says: buy reverts because the sale's end date has passed
  for:
  - evidence-3
  - what
- id: listings
  call: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  fn: listings()(uint16,address,uint64,uint64,bool)
  is:
  - 860
  - '0x18051bd03be4a438e27adc94702bb3b8e5592e8c'
  - 1747137600
  - 1748361600
  - true
  says: the sale ran from 1747137600 to 1748361600 (2025-05-27) with a cap of 860
  for:
  - evidence-3
  - what
- id: used
  call: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  fn: tokenUsed()(uint16)
  is: 425
  says: 425 tokens were minted through the sale
  for:
  - notes
- id: reopen
  source: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  file: contracts/mojito/onchain/MercedesOnchainTokenGating.sol
  lines:
  - 250
  - 265
  has: listings = list;
  says: the owner can replace the sale settings, including its dates
  for:
  - what
- id: tryreopen
  call: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  data: '0x8a88f41d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000035c00000000000000000000000018051bd03be4a438e27adc94702bb3b8e5592e8c000000000000000000000000000000000000000000000000000000006823344000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018051bd03be4a438e27adc94702bb3b8e5592e8c'
  from: '0x0be021e7d7cbc3d6522953949952fc4e36ec5e3f'
  is: 0x
  says: a call from the owner to updateContractListings with a later end date succeeds
  for:
  - what
- id: no1271
  bytecode: '0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - notes
- id: not-extension
  call: '0x18051bd03be4a438e27adc94702bb3b8e5592e8c'
  data: '0x2928ca580000000000000000000000001111111111111111111111111111111111111111'
  from: '0x6f1a467fbb6550056ba936b0f9b81421fddd71a4'
  reverts_with: Must be registered extension
  says: 'mintExtension called by this proxy reverts: it is not a registered extension of the collection'
  for:
  - what
- id: no-extensions
  call: '0x18051bd03be4a438e27adc94702bb3b8e5592e8c'
  fn: getExtensions()(address[])
  is: []
  says: the collection has no registered extension
  for:
  - what
- id: owner-not-nft-admin
  call: '0x18051bd03be4a438e27adc94702bb3b8e5592e8c'
  fn: isAdmin(address)(bool)
  args:
  - '0x0be021e7d7cbc3d6522953949952fc4e36ec5e3f'
  is: false
  says: this contract's owner is not an admin of the collection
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
- who: r-6f1a467f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the owner cannot reopen the sale alone; this contract is no longer a registered extension
    of the NFT collection, so buy would revert in mintExtension. The card should say the sale ended on 2025-05-27
    and that reopening needs the owner to reset its dates and the collection''s admins to register it again (or
    a new collection). (the card was edited after this answer)'
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mercedes token-gated sale (proxy): buy accepts a voucher only when ECDSA recovers the owner or
    an approved admin; no ERC-1271 path. Nothing breaks unless a signing key holder moves to code: a migration notice,
    LOW to INFORMATIONAL, PQ-17. Action: the owner approves a new admin and revokes the old. Correction after the
    refuter: the card said the owner can reopen the closed sale; buy also mints through the collection''s mintExtension,
    which reverts for this proxy (no registered extension, owner not a collection admin), so the card now says reopening
    needs the owner and the collection''s admins, with those three checks added. Also shortened What happens.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "f94112769253401caa051177467355861a7096aa8fcc962c35be278a8e6dfcc7"
related: []
---

## What happens

This token-gated sale mints an NFT for a voucher signed with ECDSA by the owner or an approved admin. If that signer's account takes real code, its vouchers stop counting. The sale closed in May 2025; reopening it needs the owner and the NFT collection's admins.

## Evidence

- [buy](https://etherscan.io/address/0x9f4f4a0512c816da6f5c47b5cd3016a7fa2b033b#code) recovers the voucher's signer with ECDSA and requires it to be the owner or an approved admin.
- The [owner](https://etherscan.io/address/0x0be021e7d7cbc3d6522953949952fc4e36ec5e3f) can approve and revoke admins; one admin is approved at the block.
- A [call](https://etherscan.io/address/0x6f1a467fbb6550056ba936b0f9b81421fddd71a4) to buy fails with "Sale has been Closed": the sale ended on 2025-05-27.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (ProxyEngine) running MercedesOnchainTokenGating. buy (lines 107-160) checks the sale is active and within its dates, that msg.sender is the buyer, and that the signature is unused; getListingSigner (lines 198-213) hashes buyer, gated NFT, token id and expiry with the eth_sign prefix and recovers the signer with OpenZeppelin ECDSA. Line 130 requires isAdmin(signer), which is true for owner() or a member of the admin set (AdminControlUpgradeable line 88). The buyer must own the gated NFT; the contract burns it to 0xdEaD when it is the first gated collection and mints one NFT through mintExtension. approveAdmin and revokeAdmin (onlyOwner) change the admin set; updateContractListings (onlyOwner) replaces the sale settings, including the dates. At block 26,438,999 the owner is 0x0be0...5e3f (also the proxy admin), an account with an EIP-7702 delegation and 513 transactions; one admin, 0xc105...750f, is approved, has no code and has sent no transaction. endDate is 1748361600 (2025-05-27), so buy reverts with Sale has been Closed; 425 tokens were minted through it. A call from the owner to updateContractListings with a later end date succeeds, but buy also mints through the collection's mintExtension, which reverts for this proxy (Must be registered extension): the collection has no registered extension and this owner is not its admin, so reopening also needs the collection's admins.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the implementation's bytecode holds no isValidSignature selector, and getListingSigner only calls ECDSA recover (line 212).
- Ruled out: path closed for good: the sale is closed by date, but the live owner can reset the dates (a call to updateContractListings succeeds at the block) and the collection's admins can register the contract again, so the path is not closed for good.
- Ruled out: a signature another party already holds and relies on: a voucher carries an expiry and buy takes no payment in its code, so a buyer loses nothing locked if the signer migrates; the admin set can sign new vouchers.
- Ruled out: something breaking by itself: the recovery goes through Solidity's ecrecover with all gas, and no transaction called the contract in the 90 days to the block (dossier), so no replay was available.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
