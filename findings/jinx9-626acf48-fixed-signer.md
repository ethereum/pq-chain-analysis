---
id: jinx9-626acf48-fixed-signer
format: 2
title: JINX9 presale mints stop if its fixed whitelist signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; minters cannot make it vouch, and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  name: JINX9
  code: verified
  code_url: https://etherscan.io/address/0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4fe3bd135101cc16263e0925d229f2333b54e16'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code while the presale can reopen, or deploy a new contract
  with another signer.
evidence_level: source
checks:
- id: decl
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  line: 1518
  has: address private whitelistVerify = 0xbF3e689B25F460F695FC5a6715aA9c74de79e52F;
  says: the contract stores one whitelist signer, 0xbF3e689B25F460F695FC5a6715aA9c74de79e52F, set in the declaration
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot
  storage: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  slot: '0x13'
  is: '0x000000000000000000000000bf3e689b25f460f695fc5a6715aa9c74de79e52f'
  says: the stored whitelist signer is 0xbF3e689B25F460F695FC5a6715aA9c74de79e52F at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintwl
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  lines:
  - 1535
  - 1547
  has: function mintPresaleWL(uint256 _quantity, uint256 id, bytes memory signature) public payable {
  says: mintPresaleWL is a public payable presale mint that takes a voucher signature
  for:
  - evidence-1
  - what
- id: compare
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  line: 1541
  has: require(check(id,signature) == whitelistVerify, "You are not whitelisted.");
  says: a presale mint accepts the voucher only when the recovered address equals the whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: ogcompare
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  lines:
  - 1549
  - 1575
  has: require(check(id,signature) == whitelistVerify, "You are not whitelisted.");
  says: mintPresaleOG and mintPresaleWL_OG apply the same check to the recovered signer
  for:
  - evidence-1
  - what
- id: verify
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  line: 1595
  has: return ECDSA.recover(digest, signature);
  says: the voucher check recovers the signer with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  lines:
  - 1598
  - 1603
  has: return _hashTypedDataV4(keccak256(abi.encode(
  says: _hash builds the EIP-712 typed-data digest of the voucher id
  for:
  - notes
- id: ecdsa-zero
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  lines:
  - 1359
  - 1362
  has: if (signer == address(0)) {
  says: OpenZeppelin's ECDSA treats a zero recovery as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  line: 1217
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when the recovery is invalid
  for:
  - what
- id: caller
  call: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: mintPresaleWL(uint256,uint256,bytes)
  args:
  - 1
  - 1
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Reaching max supply
  says: mintPresaleWL from an ordinary address reaches the supply-cap check, so minters send the mint call that
    checks the voucher
  for:
  - justification
  - what
- id: priv
  call: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: privateSaleOpen()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - evidence-3
  - what
- id: pub
  call: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: publicSaleOpen()(bool)
  is: true
  says: the public sale flag is on at the block
  for:
  - notes
- id: supply
  call: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: totalSupply()(uint256)
  is: '999'
  says: 999 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: max
  call: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: maxSupply()(uint256)
  is: '999'
  says: the supply cap is 999 at the block, so all tokens are minted
  for:
  - evidence-3
  - what
- id: price
  call: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: price()(uint256)
  is: '0'
  says: the mint price is zero at the block
  for:
  - notes
- id: owner
  call: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: owner()(address)
  is: '0xe4fe3bd135101cc16263e0925d229f2333b54e16'
  says: the owner that can reopen the presale is 0xe4fe3bd135101cc16263e0925d229f2333b54e16
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0xe4fe3bd135101cc16263e0925d229f2333b54e16'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xe4fe3bd135101cc16263e0925d229f2333b54e16'
  is: 191
  says: the owner account has sent 191 transactions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signercode
  code: '0xbf3e689b25f460f695fc5a6715aa9c74de79e52f'
  is: empty
  says: the whitelist signer account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0xbf3e689b25f460f695fc5a6715aa9c74de79e52f'
  is: 0
  says: the whitelist signer has never sent a transaction; it signs vouchers off chain
  for:
  - evidence-2
- id: toggle
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  lines:
  - 1642
  - 1644
  has: function toggleWLSale() public onlyOwner() {
  says: the owner can flip the presale flag with toggleWLSale
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setcap
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  lines:
  - 1635
  - 1637
  has: function setmaxSupply(uint256 _supply) public onlyOwner() {
  says: the owner can raise the supply cap with setmaxSupply
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setprice
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  lines:
  - 1625
  - 1627
  has: function setPrice(uint256 _price) public onlyOwner() {
  says: the owner can set the mint price with setPrice
  for:
  - action
- id: eip1967
  storage: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - action
- id: noupgrade
  selector: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo function
  for:
  - action
- id: noupgrade2
  selector: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime has no upgradeToAndCall function
  for:
  - action
- id: no1271
  selector: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature function
  for:
  - notes
- id: no1271legacy
  selector: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime has no legacy isValidSignature function
  for:
  - notes
- id: code
  code: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  is: contract
  bytes: 11479
  says: the address holds 11,479 bytes of contract code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: mintnft
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  lines:
  - 1524
  - 1533
  has: function mintNFT(uint256 _quantity) public payable {
  says: mintNFT is the public-sale mint that needs no signature
  for:
  - notes
- id: wlflag
  source: '0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce'
  file: JINX9.sol
  line: 1540
  has: require(privateSaleOpen, "Private Sale Not Started Yet!");
  says: each presale mint requires the private sale flag to be on
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-626acf48, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/unfixed: PQ-17 is Fixed by: vouch and the card carries no unfixed; minters, not the signer,
    send the checking call (mintPresaleWL/OG/WL_OG are public payable and mint to msg.sender) and never call the
    signer, so the signer''s code cannot have run first to vouch; per the lead''s 12-20 ruling unfixed: no-vouch
    is required, and third-party does not fit because the minter who loses is the sender.; what-2: ''unless its
    code vouches in the transaction'' implies the amended text covers the mint, bu (the card was edited after this
    answer)'
- who: reader-194, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: JINX9 (verified, not a proxy): mintPresaleWL/OG/WL_OG (JINX9.sol 1535-1575) are public payable
    presale mints; each requires privateSaleOpen, then check(id, signature) == whitelistVerify (1541, 1555, 1569),
    where check/_verify (1589-1596) hashes only the id (1598-1603) and returns ECDSA.recover (1595); the mint sends
    tokens to msg.sender and marks voucherIds[id]. whitelistVerify 0xbF3e689B25F460F695FC5a6715aA9c74de79e52F is
    stored at declaration (line 1518, slot 19) with no function assigning it; not a proxy, no upgrade. The minter
    sends the call and the signer''s account is not called, so its code cannot run first to vouch: PQ-17 INFORMATIONAL
    migration notice, impact liveness, unfixed no-vouch under the lead''s ruling of 12-20 on #3673 and PQ-17''s
    service ruling. At the block privateSaleOpen is false, totalSupply 999 equals maxSupply 999, price 0; owner
    0xe4fe3bd135101cc16263e0925d229f2333b54e16 has no code, nonce 191, and can reopen with toggleWLSale, setmaxSupply,
    setPrice; the signer has no code and nonce 0. Corrected after refuter r-626acf48 objected that minters, not
    the signer, send the checking call and the card must carry unfixed: no-vouch: followed; added unfixed: no-vouch,
    reworded what-2 and justification, and updated the caller check. Fix: keep the whitelist signer''s account free
    of real code while the presale can reopen, or deploy a new contract with another signer.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 card holds: presale mints compare ECDSA recovery of the id-only voucher with whitelistVerify; minter sends the call so no-vouch holds; 999/999 minted, live owner can reopen."
  claims: "868ac76b59161f3dd4712f171d5318d2a2195d0b1b330eb8b0740c05ec340012"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Minters submit the voucher and lose the mint; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "5e458947f0d4b8142575f8ed3c36cc6826d3549f11927faebc6b2d702879d249"
related: []
---

## What happens

Presale mints need a voucher from the whitelist signer set at deployment; no function replaces it. If that account takes real code, mints revert: minters lose the mint, the signer does not, and cannot make it vouch; EIP-7702 works. The presale is closed (999 minted); the owner can reopen it.

## Evidence

- [mintPresaleWL](https://etherscan.io/address/0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce#code) recovers the voucher with ECDSA and accepts only the stored whitelist signer, which no function replaces.
- [The signer](https://etherscan.io/address/0xbF3e689B25F460F695FC5a6715aA9c74de79e52F) has no code at the block and has never sent a transaction.
- [The presale](https://etherscan.io/address/0x626acf48a59d5dee6e4e7eb07386ad2851bcb5ce#code) is closed at the block with all 999 tokens minted; the owner can reopen it.

## Reviewer notes

### Mechanism

JINX9 is an ERC-721 sale. whitelistVerify is stored at declaration (JINX9.sol line 1518), 0xbF3e689B25F460F695FC5a6715aA9c74de79e52F, slot 19; mentioned only there and at the comparisons (1541, 1555, 1569); no function assigns it. Not a proxy (EIP-1967 slot zero, no upgrade selector). mintPresaleWL (1535-1547), mintPresaleOG (1549-1561) and mintPresaleWL_OG (1563-1575) are public payable; each requires privateSaleOpen (1540, 1554, 1568), then check(id, signature) == whitelistVerify (1541, 1555, 1569), and mints to msg.sender (1546, 1560, 1574). check (1589-1591) calls _verify (1593-1596), hashing only the id (1598-1603), and returns ECDSA.recover (1595). OpenZeppelin tryRecover returns InvalidSignature on address(0) (1359-1362); recover reverts (1217). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the minter's call reverts; an EIP-7702 delegation still recovers. Minters lose the mint and the signer does not lose; the minter sends the call and the signer is not called, so its code cannot run first to vouch: unfixed third-party (#3442, #3437; #4368). At the block privateSaleOpen is false, totalSupply 999 equals maxSupply 999, price 0; owner 0xe4fe3bd135101cc16263e0925d229f2333b54e16 (no code, nonce 191) can reopen with toggleWLSale (1642-1644), setmaxSupply (1635-1637) and setPrice (1625-1627). The signer has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the runtime, and the recovered address is only compared with whitelistVerify (1541, 1555, 1569).
- Ruled out: a way to replace the signer: whitelistVerify appears only at its declaration (1518) and the three comparisons; no function assigns it; EIP-1967 slot zero, no upgradeTo selector.
- Ruled out: a closed path: privateSaleOpen is false and totalSupply equals maxSupply (999), but the owner (no code, nonce 191) can call toggleWLSale, setmaxSupply and setPrice.
- Ruled out: an empty recovery taken as a match: whitelistVerify is nonzero and recover reverts on a zero recovery (ECDSA 1359-1362, 1217).
- Ruled out: a direct presale path: mintNFT (1524-1533) needs no signature but is the public sale; totalSupply 999 equals maxSupply 999 and price 0, so it also reverts.
- Ruled out: a rated issue beside the notice: ECDSA.recover forwards all gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: coverage by the amended vouch: the minter sends the check call and the signer is not called, so its code cannot run first to vouch; the signer sending the mint mints to the signer; unfixed third-party.
- Ruled out: an EIP-7702 delegation at the signer: it still recovers; only real code stops the mint.
- Ruled out: other copies or dependents: the dossier lists none.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
