---
id: screamingflowers-946cea2a-fixed-signer
format: 2
title: Allowlist minting stops if its fixed voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account takes real code; minters submit its voucher and lose the mint, and
  cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  name: ScreamingFlowers
  code: verified
  code_url: https://etherscan.io/address/0x946cea2ab87eb652adbb1074081a475f077e5076#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2a1448b3056e1e1e1b80c847610d920a545180f9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new collection with a replaceable signer, before
  the signer migrates.
evidence_level: source
checks:
- id: signer-set
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: development/ScreamingFlowers.sol
  line: 29
  has: signAddress = _signAddress;
  says: the constructor sets signAddress from its argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: development/ScreamingFlowers.sol
  lines:
  - 50
  - 55
  has: .recover(signature) == signAddress,
  says: wlMint recovers the voucher with ECDSA and requires the result to equal signAddress
  for:
  - evidence-1
  - justification
  - what
- id: bound
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: development/ScreamingFlowers.sol
  line: 51
  has: keccak256(abi.encodePacked(msg.sender, amount, allowList))
  says: the signed digest names the caller, the amount and the allowlist tier
  for:
  - justification
  - what
- id: entry
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: development/ScreamingFlowers.sol
  lines:
  - 45
  - 49
  has: bytes calldata signature ) external payable {
  says: wlMint is external and payable, so the minter sends the call that checks the voucher
  for:
  - justification
  - what
- id: wl-body
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: development/ScreamingFlowers.sol
  lines:
  - 45
  - 82
  has: minteds[msg.sender] += amount;
  says: wlMint checks the signature, price and per-caller limit, then mints; it never checks totalSupply or MAX_SUPPLY
    and never calls signAddress
  for:
  - what
- id: ecrecover
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls the ecrecover precompile directly with all gas forwarded
  for:
  - what
- id: zero-fails
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature
  for:
  - justification
  - what
- id: throws
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 28
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when ecrecover returns nothing
  for:
  - what
- id: signer-state
  call: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  fn: signAddress()(address)
  is: '0xC2DB53100CEDEb58e7a930593cE3D583F9c3a95A'
  says: signAddress at the block is 0xC2DB53100CEDEb58e7a930593cE3D583F9c3a95A
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xc2db53100cedeb58e7a930593ce3d583f9c3a95a'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
- id: signer-nonce
  nonce: '0xc2db53100cedeb58e7a930593ce3d583f9c3a95a'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-3
- id: total-supply
  call: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  fn: totalSupply()(uint256)
  is: 3002
  says: 3002 tokens exist at the block
  for:
  - evidence-2
  - what
- id: cap
  source: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  file: development/ScreamingFlowers.sol
  line: 11
  has: uint256 constant MAX_SUPPLY = 3000;
  says: the collection cap is 3000
  for:
  - evidence-2
  - what
- id: soldout
  call: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  fn: mint(uint256)()
  args:
  - 1
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Sold out!
  says: public mint reverts as sold out at the block
  for:
  - evidence-3
  - what
- id: wl-check
  call: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  fn: wlMint(uint256,uint8,bytes)()
  args:
  - 1
  - 3
  - '0x76930d64d2e5eb4b3f4572ce806eda50e1e2329d51d9ca5a713a9befcb9d20883e3d4885c3c5eaf775fc8c9fcf4882a28b582b427bc0270565f3294d935549221b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: You're not on the whitelist
  says: a wlMint call from an arbitrary address with another account's signature reaches the signer check and reverts
  for:
  - notes
- id: no-setter
  selector: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  fn: setSignAddress(address)
  absent: true
  says: the code has no setSignAddress function
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
- id: no-setter2
  selector: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - evidence-1
  - evidence-2
- id: no-upgrade
  selector: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
- id: no-proxy
  storage: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so there is no upgrade proxy
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0x946cea2ab87eb652adbb1074081a475f077e5076'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x946cea2ab87eb652adbb1074081a475f077e5076'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; an
    EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-946cea2a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ScreamingFlowers is a PQ-17 migration notice (INFORMATIONAL, liveness): wlMint checks an ECDSA voucher
    against signAddress set in the constructor; wlMint has no supply cap and stays live at the block (totalSupply
    3,002 against MAX_SUPPLY 3,000, public mint sold out). No setter or ERC-1271; minters submit and cannot make
    the signer vouch, so unfixed third-party. Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wlMint checks an ECDSA voucher against the fixed signAddress and has no supply cap; minters submit and cannot make it vouch, so unfixed third-party; all checks pass at block 26,438,999."
  claims: "465efb7bc604fbe026643c0a4d34756217f6bb3b9c015e2c31686b87d59dd9d7"
related: []
---

## What happens

wlMint checks an ECDSA signature against a signer set at deployment. Public mint is sold out (3002 minted, cap 3000); wlMint has no supply cap. If the signer account takes real code, recovery fails: minters submit the voucher, lose the mint, and cannot make the signer vouch. EIP-7702 still works.

## Evidence

- [wlMint](https://etherscan.io/address/0x946cea2ab87eb652adbb1074081a475f077e5076#code) requires an ECDSA signature to recover to signAddress; the constructor sets signAddress once and no function changes it.
- [The deployed code](https://etherscan.io/address/0x946cea2ab87eb652adbb1074081a475f077e5076#code) has no signer setter, no upgrade and no ERC-1271 check; 3002 tokens exist against a cap of 3000.
- [The signer account](https://etherscan.io/address/0xC2DB53100CEDEb58e7a930593cE3D583F9c3a95A) has no code and nonce 0 at the block; mint(1) reverts as sold out.

## Reviewer notes

### Mechanism

wlMint (lines 45-82) is external payable. It hashes keccak256(abi.encodePacked(msg.sender, amount, allowList)) (line 51), applies the EIP-191 prefix and calls ECDSA.recover (lines 50-55), requiring the result to equal signAddress (line 53). signAddress is written only in the constructor (line 29); the contract is not a proxy (EIP-1967 slot zero) and has no upgrade or setter. wlMint requires msg.value >= ALLOW_PRICE * amount (line 56) and a per-caller limit in minteds (lines 57-79), then _mint (line 81); it never checks totalSupply or MAX_SUPPLY (line 11, 3000). ECDSA.recover calls ecrecover directly (ECDSA.sol line 169) with no fixed gas and treats a zero answer as InvalidSignature (lines 170-172), reverting (line 27). At the block signAddress is 0xC2DB53100CEDEb58e7a930593cE3D583F9c3a95A (no code, nonce 0); totalSupply 3002 exceeds the cap, so wlMint minted past it; mint(1) reverts as sold out and a wlMint with a stranger's signature fails the signer check. Under EIP-8151 ecrecover returns nothing once the signer account has real code, so recover reverts and wlMint fails; an EIP-7702 delegation still recovers. The voucher names msg.sender; the minter sends wlMint, which never calls signAddress, so the signer cannot vouch: minters lose, not the signer (third-party).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 branch: wlMint calls ECDSA.recover only (lines 50-55) and the isValidSignature selector is absent.
- Ruled out: No setter or upgrade: signAddress is written only in the constructor (line 29); setSignAddress and setSigner selectors are absent, upgradeTo is absent, the EIP-1967 slot is zero; the owner-only functions do not write it.
- Ruled out: No fixed gas: ECDSA.recover calls ecrecover directly (ECDSA.sol line 169) with all gas forwarded; no replay is in the dossier.
- Ruled out: Not a signature another party relied on: wlMint checks it in the same call that mints; the minter gives nothing up before it.
- Ruled out: No direct path: public mint is sold out and gift is onlyOwner and capped by the same MAX_SUPPLY; neither grants an allowlist mint.
- Ruled out: The signed path is not closed: wlMint has no pause, time gate or supply cap; totalSupply 3002 exceeds MAX_SUPPLY 3000, so wlMint minted past the cap and still accepts vouchers.
- Ruled out: The signer key is set and code-free: 0xC2DB53100CEDEb58e7a930593cE3D583F9c3a95A, nonce 0, presumed live.
- Ruled out: This address is in use, not implementation code: verified source matches it, it is not a proxy, 3002 tokens exist, it holds no ETH and value.usd is 0.
- Ruled out: The amended text does not cover it: minters send wlMint and cannot make the signer vouch; the signer does not lose, so third-party holds.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
