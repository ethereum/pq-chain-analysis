---
id: supremeskulls-553cb3f9-rotate-signer-before-migrating
format: 2
title: Coupon mints would stop if the coupon signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the coupon signer moves to real code; the owner can set a new signer first. The sale
  is paused.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  name: SupremeSkulls
  code: verified
  code_url: https://etherscan.io/address/0x553cb3f9dfb836f0d192545f99987c0bce1cd27c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x729fbd680ba391d941c69785824e042e0e38cfda'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Call setCouponSigner with a new key before the coupon signer's account moves to real code, if the sale is
  to reopen.
evidence_level: source
checks:
- id: recover
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  line: 523
  has: return couponSigner == ECDSA.recover(hash, _signature);
  says: the coupon is valid only when ECDSA recovers the stored couponSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: ECDSA.recover uses the ecrecover precompile and treats an empty answer as an invalid signature
  for:
  - evidence-1
  - what
- id: gate
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 110
  - 115
  has: if (!isValidSignature( _signature, _msgSender(), _saleState, block.chainid )) revert InvalidSignature();
  says: onlyWithValidSignature reverts unless the coupon names the caller, the phase and the chain
  for:
  - evidence-1
  - what
- id: wl
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 151
  - 159
  has: onlyInSaleState(SaleState.Whitelist) onlyWithCorrectPayment(_mintAmount, priceWhitelist) onlyWithValidSignature(_signature,
    SaleState.Whitelist)
  says: 'guard: mintWhitelist needs sale state 1, the whitelist price and a valid coupon'
  for:
  - what
- id: pub
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 175
  - 184
  has: onlyInSaleState(SaleState.Public) onlyWithValidMintAmount(_mintAmount) onlyWithCorrectPayment(_mintAmount,
    pricePublic) onlyWithValidSignature(_signature, SaleState.Public)
  says: 'guard: mintPublic needs sale state 2, at most 2 per call, the public price and a valid coupon'
  for:
  - what
- id: phase
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  line: 86
  has: if (saleState != _saleState) revert SalePhaseNotActive();
  says: 'guard: a mint function reverts unless saleState is its own phase'
  for:
  - what
- id: wlcount
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 164
  - 165
  has: if (whitelistMinted[_msgSender()] > MAX_WHITELIST_MINT) revert ExceedsMintPhaseAllocation();
  says: 'guard: the whitelist phase caps each address at MAX_WHITELIST_MINT, 2'
  for:
  - notes
- id: cap
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  line: 37
  has: uint256 public constant MAX_SUPPLY = 6666;
  says: the supply cap is a constant, 6,666
  for:
  - evidence-3
  - what
- id: capcheck
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 534
  - 537
  has: uint256 totalSupply = _owners.length; unchecked { if (totalSupply + _mintAmount > MAX_SUPPLY) revert ExceedsMaxSupply();
  says: 'guard: _mint reverts when the mint would take the supply above MAX_SUPPLY'
  for:
  - what
- id: setter
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 288
  - 295
  has: function setCouponSigner( address _newCouponSigner ) external onlyOwner { couponSigner = _newCouponSigner;
    }
  says: setCouponSigner, owner only, stores a new coupon signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstate
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 235
  - 241
  has: function setSaleState( SaleState _newSaleState ) external onlyOwner { saleState = _newSaleState;
  says: setSaleState, owner only, sets the sale phase and so reopens a paused sale
  for:
  - evidence-2
  - what
- id: onlyowner
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/utils/Ownable.sol
  line: 44
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner lets only the address owner() returns call
  for:
  - action
  - evidence-2
  - what
- id: open
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 193
  - 200
  has: onlyInSaleState(SaleState.Open) onlyWithValidMintAmount(_mintAmount) onlyWithCorrectPayment(_mintAmount,
    pricePublic)
  says: mintOpen takes no coupon and runs only in sale state 3, another phase
  for:
  - notes
- id: promo
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 221
  - 227
  has: function mintPromo( uint256 _mintAmount ) external onlyOwner { _mint(_mintAmount);
  says: mintPromo mints to the owner alone, without a coupon
  for:
  - notes
- id: withdraw
  source: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  file: contracts/SupremeSkulls.sol
  lines:
  - 358
  - 364
  has: 'function withdraw( uint256 _weiAmount ) public onlyOwner { (bool success, ) = payable(_msgSender()).call{value:
    _weiAmount}("");'
  says: the ETH that mints pay in leaves only to the owner, through withdraw
  for:
  - whose
- id: state
  call: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  fn: saleState()(uint8)
  is: 0
  says: 'guard: saleState is 0, Paused, so mintWhitelist (1) and mintPublic (2) revert at the block'
  for:
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  fn: totalSupply()(uint256)
  is: 4040
  says: 'guard: 4,040 tokens are minted, below the cap of 6,666'
  for:
  - evidence-3
  - what
- id: signer
  call: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  fn: couponSigner()(address)
  is: '0x91da72e5913bcde556e097e4838244f2b9cc81a1'
  says: the stored coupon signer at the block
  for:
  - notes
- id: signercode
  code: '0x91da72e5913bcde556e097e4838244f2b9cc81a1'
  is: empty
  says: the coupon signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  fn: owner()(address)
  is: '0x729fbd680ba391d941c69785824e042e0e38cfda'
  says: the owner that can set the sale state and the coupon signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x729fbd680ba391d941c69785824e042e0e38cfda'
  is: empty
  says: the owner is an account without code, a key that can still send transactions
  for:
  - notes
- id: no1271
  bytecode: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  has: '0x1626ba7e'
  absent: true
  says: 'the ERC-1271 selector is not in the runtime code: no signer contract is asked'
  for:
  - notes
- id: no1271old
  bytecode: '0x553cb3f9dfb836f0d192545f99987c0bce1cd27c'
  has: '0x20c13b0b'
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the runtime code either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-553cb3f9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SupremeSkulls is an NFT whose whitelist and public coupon mints accept a coupon only when OpenZeppelin
    ECDSA 4.5 recovers the stored couponSigner (no ERC-1271 path, no direct twin). PQ-17, INFORMATIONAL (was LOW):
    coupon mints stop only if the signer''s account takes real code, and the owner replaces the key with setCouponSigner.
    Dormant at the block: the sale state is Paused with 4,040 of 6,666 minted; the owner, an account without code
    that has sent transactions, can reopen it. whose is operator on the owner-only withdraw lines. No team is named.
    No correction by the reader; the refuter agreed and noted that the Open phase of the sale needs no coupon.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist and mintPublic need couponSigner == ECDSA.recover (SupremeSkulls.sol 110-115, 523); saleState() 0 and supply 4,040 of 6,666 back dormant; the owner has setSaleState and setCouponSigner."
  claims: "9278b268e4a0384193cb9f96decb7196554d76031bc4aa8d382464fa8e932868"
related: []
---

## What happens

Buyers in Supreme Skulls' whitelist and public phases need a coupon signed with ECDSA by one stored signer. The sale is paused at 4,040 of 6,666 tokens; the owner can reopen it. If the signer moves to real code, coupons fail until the owner sets a new one; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x553cb3f9dfb836f0d192545f99987c0bce1cd27c#code) recovers the coupon's signer with ECDSA and compares it with the stored couponSigner.
- The [owner](https://etherscan.io/address/0x729fbd680ba391d941c69785824e042e0e38cfda) can replace the signer with setCouponSigner and reopen the sale with setSaleState.
- The [contract](https://etherscan.io/address/0x553cb3f9dfb836f0d192545f99987c0bce1cd27c#readContract) reports sale state 0, paused, and a supply of 4,040 of at most 6,666.

## Reviewer notes

### Mechanism

mintWhitelist (SupremeSkulls.sol, lines 151-168) and mintPublic (175-187) run only in sale state 1 or 2 (onlyInSaleState, line 86), take the exact price and pass onlyWithValidSignature (106-117). It calls isValidSignature (504-524), which hashes the caller, the phase and the chain id and requires couponSigner == ECDSA.recover (line 523; OpenZeppelin ECDSA 4.5.0, ecrecover at line 169, a zero result reverts). The signer is never asked through ERC-1271. _mint (529-547) refuses a supply above MAX_SUPPLY, 6,666; the whitelist phase also caps each address at 2 (164-165). At the block saleState is 0 (Paused), so both signed mints revert with SalePhaseNotActive: the path is dormant. totalSupply is 4,040, so the cap does not close it. The owner, 0x729f...cfda, an account without code, can reopen it with setSaleState (235-243) and replace the key with setCouponSigner (288-295); Ownable here has no renounceOwnership. couponSigner is 0x91da...81a1, an account without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct twin of the coupon: none. mintOpen (lines 193-203) needs no coupon but runs only in sale state 3, a phase only the owner opens; mintPromo (221-228) mints to the owner alone. Neither is the buyer's coupon mint.
- Ruled out: an ERC-1271 path: isValidSignature here is the contract's own four-argument coupon check, not ERC-1271; the selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code.
- Ruled out: closed for good: no. The supply is below MAX_SUPPLY, and the owner's setSaleState reopens either signed phase.
- Ruled out: the per-address whitelist counter (whitelistMinted, at most 2) limits one buyer, not the path; no function resets it.
- Ruled out: replays: the dossier lists none for this code. The 1,988 recoveries of 0x91da...81a1 between blocks 14,583,753 and 14,585,312 are leads and are not cited.
- Ruled out: holdings: nothing is claimed about what the contract holds. Mint payments leave through withdraw and withdrawAll, tokens sent in by mistake through the rescue functions, all owner only.
- Ruled out: an implementation or retired copy: no. The address is not a proxy, the dossier lists no copy, and it was called 24 times in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
