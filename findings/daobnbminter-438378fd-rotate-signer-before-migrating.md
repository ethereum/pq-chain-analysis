---
id: daobnbminter-438378fd-rotate-signer-before-migrating
format: 2
title: DAOBnB presale signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a listed signer's account moves to real code; the owner can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  name: DAOBnBMinter
  code: verified
  code_url: https://etherscan.io/address/0x438378fdf26fd3cdbd5ef58618cc79e604fffff7#code
  copies: 1
  admin: '0x6ab6b9c8ed19a464722198e8f4ef113e10c298b8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with updatePreSaleListSignatureAddresses before a listed signer's account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  file: DAOBnBMinter.sol
  line: 1922
  has: address signer = messageHash.recover(signature);
  says: mintPreSale recovers the presale approval with ECDSA
  for:
  - evidence-1
  - what
- id: inset
  source: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  file: DAOBnBMinter.sol
  line: 1924
  has: require(preSaleListSignatureAddresses[signer], 'Signature invalid');
  says: the recovered address must be in the stored signer list
  for:
  - evidence-1
  - what
- id: zero
  source: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  file: DAOBnBMinter.sol
  line: 1733
  has: if (signer == address(0)) {
  says: a recovery that returns nothing makes recover revert
  for:
  - what
- id: rotate
  source: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  file: DAOBnBMinter.sol
  lines:
  - 1970
  - 1977
  has: preSaleListSignatureAddresses[_preSaleListSignatureAddresses[i]] = allowed;
  says: the owner-only updatePreSaleListSignatureAddresses sets or clears signer keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flip
  source: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  file: DAOBnBMinter.sol
  line: 1991
  has: function flipPreSaleState() external onlyOwner {
  says: the owner turns the presale on or off
  for:
  - what
- id: presale-off
  call: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  fn: preSaleIsActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - evidence-2
  - what
- id: sale-off
  call: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  fn: saleIsActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  fn: owner()(address)
  is: '0x6ab6b9c8ed19a464722198e8f4ef113e10c298b8'
  says: the owner who can list signers and reopen the sales
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x6ab6b9c8ed19a464722198e8f4ef113e10c298b8'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x6ab6b9c8ed19a464722198e8f4ef113e10c298b8'
  min: 1167
  says: the owner key has sent 1,167 transactions, so it is live
  for:
  - justification
  - what
- id: minter
  call: '0x0cc86da640878dbcf54d0f090a51f9c1c85aa42c'
  fn: minters(address)(bool)
  args:
  - '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  is: true
  says: the NFT contract still lets this minter mint
  for:
  - what
- id: nft-name
  call: '0x0cc86da640878dbcf54d0f090a51f9c1c85aa42c'
  fn: name()(string)
  is: DAOBnB
  says: the NFT this minter mints is named DAOBnB
  for:
  - what
- id: left
  call: '0x0cc86da640878dbcf54d0f090a51f9c1c85aa42c'
  fn: silverCardsLeft()(uint256)
  is: 495
  says: 495 silver cards are left, above the 21 reserved
  for:
  - what
- id: nft-slot
  storage: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  slot: '0x1'
  is: '0x0010000100020001000200000cc86da640878dbcf54d0f090a51f9c1c85aa42c'
  says: the minter's nftContract (low 20 bytes of slot 1) is 0x0cc86da640878dbcf54d0f090a51f9c1c85aa42c
  for:
  - what
- id: reserved
  call: '0x438378fdf26fd3cdbd5ef58618cc79e604fffff7'
  fn: reservedSilverCards()(uint16)
  is: 21
  says: 21 silver cards are held back from sale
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
- who: r-438378fd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (signer list not established on the card): DAOBnB presale needs a listed
    signer''s ECDSA signature; owner can update the list. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "bd344554d3cb974e35ee3fcef63bfbbd9c9cbc5a11db9dec382601d4f0ad2ea0"
related: []
---

## What happens

This minter sells DAOBnB cards; its presale admits a buyer when a key in the owner's signer list signs for it. Both sales are off at this block, and the owner can reopen them. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [mintPreSale](https://etherscan.io/address/0x438378fdf26fd3cdbd5ef58618cc79e604fffff7#code) recovers the signature with ECDSA and requires the signer to be in the stored signer list.
- [updatePreSaleListSignatureAddresses](https://etherscan.io/address/0x438378fdf26fd3cdbd5ef58618cc79e604fffff7#code) lets the owner add or remove signer keys; both sale flags read false.

## Reviewer notes

### Mechanism

mintPreSale (lines 1881-1935) requires preSaleIsActive and not saleIsActive, then, unless the caller is in preSaleListedAddresses or already used the given nonce, builds an eth-signed message of the nonce or the caller, recovers it with OpenZeppelin ECDSA.recover (line 1922, which reverts on a zero result at line 1733) and requires preSaleListSignatureAddresses[signer] (line 1924). updatePreSaleListSignatureAddresses (lines 1970-1977, onlyOwner) sets or clears any signer key. flipPreSaleState and flipSaleState (lines 1991-1997, onlyOwner) toggle the sales. Under EIP-8151 a listed signer whose account has real code recovers nothing, so recover reverts and the presale refuses that signer's approvals; the owner, an EOA with 1,167 transactions, can list a new key. The minter is still a minter of the DAOBnB NFT and cards remain beyond the reserve (495 silver left, 21 reserved).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintPreSale only compares the recovered address with the list (lines 1919-1929).
- Ruled out: a path closed for good: both sales are off, but the owner is an EOA (no code, nonce 1,167) and flipPreSaleState is onlyOwner, the minter is still enabled on the NFT, and cards remain.
- Ruled out: a buyer locked out: the owner can list a buyer directly (updatePreSaleListedAddresses, lines 1982-1989), which skips the signature, and the public mint (lines 1937-1965) needs no signature.
- Ruled out: a rated issue: the recovery uses OpenZeppelin ECDSA with all gas forwarded; no fixed gas amount; the approval is checked when the buyer mints, so no third party already acted on it.
- Ruled out: the owner's own functions: they are direct calls checked by msg.sender, not signatures.

### Questions

- Which addresses are in preSaleListSignatureAddresses at block 26,438,999? The mapping emits no event; the constructor arguments of the creation transaction and any updatePreSaleListSignatureAddresses calls would show them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
