---
id: cryptomind-793857b8-fixed-signer
format: 2
title: Voucher mints fail if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code; the key is fixed at deployment and cannot
  be replaced.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  name: CryptoMind
  code: verified
  code_url: https://etherscan.io/address/0x793857b8ce79715d38343a2b30dc6c99ba5e54d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x228a146496af898e37888745612119a30088b46e'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code while sales can open; only a new deployment can replace that
  key.
evidence_level: source
checks:
- id: recover
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  line: 420
  has: return signerAddress == _hash.recover(_signature);
  says: the mint compares the recovered address with signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  lines:
  - 110
  - 128
  has: hashTransaction(msg.sender, _quantity, _nonce, _expiredAt) == _hash
  says: onlyValidSignature requires the signer match and a digest over msg.sender, quantity, nonce and deadline
  for:
  - evidence-1
  - what
- id: hash
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  lines:
  - 397
  - 413
  has: abi.encodePacked(_sender, _quantity, _nonce, _expiredAt)
  says: the signed digest binds the buyer's address, quantity, nonce and deadline
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  line: 72
  has: signerAddress = _signerAddress;
  says: the constructor writes signerAddress once from its argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-fns
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 54
  - 75
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the ownership functions change only _owner, not signerAddress
  for:
  - action
  - justification
  - what
- id: sale-toggles
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  lines:
  - 178
  - 194
  has: function setWhitelistSaleActive(
  says: the owner can toggle the whitelist, auction and public sale flags
  for:
  - action
- id: withdraw
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  lines:
  - 353
  - 356
  has: function withdraw(address _to) public onlyOwner
  says: only the owner can withdraw the contract's ETH
  for:
  - whose
- id: public-mint
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  lines:
  - 270
  - 287
  has: onlyValidSignature(1, _hash, _signature, _nonce, _expiredAt)
  says: publicMint is public and payable, called by the buyer, and uses the signature check
  for:
  - what
- id: auction-mint
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  lines:
  - 289
  - 306
  has: onlyValidSignature(1, _hash, _signature, _nonce, _expiredAt)
  says: auctionMint is public and payable and uses the same signature check
  for:
  - notes
- id: whitelist-mint
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  lines:
  - 308
  - 320
  has: onlyInWhitelist(_proofs)
  says: whitelistMint checks a merkle proof and no signature
  for:
  - notes
- id: oz-zero
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: if (signer == address(0))
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - what
- id: oz-revert
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when ecrecover returns nothing
  for:
  - what
- id: sale
  call: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: isPublicSaleActive()(bool)
  is: true
  says: the public sale is active at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: totalSupply()(uint256)
  is: 118
  says: 118 tokens are minted at the block
  for:
  - evidence-2
  - what
- id: tier
  call: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: tierSupply()(uint256)
  is: 165
  says: the tier supply cap is 165
  for:
  - evidence-2
  - what
- id: signer
  call: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: signerAddress()(address)
  is: '0xfc6e4f46499f7c2f14ac013aa32138d38365daf6'
  says: the signer the contract trusts at the block
  for:
  - evidence-2
- id: signer-code
  code: '0xfc6e4f46499f7c2f14ac013aa32138d38365daf6'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xfc6e4f46499f7c2f14ac013aa32138d38365daf6'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: slot-signer
  storage: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  slot: '0x0f'
  is: '0x000000000000000000000000fc6e4f46499f7c2f14ac013aa32138d38365daf6'
  says: slot 15 holds the signer address at the block
  for:
  - notes
- id: owner
  call: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: owner()(address)
  is: '0x228a146496af898e37888745612119a30088b46e'
  says: the owner that can toggle the sales
  for:
  - action
- id: owner-nonce
  nonce: '0x228a146496af898e37888745612119a30088b46e'
  is: 4
  says: the owner is an EOA that has sent 4 transactions
  for:
  - action
- id: sel-set-signer
  selector: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner function
  for:
  - action
  - justification
  - what
- id: sel-set-signer-address
  selector: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: setSignerAddress(address)
  absent: true
  says: the runtime code has no setSignerAddress function
  for:
  - action
  - justification
  - what
- id: sel-update-signer
  selector: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: updateSigner(address)
  absent: true
  says: the runtime code has no updateSigner function
  for:
  - action
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 keeps recovering an EIP-7702 delegation indicator and lets only the signer's own code vouch
  for:
  - what
- id: start
  call: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: publicSaleStartTime()(uint256)
  is: 1650081600
  says: the public sale started in April 2022, before the block
  for:
  - evidence-2
  - what
- id: auction-off
  call: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: isAuctionActive()(bool)
  is: false
  says: the auction sale is off at the block
  for:
  - evidence-2
  - what
- id: whitelist-off
  call: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  fn: isWhitelistSaleActive()(bool)
  is: false
  says: the whitelist sale is off at the block
  for:
  - evidence-2
  - what
- id: slot-sold
  storage: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  slot: '0x0b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000029'
  says: slot 11 counts 41 tokens sold
  for:
  - notes
- id: slot-reserved
  storage: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  slot: '0x0c'
  is: '0x000000000000000000000000000000000000000000000000000000000000004d'
  says: slot 12 counts 77 reserved tokens minted
  for:
  - notes
- id: reserved-claim
  source: '0x793857b8ce79715d38343a2b30dc6c99ba5e54d6'
  file: contracts/CryptoMind.sol
  lines:
  - 251
  - 262
  has: function reservedClaim(address[] calldata _addresses)
  says: reservedClaim is an onlyOwner mint with no signature
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-793857b8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CryptoMind''s publicMint and auctionMint require an ECDSA voucher bound to msg.sender over signerAddress
    fixed in the constructor (line 72), with no setter, proxy or upgrade; the owner can toggle sales and withdraw
    ETH. PQ-17 INFORMATIONAL liveness notice, unfixed third-party: buyers send the mint and cannot make the signer
    vouch; the signer loses nothing; whose operator rests on the owner withdrawing the sale proceeds and $0 held
    at the block. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: publicMint and auctionMint use OpenZeppelin ECDSA.recover over a digest binding msg.sender, nonce and deadline, compared with signerAddress written only in the constructor; public sale active with 47 of 165 left; buyers send and cannot make the signer vouch; unfixed third-party; $0 held."
  claims: "e6a734afe2b9a38fbf9668ae4fa11df61b0e5f05b36d9f5d2068a1046b11915e"
related: []
---

## What happens

Public and auction mints need a voucher from one ECDSA key fixed at deployment; no function replaces it. The public sale is open at the block. Buyers send the vouchers and cannot make the key vouch. If the signer's account takes real code, both revert; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x793857b8ce79715d38343a2b30dc6c99ba5e54d6#code) compares the recovered address with signerAddress, written once in the constructor, and binds the buyer's address into the digest.
- At the block the public sale is active with 118 of a 165 tier supply minted; the [signer](https://etherscan.io/address/0xfc6e4f46499f7c2f14ac013aa32138d38365daf6) has no code and nonce 0.

## Reviewer notes

### Mechanism

onlyValidSignature (CryptoMind.sol 110-128) requires an unused nonce, an unexpired deadline, matchAddressSigner and hashTransaction(msg.sender, _quantity, _nonce, _expiredAt) == _hash (397-413), which binds the buyer's address into the signed digest. matchAddressSigner (415-421) compares signerAddress with _hash.recover(_signature), OpenZeppelin ECDSA.recover; when ecrecover returns nothing, tryRecover returns InvalidSignature and recover reverts with 'ECDSA: invalid signature' (ECDSA.sol 23-34, 169-172). signerAddress is written only in the constructor (line 72; declaration line 24, parameter line 63); no function writes it, Ownable's functions change only _owner (Ownable.sol 54-75), and the contract is not a proxy. publicMint (270-287) and auctionMint (289-306) are public payable with this modifier; whitelistMint (308-320) checks a merkle proof and no signature; reservedClaim is onlyOwner. At block 26,438,999 the public sale is active (publicSaleStartTime 1,650,081,600) with 118 of tierSupply 165 minted (41 sold, 77 reserved), 47 left; auction and whitelist sales are off but the owner, an EOA with nonce 4, can turn them on. Under EIP-8151 the recovery of the signer's address returns nothing once its account has real code, so the mint reverts before any ETH or token moves; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: matchAddressSigner uses ECDSA.recover only (line 420); the source has no isValidSignature check.
- Ruled out: a setter or upgrade for the signer: signerAddress is written only in the constructor (line 72), Ownable's transferOwnership and renounceOwnership write only _owner, the runtime code has no setSigner, setSignerAddress or updateSigner selector, and the contract has no DELEGATECALL and is not a proxy.
- Ruled out: a direct mint without a signature: _safeMint is called only from reservedClaim (onlyOwner), publicMint, auctionMint and whitelistMint; whitelistMint needs a merkle proof, not a signature.
- Ruled out: a rated issue (a signature another party already acted on): the buyer sends the mint and pays in the same call, so a failed mint reverts the payment; nothing is paid on the voucher beforehand.
- Ruled out: a closed path: the public sale is active at the block and 47 of 165 tier supply remain; the signer account has no code and nonce 0 (presumed live).
- Ruled out: a fixed-gas recovery: ECDSA.recover forwards all gas to the ecrecover precompile and fixes no gas amount.
- Ruled out: copies, dependents and replays: the dossier lists no other address running this code, none calling it and no replay records; recent use is not established (no activity leads).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
