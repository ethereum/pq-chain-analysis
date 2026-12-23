---
id: hdlrstyle-a49fff1a-fixed-signer
format: 2
title: Presale minting stops for buyers if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers lose presale minting if the signer takes real code; they cannot make it vouch, and warming
  it does not help.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  name: HDLRStyle
  code: verified
  code_url: https://etherscan.io/address/0xa49fff1ac55c3a24811232aa21242bbef8a6b50d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x382aaa75578d169e3ae071a9158b6aca182a23fc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the presale signer's account free of real code, or deploy a new contract with a replaceable signer,
  before that key migrates.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  line: 1718
  has: return ecrecover(message, v, r, s);
  says: the presale signature is recovered with ecrecover and all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  line: 1730
  has: require(recoverSigner(message, signature) == preSaleAddress, "SIGNATURE NOT FROM PRE SALE WALLET");
  says: the recovered address must equal preSaleAddress or presaleMint reverts
  for:
  - evidence-1
  - justification
  - what
- id: bind
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  line: 1729
  has: bytes32 message = keccak256(abi.encodePacked(msg.sender, nonce, address(this))).toEthSignedMessageHash();
  says: the signed message binds the buyer's address, the nonce and this contract
  for:
  - evidence-1
  - what
- id: set-once
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  line: 1654
  has: preSaleAddress = address(0xfb239F544A64c3F23dD79da079065fB375b87Ac3);
  says: the constructor sets the presale signer once
  for:
  - action
  - evidence-1
  - what
- id: private-var
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  line: 1620
  has: address private preSaleAddress;
  says: the presale signer is a private field with no getter
  for:
  - action
  - evidence-2
  - what
- id: owner-fns
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  lines:
  - 1850
  - 1856
  has: function flipPresaleState() external onlyOwner{
  says: flipPresaleState and flipSaleState are onlyOwner toggles of the sale flags
  for:
  - action
  - evidence-2
  - what
- id: cap
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  line: 1736
  has: require(totalSupply()+numberOfTokens<=40, "You can't buy this much in a presale");
  says: the presale is capped at 40 tokens
  for:
  - notes
- id: view
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  lines:
  - 1721
  - 1724
  has: signatureTest = recoverSigner(message, signature);
  says: viewSignatures only stores the recovered address in signatureTest
  for:
  - notes
- id: presale-active
  call: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  fn: presaleIsActive()(bool)
  is: true
  says: the presale is open at the block
  for:
  - evidence-2
  - what
- id: sale-active
  call: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  fn: saleIsActive()(bool)
  is: true
  says: the public sale is open at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  fn: totalSupply()(uint256)
  is: 12
  says: 12 tokens are minted at the block
  for:
  - evidence-2
- id: max-supply
  call: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  fn: MAX_SUPPLY()(uint256)
  is: 400
  says: the collection cap is 400 tokens
  for:
  - evidence-2
- id: signer-slot
  storage: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  slot: '0xe'
  is: '0x000000000000000000000000fb239f544a64c3f23dd79da079065fb375b87ac3'
  says: slot 14 holds the presale signer 0xfb23…7ac3 at the block
  for:
  - action
- id: signer-code
  code: '0xfb239f544a64c3f23dd79da079065fb375b87ac3'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: signer-nonce
  nonce: '0xfb239f544a64c3f23dd79da079065fb375b87ac3'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - evidence-3
- id: owner
  call: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  fn: owner()(address)
  is: '0x382aaa75578d169e3ae071a9158b6aca182a23fc'
  says: owner() is 0x382a…23fc at the block
  for:
  - notes
- id: owner-code
  code: '0x382aaa75578d169e3ae071a9158b6aca182a23fc'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x382aaa75578d169e3ae071a9158b6aca182a23fc'
  is: 14
  says: the owner account has sent 14 transactions
  for:
  - notes
- id: no-1271
  selector: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
- id: mints
  source: '0xa49fff1ac55c3a24811232aa21242bbef8a6b50d'
  file: contracts/HDLRStyle.sol
  lines:
  - 1738
  - 1746
  has: _safeMint(msg.sender, mintIndex);
  says: presaleMint mints the token to the calling buyer
  for:
  - evidence-1
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa49fff1a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HDLRStyle''s presaleMint recovers the buyer''s voucher with ecrecover and requires it to equal preSaleAddress,
    a private address set only in the constructor (slot 14). Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness,
    unfixed third-party: buyers submit the voucher and lose the presale mint if the signer''s account takes real
    code; the signer loses nothing and cannot vouch in the buyer''s call. No setter replaces the signer, the contract
    is not upgradeable, and there is no ERC-1271 path. Presale and public sale are open at the block, with 12 of
    400 tokens minted and 12 under the presale cap of 40; the signer has no code and nonce 0. The refuter agreed;
    no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint recovers the buyer-bound voucher with ecrecover and requires it to equal preSaleAddress set only in the constructor (slot 14); no setter, upgrade or ERC-1271 exists, so once the signer takes real code buyers lose the presale mint while the signer loses nothing (unfixed third-party); both sales are open at the block."
  claims: "e9a5b9380dd4c0c19eddcdc9eed4a059d05c044068a327def133d67c7d163412"
related: []
---

## What happens

The presale mints to a buyer whose signature recovers the signer set in the constructor; no function replaces it. If the signer takes real code, recovery returns nothing and presale mints revert; buyers submit the signature and cannot make it vouch. Presale and public sale are open at the block.

## Evidence

- [HDLRStyle.sol](https://etherscan.io/address/0xa49fff1ac55c3a24811232aa21242bbef8a6b50d#code) sets the presale signer once in its constructor and requires each presale signature to recover it with ecrecover.
- [At the block](https://etherscan.io/address/0xa49fff1ac55c3a24811232aa21242bbef8a6b50d) the presale and public sale are open with 12 of 400 tokens minted, and no function can replace the signer.
- [The signer account](https://etherscan.io/address/0xfb239F544A64c3F23dD79da079065fB375b87Ac3) has no code and has sent no transaction at the block; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

HDLRStyle is a verified ERC-721 sale contract, not a proxy. presaleMint (HDLRStyle.sol lines 1726-1786) requires presaleIsActive and preSaleAddressToNonce[msg.sender] == nonce, builds keccak256(abi.encodePacked(msg.sender, nonce, address(this))).toEthSignedMessageHash() (line 1729), recovers the signer with recoverSigner (lines 1712-1719: splitSignature then ecrecover with all gas, line 1718) and requires the recovered address to equal preSaleAddress (line 1730); on a match it increments the buyer's nonce and mints. preSaleAddress is private (line 1620) and written only in the constructor (line 1654) to 0xfb239F544A64c3F23dD79da079065fB375b87Ac3; the verified source has no other assignment, the contract is not upgradeable, and the onlyOwner functions (lines 1836-1895) only toggle the sale flags, set URIs, exclude addresses, withdraw ETH and reserve tokens. If the signer's account takes real code, ecrecover returns address(0), the require fails and presaleMint reverts for buyers; an EIP-7702 delegation still recovers. viewSignatures (lines 1721-1724) only stores the recovered address in signatureTest, which nothing reads. At the block presaleIsActive and saleIsActive are true, totalSupply is 12 under the presale cap of 40, the signer account has no code and nonce 0, and the owner is a live EOA with nonce 14. The public mint (line 1657) needs no signature and is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the verified source calls ecrecover directly and the code has no isValidSignature selector.
- Ruled out: a way to replace the presale signer: preSaleAddress is private and its only assignment is the constructor (line 1654); the contract is not a proxy and no owner function writes it.
- Ruled out: a direct unsigned presale mint: presaleMint requires the recovered address to equal preSaleAddress (line 1730); viewSignatures only stores a recovered address in signatureTest, which nothing reads.
- Ruled out: a closed path: presaleIsActive is true at the block with 12 of 40 presale tokens minted, and the live owner (EOA, 14 transactions) can flip the flag; the public sale is open too.
- Ruled out: a fixed gas amount or a cold-signer failure: recoverSigner calls ecrecover with all remaining gas (line 1718), so the only break is the empty recovery once the signer has real code.
- Ruled out: the signer losing anything: the signer does not lose; buyers submit the signature and lose the presale mint, so unfixed is third-party rather than no-vouch. The message binds msg.sender, so the signer cannot send a buyer's check itself.
- Ruled out: copies and dependents: the dossier lists no other address running this code and none calling into it; no replay or traced recovery is recorded for this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
