---
id: chooseyourreality-1f1767e1-fixed-signer
format: 2
title: ChooseYourReality minting stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Vouchers check one key fixed at deployment; once it takes real code (a 7702 delegation works), redeemers
  cannot mint.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  name: ChooseYourReality
  code: verified
  code_url: https://etherscan.io/address/0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x199406155277f3dea9c58052da3fe43899374dd0'
value:
  usd: 18
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner account an EOA or an EIP-7702 delegation, or deploy a new contract with a replaceable signer
  first.
evidence_level: source
checks:
- id: redeem
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: contracts/ChooseYourReality.sol
  line: 131
  has: address signer = _verify(voucher);
  says: redeem first verifies the voucher signature
  for:
  - what
- id: match
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: contracts/ChooseYourReality.sol
  line: 134
  has: require(signer == owner, "Signature invalid or unauthorized");
  says: the recovered signer must equal the stored owner, else redeem reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: contracts/ChooseYourReality.sol
  line: 282
  has: return ECDSA.recover(digest, voucher.signature);
  says: each voucher signature is recovered with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: contracts/ChooseYourReality.sol
  line: 164
  has: _mint(signer, newTokenId);
  says: a passing voucher mints the new pill to the signer
  for:
  - what
- id: xfer
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: contracts/ChooseYourReality.sol
  line: 167
  has: _transfer(signer, redeemer, newTokenId);
  says: the pill is then transferred to the redeemer
  for:
  - what
- id: ctor
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: contracts/ChooseYourReality.sol
  line: 94
  has: owner = _owner;
  says: the owner key is assigned in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: contracts/ChooseYourReality.sol
  line: 149
  has: require(msg.value >= voucher.minPrice, "Insufficient funds to redeem");
  says: the redeemer pays minPrice in the transaction that calls redeem
  for:
  - what
  - whose
- id: withdraw
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: contracts/ChooseYourReality.sol
  lines:
  - 193
  - 196
  has: '(bool success, ) = owner.call{value: address(this).balance}("");'
  says: only the owner can withdraw the contract's ETH, and it is sent to the owner
  for:
  - whose
- id: supply
  call: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  fn: totalSupply()(uint256)
  is: '2'
  says: 2 pills are minted at the block
  for:
  - evidence-2
  - what
- id: max
  call: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  fn: MAX_PILLS_COUNT()(uint16)
  is: '10000'
  says: the cap is 10,000 pills
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  fn: owner()(address)
  is: '0x199406155277f3dea9c58052da3fe43899374dd0'
  says: owner() returns the constructor-set address at the block
  for:
  - action
  - whose
- id: owner-slot
  storage: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000c'
  is: '0x000000000000000000000000199406155277f3dea9c58052da3fe43899374dd0'
  says: the owner storage slot holds that address
  for:
  - what
- id: owner-code
  code: '0x199406155277f3dea9c58052da3fe43899374dd0'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x199406155277f3dea9c58052da3fe43899374dd0'
  is: 2
  says: the owner account has sent two transactions
  for:
  - notes
- id: proxy-slot
  storage: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - what
- id: no-transferown
  selector: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  fn: transferOwnership(address)
  absent: true
  says: the runtime has no transferOwnership selector
  for:
  - what
- id: no-setowner
  selector: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  fn: setOwner(address)
  absent: true
  says: the runtime has no setOwner selector
  for:
  - what
- id: ecrecover
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - what
- id: zero-check
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 173
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is treated as an invalid signature
  for:
  - evidence-3
  - what
- id: throw
  source: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes the call revert
  for:
  - evidence-3
  - what
- id: dummy
  call: '0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x3ef40b6800000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000004424c55450000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026869000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b6368616c6c656e67652d31000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004424c554500000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature length'
  says: at the block a redeem with a malformed signature reverts in the signature check
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f1767e1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ChooseYourReality 0x1f1767e1: redeem recovers the voucher signer with ECDSA.recover and requires
    it to equal owner, which is assigned only in the constructor (no setter, no proxy, EIP-1967 slot empty). The
    contract mints 2 of 10,000 pills at the block; the owner is an EOA with no code. INFORMATIONAL PQ-17 migration
    notice, unfixed third-party: redeemers submit the owner''s voucher and the call never asks the owner, so a signer
    whose account takes real code cannot vouch and minting stops; a zero recovery is treated as an invalid signature
    and reverts. The team keeps the owner account free of real code (an EIP-7702 delegation keeps working) or deploys
    a new contract with a replaceable signer first. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem requires an ECDSA recovery of the voucher to equal owner, set only in the constructor with no setter or proxy; redeemers submit the voucher and never ask the owner, so minting stops if the key takes real code (third-party)."
  claims: "1835134d7f93a23babe2bdc369038b6318d4bc49bbece0d94b94d91f6d5910df"
related: []
---

## What happens

ChooseYourReality mints an NFT when a voucher recovers to its owner. The owner key is set in the constructor, with no setter or proxy; 2 of 10,000 pills are minted. If the owner's account takes real code, recovery returns no address and redeem reverts; minting stops and redeemers cannot vouch.

## Evidence

- [ChooseYourReality.sol](https://etherscan.io/address/0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d#code) recovers each voucher with ECDSA.recover and requires the signer to equal the owner set in the constructor.
- [At the block](https://etherscan.io/address/0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d) 2 of 10,000 pills are minted, the owner account has no code, and the EIP-1967 implementation slot is empty.
- [The recovery code](https://etherscan.io/address/0x1f1767e1bbfdf54e1443bd41ffabe41e0953ac6d#code) treats a zero recovery as an invalid signature and reverts; a malformed signature is refused at the block.

## Reviewer notes

### Mechanism

redeem(address, Voucher, string) calls _verify(voucher), which hashes the EIP-712 Voucher struct and returns ECDSA.recover(digest, voucher.signature) (ChooseYourReality.sol lines 259-283). It requires signer == owner (line 134), then checks the per-redeemer limit, the unused challenge, MAX_PILLS_COUNT > _tokenIds.current(), msg.value >= minPrice and side BLUE/RED, increments _tokenIds, mints the pill to the signer and transfers it to the redeemer (lines 137-173). owner is assigned only in the constructor (line 94); the verified source has no function that writes owner, and the EIP-1967 implementation slot is empty. At the block owner is an EOA with nonce 2, totalSupply is 2 and MAX_PILLS_COUNT is 10000. ECDSA.tryRecover calls ecrecover (ECDSA.sol line 170), treats address(0) as InvalidSignature (lines 171-173) and _throwError reverts 'ECDSA: invalid signature' (line 24). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so signer becomes address(0), redeem reverts and minting stops. The vouch of the amended text is written only by the signer's own code; redeem does not call the owner and the redeemer sends the transaction, so the key's account cannot vouch in the redeemer's transaction. The key cannot be replaced: no setter and no proxy. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: the verified source calls ECDSA.recover directly and has no isValidSignature function.
- Ruled out: a replaceable signer or upgrade: owner is assigned only in the constructor; the source has no setter, the runtime has no transferOwnership or setOwner selector, and the EIP-1967 implementation slot is empty.
- Ruled out: a closed mint path: totalSupply is 2 of MAX_PILLS_COUNT 10000 at the block, and the guards leave fresh vouchers and fresh redeemers open.
- Ruled out: a direct call that mints without a signature: redeem calls _verify first; a malformed signature reverts at the block.
- Ruled out: the owner key being a contract or dead: owner() is an account with no code and nonce 2 at the block.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls the ecrecover builtin with no gas cap.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
