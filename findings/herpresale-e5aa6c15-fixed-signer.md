---
id: herpresale-e5aa6c15-fixed-signer
format: 2
title: Presale signer key cannot be replaced once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Stops every purchase if the fixed signer takes real code; no function here can replace that signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  name: HerPreSale
  code: verified
  code_url: https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc66c132843ddf6d2ed2a3b6eb1ad5f32afa38f1c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new presale with a new signer key before the signer's account takes real code; this one cannot
  change its signer.
evidence_level: source
checks:
- id: sig
  source: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  file: contracts/her/HerPreSale.sol
  line: 37
  has: keccak256(abi.encodePacked(user)).toEthSignedMessageHash().recover(v, r, s) == signerAddress,
  says: the purchase recovers the buyer's signature and compares it with the stored signer address
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  file: contracts/her/HerPreSale.sol
  line: 25
  has: signerAddress = signer_;
  says: the signer address is written in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  file: contracts/her/HerPreSale.sol
  line: 52
  has: function withdraw(uint256 amount, address receiver) external onlyOwner {
  says: the owner's withdrawal function
  for:
  - justification
  - what
- id: setprice
  source: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  file: contracts/her/HerPreSale.sol
  lines:
  - 57
  - 59
  has: function setPrice(uint256 price) external onlyOwner { wlPrice = price; }
  says: the owner's price function changes only the price
  for:
  - action
  - justification
  - what
- id: signer-view
  call: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  fn: signerAddress()(address)
  is: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  says: the stored signer address at the block is 0x1c2bfa53ae78433a443e6aaf460a066d14b2e730
  for:
  - what
- id: recover-path
  source: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 189
  - 190
  has: (address recovered, RecoverError error) = tryRecover(hash, v, r, s); _throwError(error);
  says: the recover overload reverts when tryRecover reports an error
  for:
  - what
- id: no-signer-result
  source: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 174
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: a recovery that returns no address is reported as an invalid signature
  for:
  - what
- id: revert-msg
  source: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: 'the invalid-signature error reverts with ECDSA: invalid signature'
  for:
  - what
- id: signer-code
  code: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  is: 0
  says: the signer's account has sent no transaction at the block
  for:
  - evidence-2
  - what
- id: sale-units
  storage: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  slot: 4
  is: '0x1a'
  says: the sale has sold 26 units at the block (preSaleCounter)
  for:
  - evidence-3
  - what
- id: sale-buyers
  storage: '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  slot: 5
  is: '0xd'
  says: 13 addresses have bought at the block (preSaleAddress)
  for:
  - evidence-3
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5aa6c15, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HerPreSale (verified, not a proxy): preSale recovers an ECDSA signature over msg.sender and compares
    it with signerAddress set only in the constructor (lines 25, 37); the owner''s only functions are withdraw and
    setPrice; no setter, no upgrade, no ERC-1271. At the block the signer 0x1c2b has no code and nonce 0, 13 buyers
    and 26 units, 0 ETH. Buyers submit vouchers and cannot make the signer vouch: unfixed third-party, INFORMATIONAL,
    impact liveness. Refuter agreed; settled kept.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: preSale recovers an ECDSA signature over msg.sender and compares it with signerAddress set only in the constructor, with no setter; buyers submit vouchers and cannot make the signer vouch, so unfixed: third-party is right; 13 buyers, 26 units, 0 ETH at the block."
  claims: "b1467142810b5a725489c26cfe03215226bdb1c958a9447432d4416a3fbe4902"
related: []
---

## What happens

Buyers send a signature from one signer key, set at deployment, to buy presale places. The owner cannot change that key. If the signer's account takes real code, every purchase reverts, and the buyer cannot make that account vouch. The sale runs at this block, and the contract holds no ETH.

## Evidence

- [The purchase's signature check](https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code) compares the recovered address with the stored signer.
- [The signer's address](https://etherscan.io/address/0x1c2bfa53ae78433a443e6aaf460a066d14b2e730) has no code and has sent no transaction at this block.
- [The sale](https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code) had 13 buyers and 26 units at this block.

## Reviewer notes

### Mechanism

preSale (lines 29-50) takes an amount and an ECDSA signature. Line 37 hashes the buyer's address as an Ethereum signed message, recovers the signer with ECDSA and requires it to equal signerAddress. signerAddress is written once, in the constructor (line 25). The owner's functions are withdraw (lines 52-55) and setPrice (lines 57-59); Ownable's transferOwnership changes only the owner. ECDSA's recover reverts when ecrecover returns no address (ECDSA lines 171-174, 189-190, 26-27), so a signer whose account has real code makes every purchase revert. A purchase does not call signerAddress, so the signer's account cannot vouch in it. At the block the signer has no code and no transactions, the sale has 13 buyers and 26 units, and the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Proxy or upgrade: the tool reads no implementation, and the contract has no upgrade function (the owner's functions are in the mechanism).
- Ruled out: Owner replacing the signer: no function writes signerAddress except the constructor (line 25); Ownable's transferOwnership (Ownable line 69) changes only the owner.
- Ruled out: ERC-1271 for a signer with code: none; the recovery is ECDSA only (line 37).
- Ruled out: Vouch under the amended text: the purchase never calls the signer's account, and a buyer cannot make it vouch (the owner's 2026-12-19 ruling on services that sign for users).
- Ruled out: Sale closed: no pause or end date in the code; 13 of the 5,000 address places are used (WL_LIMIT, line 12).
- Ruled out: Tokens: not read; the card's claim is about ETH only.
- Ruled out: Signer key holder: not identified; presumed live, as the signer has sent no transaction at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
