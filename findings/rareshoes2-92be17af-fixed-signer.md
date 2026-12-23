---
id: rareshoes2-92be17af-fixed-signer
format: 2
title: Voucher mints fail for buyers if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is fixed in the contract and buyers
  cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  name: RareShoes2
  code: verified
  code_url: https://etherscan.io/address/0x92be17af955a0ea1b0fbd16450a77a93aa855075#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff5e190e1362605a39dd7a235ba69f5f14fe1430'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the system signer's account an EOA or an EIP-7702 delegation while the sale runs; replacing the key
  needs a new deployment.
evidence_level: source
checks:
- id: signer-check
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  line: 1621
  has: require(matchSigner(hash, signature), "Plz mint through website");
  says: publicSale requires the voucher signature to match the system signer or reverts
  for:
  - action
  - evidence-1
  - what
- id: match
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  line: 1666
  has: return _systemAddress == hash.toEthSignedMessageHash().recover(signature);
  says: matchSigner recovers the signer with ECDSA and compares it with the stored system key
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  line: 1363
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile only, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  lines:
  - 1607
  - 1610
  has: _systemAddress = systemAddress;
  says: the system key is written in the constructor at deployment
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: decl
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  line: 1593
  has: address private _systemAddress;
  says: the system key is a private state variable of the contract
  for:
  - evidence-3
- id: sender
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  lines:
  - 1624
  - 1627
  has: hashTransaction(msg.sender, amountBlue, amountRed, amountYellow, nonce) == hash,
  says: the signed hash names the caller, so the buyer sends the mint transaction
  for:
  - justification
  - what
- id: mintto
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  line: 1632
  has: _safeMint(msg.sender, _tokenIdCounter.current());
  says: a passing voucher mints to the caller
  for:
  - what
- id: ownmint
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  line: 1655
  has: function mint(address receiver, string memory tokenURI) external payable onlyOwner {
  says: the other mint function is owner-only and takes a receiver and a token URI
  for:
  - notes
- id: withdraw
  source: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  file: RareShoes2.sol
  line: 1688
  has: function withdrawAll(address payable to) external onlyOwner {
  says: withdrawAll is owner-only and sends the contract's ETH balance to the receiver the owner names
  for:
  - notes
- id: system
  storage: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  slot: 9
  is: '0x000000000000000000000000ff5e190e1362605a39dd7a235ba69f5f14fe1430'
  says: storage slot 9 holds the system key 0xff5e190e1362605a39dd7a235ba69f5f14fe1430 at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  fn: owner()(address)
  is: '0xff5e190e1362605a39dd7a235ba69f5f14fe1430'
  says: owner() is the same address as the system key
  for:
  - action
  - evidence-2
- id: total
  call: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  fn: totalSupply()(uint256)
  is: '636'
  says: the contract has minted 636 tokens at the block
  for:
  - action
  - evidence-2
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: syscode
  code: '0xff5e190e1362605a39dd7a235ba69f5f14fe1430'
  is: empty
  says: the system key's account has no code at the block
  for:
  - evidence-2
- id: sysnonce
  nonce: '0xff5e190e1362605a39dd7a235ba69f5f14fe1430'
  is: '136'
  says: the system key's account has sent 136 transactions, so it is live
  for:
  - notes
- id: impl
  storage: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - action
  - evidence-3
  - justification
- id: noupgrade
  selector: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  fn: upgradeTo(address)
  absent: true
  says: the upgradeTo selector is absent from the runtime code
  for:
  - evidence-3
- id: caller
  call: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  from: '0x1111111111111111111111111111111111111111'
  fn: publicSale(uint256,uint256,uint256,string,bytes32,bytes)
  args:
  - 1
  - 0
  - 0
  - nonce1
  - '0x8037636c84b586f32e69729cbce71fe37c0a39e65c158da115a0aeb292dd697d'
  - '0xad4bea3ae6b6aed3ae55aee82e2cc2a85c1ce759fc8615b62778a248c303fee52ebec9fb629eefce025f1cc618af1db86b0db03500a847af90afb88f1533b9ab1c'
  reverts_with: Plz mint through website
  says: a mint sent from an arbitrary address reaches the signer check and reverts there
  for:
  - justification
  - what
- id: matchfalse
  call: '0x92be17af955a0ea1b0fbd16450a77a93aa855075'
  fn: matchSigner(bytes32,bytes)(bool)
  args:
  - '0x8037636c84b586f32e69729cbce71fe37c0a39e65c158da115a0aeb292dd697d'
  - '0xad4bea3ae6b6aed3ae55aee82e2cc2a85c1ce759fc8615b62778a248c303fee52ebec9fb629eefce025f1cc618af1db86b0db03500a847af90afb88f1533b9ab1c'
  is: false
  says: a voucher signature by another key does not match the system key
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-92be17af, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RareShoes2 is a PQ-17 migration notice (INFORMATIONAL, liveness): publicSale mints only on an ECDSA
    voucher from the system key fixed in the constructor (slot 9, also the owner, no code, nonce 136). No ERC-1271
    path, no setter, not a proxy; the buyer sends the mint and cannot make the signer vouch, so unfixed third-party.
    Action: keep the signer an EOA or an EIP-7702 delegation while the sale runs. Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicSale mints only on an ECDSA voucher from the fixed system key; buyers submit it and cannot make the signer vouch, so unfixed third-party; all checks pass at block 26,438,999."
  claims: "9c402844e9eb7ca26d74b7beaa9d6f660550330b6b5b5d41e9131a9fcd176dad"
related: []
---

## What happens

This NFT sale mints to a buyer on a voucher naming the buyer, signed by a key fixed at deployment. It recovers the signer with ECDSA and checks it is the key. If the key's account takes real code, recovery returns nothing and vouchers fail; buyers cannot make it vouch. The sale minted 636 tokens.

## Evidence

- [publicSale and matchSigner](https://etherscan.io/address/0x92be17af955a0ea1b0fbd16450a77a93aa855075#code) recover the voucher signer with ECDSA and require it to equal the system key set in the constructor.
- The system key is also the contract's owner, an account without code; the contract has minted 636 tokens ([contract](https://etherscan.io/address/0x92be17af955a0ea1b0fbd16450a77a93aa855075)).
- No function replaces the system key; the address is not a proxy ([contract](https://etherscan.io/address/0x92be17af955a0ea1b0fbd16450a77a93aa855075#code)).

## Reviewer notes

### Mechanism

RareShoes2 is a flattened OpenZeppelin 4.x ERC721URIStorage/Ownable/EIP712 contract (lines 1586-1695). publicSale (1612-1653) requires matchSigner(hash, signature) (1621). matchSigner (1665-1667) returns _systemAddress == hash.toEthSignedMessageHash().recover(signature); ECDSA.recover (1296-1301) calls tryRecover (1340-1369), which calls the ecrecover precompile at line 1363 with no ERC-1271 branch and reverts on a zero address (1364-1366, 1219). publicSale also requires a fresh nonce, an unredeemed caller, and hashTransaction(msg.sender, amounts, nonce) == hash (1622-1627); hashTransaction (1669-1682) packs msg.sender, amounts, nonce and this address, so each voucher names its buyer, and passing mints to msg.sender (1631-1650). _systemAddress is declared at 1593 and written only in the constructor (1609); no function assigns it. At block 26,438,999, slot 9 and owner() are the same account without code, 0xff5e190e1362605a39dd7a235ba69f5f14fe1430 (nonce 136); the contract holds 0 ETH and totalSupply is 636. Under EIP-8151, once that account has real code, ecrecover returns nothing and publicSale fails for buyers; the buyer sends the transaction and cannot make the signer's account vouch, so the amended text does not cover it: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: matchSigner calls ECDSA.recover only (1666), whose tryRecover calls the ecrecover precompile (1363); no isValidSignature call is on the path.
- Ruled out: a setter or upgrade: _systemAddress appears in the source only at 1593, 1609 and 1666; the EIP-1967 slot is zero and upgradeTo is absent.
- Ruled out: the empty recovery matching the key: slot 9 holds 0xff5e190e1362605a39dd7a235ba69f5f14fe1430 at the block, not zero, so a recovery returning nothing fails the comparison.
- Ruled out: an unused implementation or a closed sale: not a proxy, its own code runs, 636 tokens minted; publicSale has no pause, close or time gate (1612-1653).
- Ruled out: a signature another party relied on (rated re-check): the voucher is checked in the same call that mints (1621); nothing shows an earlier act in reliance.
- Ruled out: a fixed gas amount or a failing transaction with nobody migrating: line 1363 is the plain ecrecover builtin with no gas cap; the dossier holds no replay.
- Ruled out: a direct path for buyers: the other mint, mint(receiver, tokenURI) (1655), is onlyOwner; the owner is the same key holder and can mint by hand, but a buyer cannot call it.
- Ruled out: funds locked: publicSale reverts on a failed check, so no ETH moves; the contract holds 0 ETH, and withdrawAll (1688-1690) is onlyOwner.
- Ruled out: the key today: no code at the block, nonce 136, so its vouchers pass; an EIP-7702 delegation still recovers under EIP-8151, only real code stops it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
