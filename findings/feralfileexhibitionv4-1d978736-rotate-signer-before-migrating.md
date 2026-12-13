---
id: feralfileexhibitionv4-1d978736-rotate-signer-before-migrating
format: 2
title: Feral File artwork sale refuses its signer if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code (an EIP-7702 delegation works); the owner can
  replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  name: FeralfileExhibitionV4
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0x1d9787369b1dcf709f92da1d8743c2a4b6028a83#code
  copies: 5
  family: f8021bbfe6850531a884e0ecdef3def5
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the sale signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: team
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  line: 35
  has: string public constant codeVersion = "FeralfileExhibitionV4";
  says: the verified source names Feral File's exhibition contract
  for:
  - project
- id: buy-selling
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  line: 404
  has: 'require(_selling, "FeralfileExhibitionV4: sale is not started");'
  says: buyArtworks needs the sale to be open
  for:
  - evidence-1
- id: buy-stock
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  line: 405
  has: _checkContractOwnedToken();
  says: buyArtworks checks that the contract holds a token
  for:
  - evidence-1
- id: stock
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 212
  - 218
  has: uint256 balance = balanceOf(address(this)); require( balance > 0,
  says: the check reverts unless the contract holds at least one of its own tokens
  for:
  - evidence-1
- id: buy-expiry
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileSaleData.sol
  lines:
  - 16
  - 19
  has: saleData_.expiryTime > block.timestamp,
  says: the signed sale data carries its own expiry time
  for:
  - notes
- id: buy-pay
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 408
  - 413
  has: '? vault.payForSale(r_, s_, v_, saleData_)'
  says: a card-paid sale takes the price from the vault, which gets the same signature; otherwise the caller pays
    it
  for:
  - notes
- id: message
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 415
  - 417
  has: abi.encode(block.chainid, address(this), saleData_)
  says: the signed message is the chain id, this contract and the sale data
  for:
  - notes
- id: buy-sig
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 419
  - 422
  has: isValidSignature(message, r_, s_, v_),
  says: buyArtworks reverts unless the signature check passes
  for:
  - evidence-1
  - evidence-3
  - what
- id: buy-send
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 435
  - 440
  has: _safeTransfer( address(this), saleData_.destination, saleData_.tokenIds[i], "" );
  says: after the signature check each artwork goes from the contract to the buyer
  for:
  - notes
- id: ecdsa
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/ECDSASigner.sol
  lines:
  - 27
  - 33
  has: return reqSigner == _signer;
  says: the signature is recovered with ECDSA and compared with the stored signer only
  for:
  - evidence-1
  - justification
  - what
- id: recover-zero
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: the library calls ecrecover and treats an empty answer as an invalid signature, which reverts
  for:
  - what
- id: oz-version
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: // OpenZeppelin Contracts (last updated v4.9.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 4.9, used directly, with no SignatureChecker
  for:
  - notes
- id: setter
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/ECDSASigner.sol
  lines:
  - 38
  - 41
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: resume
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 227
  - 239
  has: function resumeSale() public onlyOwner {
  says: 'only resumeSale opens the sale: owner-only, after minting is switched off, with a token held'
  for:
  - notes
- id: pause
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 242
  - 252
  has: function pauseSale() public onlyOwner {
  says: the owner can pause the sale
  for:
  - notes
- id: start
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 221
  - 224
  has: mintable = false;
  says: startSale switches minting off; no line switches it back on
  for:
  - notes
- id: mint-gate
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 543
  - 546
  has: 'require( mintable, "FeralfileExhibitionV4: contract doesn''t allow to mint" );'
  says: minting needs mintable to be true
  for:
  - notes
- id: no-deposit
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 324
  - 327
  has: to != address(this),
  says: a public transfer refuses the contract as recipient (the same in both safeTransferFrom overrides)
  for:
  - notes
- id: owner-out
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 266
  - 269
  has: function stopSaleAndTransfer( uint256[] memory seriesIds, address[] memory recipientAddresses ) external
    onlyOwner {
  says: the owner can end the sale and move the unsold artworks out without a signature
  for:
  - notes
- id: owner-burn
  source: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  file: contracts/FeralfileArtworkV4.sol
  lines:
  - 255
  - 263
  has: function stopSaleAndBurn() external onlyOwner {
  says: the owner can end the sale and burn the unsold artworks
  for:
  - notes
- id: selling
  call: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  fn: selling()(bool)
  is: true
  says: the sale is open
  for:
  - evidence-3
  - what
- id: held
  call: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  is: 85
  says: the contract holds 85 of its own artworks, the stock of the sale
  for:
  - evidence-3
  - what
- id: signer
  call: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the stored sale signer
  for:
  - what
- id: signer-code
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the signer's account has no code yet, so its signatures still recover
  for:
  - what
- id: owner
  call: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  fn: owner()(address)
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the owner who can call setSigner, pauseSale and resumeSale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vault
  call: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  fn: vault()(address)
  is: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  says: the vault that pays card-paid sales and checks the signature itself
  for:
  - notes
- id: vault-signer
  call: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the vault's own stored signer is the same key
  for:
  - notes
- id: buy-tx
  tx: '0xc60e227e1ac7cc7b228a48745a61586188b9f798566647f07a080673158ab03d'
  to: '0x1d9787369b1dcf709f92da1d8743c2a4b6028a83'
  ok: true
  says: a buyArtworks call to this contract that succeeded in block 25,974,416
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d978736, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeralfileExhibitionV4 is an NFT exhibition contract (its name() is SOUND MACHINES). buyArtworks
    accepts a sale only with an ECDSA signature that recovers to the stored signer (OpenZeppelin 4.9 ECDSA.recover,
    no ERC-1271 path, no direct twin for a buyer). PQ-17, INFORMATIONAL (was LOW): sales stop only if the signer''s
    account takes real code, and the owner replaces the key with setSigner; the owner can also move or burn unsold
    artworks without a signature, so nothing is locked. Live at the block: selling is on and the contract holds
    85 of its own artworks; the signer has no code. Team feral-file from the verified codeVersion line, as on the
    filed card of the sibling V4_1 contract; the refuter judged it and agreed. The cited transaction is a price-0
    buyArtworks call sent by the signer''s own account, and the card words it so. No correction by the reader.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyArtworks requires _selling, stock and a signature recovering to stored _signer (FeralfileArtworkV4.sol 404-422, ECDSASigner.sol 27-33); setSigner is onlyOwner; selling() true, 85 held: live."
  claims: "0fd6f20ceff0ded5c0ff40b2d1f16c1d69e037557b7898fadc587de9939d5745"
related: []
---

## What happens

Buying an artwork from this Feral File contract needs sale data signed by one stored ECDSA key. If that key's account takes real code, purchases fail until the owner replaces the key; an EIP-7702 delegation keeps working. The sale is open and the contract holds 85 artworks.

## Evidence

- [buyArtworks](https://etherscan.io/address/0x1d9787369b1dcf709f92da1d8743c2a4b6028a83#code) requires an open sale, an artwork held by the contract and a signature that recovers to the stored signer.
- The [owner](https://etherscan.io/address/0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6) can replace the signer with setSigner.
- A [buyArtworks call](https://etherscan.io/tx/0xc60e227e1ac7cc7b228a48745a61586188b9f798566647f07a080673158ab03d) with the signer's signature succeeded; the sale is open and the contract holds 85 artworks.

## Reviewer notes

### Mechanism

buyArtworks (FeralfileArtworkV4.sol 398-477) requires _selling (404) and an artwork held by the contract (405, 212-217), checks the sale data's expiry (FeralfileSaleData.sol 16-19), takes the price from the caller or, for a card-paid sale, through the vault's payForSale (408-413), then requires that the signature over (chainid, this, saleData) recovers to the stored _signer (415-422; ECDSASigner.sol 27-33, OpenZeppelin 4.9 ECDSA.recover, which reverts when ecrecover returns nothing) and sends each artwork to the buyer (435-440). setSigner (ECDSASigner.sol 38-41) is onlyOwner. At block 26,438,999 selling() is true and the contract holds 85 of its own tokens: the path is live. _selling is set only by resumeSale, after mintable is false (227-238); nothing sets mintable back, so mintArtworks (543-546) cannot add stock, and the public transfers refuse the contract as recipient (324-327). The signer 0xbeb9f810… has no code. The owner 0x1d05cf6c… can pause and resume the sale (227-252), replace the signer, or end the sale by moving or burning the unsold artworks (255-300). The vault 0x455464f0… stores the same key as its own signer; its check is the vault's own code and card.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the signer: isValidSignature is an internal helper that compares ECDSA.recover with _signer only (ECDSASigner.sol 21-34); the source has no ERC-1271 call.
- Ruled out: a direct way to buy without the signature: buyArtworks is the one function that sends a contract-held artwork to a buyer; the signer calling it itself still goes through the recovery.
- Ruled out: the owner selling without the signer: stopSaleAndTransfer (266-300) moves the unsold artworks out and stopSaleAndBurn (255-263) burns them, both onlyOwner; that ends the sale, so nothing is locked, but it is not a purchase.
- Ruled out: a closed or dormant path: selling() is true and the contract holds 85 artworks at the block; a buyArtworks call succeeded in block 25,974,416.
- Ruled out: updateOperatorFilterRegistry, named by the old note as a second setter: it sets the operator filter registry, not the signer (UpdateableOperatorFilterer.sol 68-75).
- Ruled out: a gas fault: ECDSA.recover forwards all gas to the precompile; the dossier lists no replay for this code.
- Ruled out: the 4 other addresses that run this code have their own state and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
