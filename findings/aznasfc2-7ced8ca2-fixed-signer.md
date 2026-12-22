---
id: aznasfc2-7ced8ca2-fixed-signer
format: 2
title: Promotional mint vouchers stop working if the fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the fixed key's account takes real code; voucher holders lose their vouchers and cannot
  make the key vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  name: AZNASFC2
  code: verified
  code_url: https://etherscan.io/address/0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a8d4818f29df7e4e4b4b8220bb3052cf89aa423'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the trusted key's account free of real code while the promotion runs; replacing the key needs a new
  deployment.
evidence_level: source
checks:
- id: key-decl
  source: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  file: contracts/AznaSFC.sol
  line: 33
  has: address trustedPublicKey = 0x0deDa54Ac34c6ea809efEb6bd0331662e53b6E4B;
  says: the trusted signing key is fixed at its declaration in the contract
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: key-slot
  storage: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  slot: 19
  is: '0x0000000000000000000000000deda54ac34c6ea809efeb6bd0331662e53b6e4b'
  says: storage slot 19 holds that key at the block
  for:
  - what
- id: recover
  source: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  file: contracts/AznaSFC.sol
  line: 170
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered by the ecrecover precompile with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  file: contracts/AznaSFC.sol
  line: 232
  has: return (recoverSigner(hashedAddress, sig) == trustedPublicKey);
  says: the recovered address is compared with the fixed key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-entry
  source: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  file: contracts/AznaSFC.sol
  lines:
  - 174
  - 178
  has: function promotionalMint(uint8 _number, uint256 _mintPrice, bytes memory signature) external payable
  says: promotionalMint is external and payable and requires reserveActive
  for:
  - justification
  - what
- id: mint-check
  source: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  file: contracts/AznaSFC.sol
  lines:
  - 186
  - 187
  has: bool isValid = isValidData(_number, _mintPrice, msg.sender, signature); require(isValid, "This promotioanl
    request is not valid");
  says: promotionalMint checks the caller's signature and reverts when it fails
  for:
  - evidence-1
  - what
- id: is-valid-data
  source: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  file: contracts/AznaSFC.sol
  line: 231
  has: bytes32 hashedAddress = keccak256(abi.encodePacked(_number, _mintPrice, _address));
  says: the signed message includes the caller address passed as _address
  for:
  - justification
  - what
- id: reserve-active
  call: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  fn: reserveActive()(bool)
  is: true
  says: the promotional mint is switched on at the block
  for:
  - evidence-2
  - what
- id: reserve-left
  call: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  fn: maxReserve()(uint256)
  is: 148
  says: 148 promotional mints remain at the block
  for:
  - evidence-2
  - what
- id: total-supply
  call: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens exist at the block
  for:
  - notes
- id: max-supply
  call: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  fn: maxSupply()(uint256)
  is: 10000
  says: the supply cap is 10,000
  for:
  - notes
- id: no-proxy
  storage: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-3
- id: no-upgrade
  selector: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-3
- id: key-eoa
  code: '0x0deda54ac34c6ea809efeb6bd0331662e53b6e4b'
  is: empty
  says: the trusted key's account has no code at the block
  for:
  - action
  - justification
  - what
- id: toggle-reserve
  source: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  file: contracts/AznaSFC.sol
  lines:
  - 101
  - 102
  has: function toggleReserve() public onlyOwner { reserveActive = !reserveActive;
  says: the owner can switch the promotional mint on or off
  for:
  - notes
- id: owner
  call: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  fn: owner()(address)
  is: '0x6a8d4818f29df7e4e4b4b8220bb3052cf89aa423'
  says: the owner who can toggle the promotional mint is this account
  for:
  - notes
- id: owner-code
  code: '0x6a8d4818f29df7e4e4b4b8220bb3052cf89aa423'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x6a8d4818f29df7e4e4b4b8220bb3052cf89aa423'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - notes
- id: sale-active
  call: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  fn: saleActive()(bool)
  is: true
  says: the public sale is switched on at the block
  for:
  - evidence-2
  - what
- id: commando-price
  call: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  fn: commandoPrice()(uint256)
  is: 15000000000000000
  says: the public sale charges 0.015 ETH per token at the block
  for:
  - evidence-2
- id: public-mint
  source: '0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2'
  file: contracts/AznaSFC.sol
  lines:
  - 61
  - 87
  has: function mintCommando(uint256 amount) external payable
  says: mintCommando is the public sale, open to any address and needing no signature
  for:
  - evidence-2
  - what
- id: key-nonce
  nonce: '0x0deda54ac34c6ea809efeb6bd0331662e53b6e4b'
  is: 0
  says: the trusted key account has sent no transaction at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ced8ca2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AZNASFC2''s promotionalMint checks an ECDSA signature over (number, price, msg.sender) against trustedPublicKey
    fixed at its declaration (slot 19, line 33), with no setter, proxy or upgrade; the owner can toggle the reserve
    mint. PQ-17 INFORMATIONAL liveness notice, unfixed third-party: the voucher holder sends the call and cannot
    make the key vouch; the key loses nothing. Refuter agreed; the reader reworded one check description (public-mint)
    without changing its claim.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: promotionalMint compares ecrecover of (number, price, msg.sender) with trustedPublicKey fixed at declaration (slot 19), no setter, proxy or upgrade; reserveActive true with 148 left; the voucher holder sends and cannot make the key vouch; unfixed third-party; $0 held."
  claims: "721c577a3718555d0f712b4b2a7a96fbe4fa774e63fe3759e1e5f45152091bbe"
related: []
---

## What happens

The promotional NFT mint checks a signature against a key fixed in its code and reverts on failure. It is active with 148 left; the public sale is open. If the key's account takes real code, recovery returns nothing: voucher holders who send the call cannot use their vouchers or make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2#code) fixes the signing key at line 33 and compares ecrecover's result with it at line 232; promotionalMint reverts when they differ.
- The promotional mint is live: reserveActive() is true and maxReserve() is 148; the public sale is active at 0.015 ETH each ([contract](https://etherscan.io/address/0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2#code)).
- No function replaces the key; the address is not a proxy and has no upgrade function ([contract](https://etherscan.io/address/0x7ced8ca2c1bd3589934ad76751c0f529ffe787b2#code)).

## Reviewer notes

### Mechanism

AznaSFC.sol declares trustedPublicKey = 0x0deDa54Ac34c6ea809efEb6bd0331662e53b6E4B at line 33 (storage slot 19); no other line assigns it. promotionalMint (lines 174-205) is external payable and requires reserveActive (line 178); it calls isValidData(_number, _mintPrice, msg.sender, signature) (line 186) and reverts when it returns false (line 187). isValidData hashes abi.encodePacked(_number, _mintPrice, _address) (line 231) and compares recoverSigner(hashedAddress, sig) with trustedPublicKey (line 232); recoverSigner calls ecrecover directly (line 170) with all gas. Under EIP-8151 the precompile returns no address once the recovered account has real code (an EIP-7702 delegation still recovers), so isValidData returns false (trustedPublicKey is not zero) and promotionalMint reverts. The hash names msg.sender, so the redeeming user sends the call. At block 26,438,999 reserveActive is true, maxReserve is 148 (from 150), totalSupply is 2, maxSupply is 10,000; the public sale is open (saleActive true, commandoPrice 0.015 ETH, mintCommando lines 61-87); the owner 0x6a8d4818f29df7e4e4b4b8220bb3052cf89aa423 can toggle reserveActive (toggleReserve, onlyOwner, line 101).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the contract has no isValidSignature call, and recoverSigner calls ecrecover directly (line 170).
- Ruled out: No setter and no upgrade: the 236-line source assigns trustedPublicKey only at line 33; the EIP-1967 slot is zero and upgradeTo(address) is absent.
- Ruled out: The empty answer does not match the key: slot 19 holds 0x0deda54ac34c6ea809efeb6bd0331662e53b6e4b at the block, not zero.
- Ruled out: Not fixed-gas or sender-gas-limits: ecrecover gets all gas (line 170), and the dossier holds no failing replay or tight-limit transaction.
- Ruled out: Not a signature re-checked after others relied on it: the signature is checked in the same call that mints.
- Ruled out: Path live at the block: reserveActive true, maxReserve 148 of 150, totalSupply 2 of 10,000; the owner 0x6a8d4818f29df7e4e4b4b8220bb3052cf89aa423 has no code and has sent transactions, and toggleReserve can switch the mint.
- Ruled out: The key account has no code at the block; maxReserve fell from 150 to 148, so the promotional path minted two tokens.
- Ruled out: The signer is not the sender: the hash names msg.sender (lines 186, 231), so the voucher user sends and the key holder cannot send for that user; warming changes only gas.
- Ruled out: Direct path: mintCommando (lines 61-87) is open (saleActive true, 0.015 ETH each) and mints without a signature; it is a separate offer and does not redeem a voucher.
- Ruled out: An EIP-7702 delegation still recovers under EIP-8151; only real code stops the signature.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
