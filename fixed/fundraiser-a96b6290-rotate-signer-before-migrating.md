---
id: fundraiser-a96b6290-rotate-signer-before-migrating
format: 2
title: FundRaiser private-sale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Private-price mints fail if the master signer's account takes real code; the owner can replace that
  address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  name: FundRaiser
  code: verified
  code_url: https://etherscan.io/address/0xa96b6290b985d5adc444d87c8095b9c6d0418428#code
  copies: 1
  upgradeable: 'no'
  admin: '0x693550710320f8c41bd8b2cf1dac964cfed8c5da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call changeMasterAddress to set a new master address before the current master account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: contracts/FundRaiser.sol
  line: 76
  has: address recoveredAddress = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: digest
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: contracts/FundRaiser.sol
  lines:
  - 72
  - 74
  has: bytes32 digest = ECDSA.toTypedDataHash(DOMAIN_SEPARATOR, structHash);
  says: the signed digest is built over the caller as minter
  for:
  - evidence-1
- id: mint-compare
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: contracts/FundRaiser.sol
  lines:
  - 90
  - 94
  has: if (_validateWhitelisted(msg.sender, signature) == masterAddress) {
  says: the recovered address is compared with the stored master address
  for:
  - evidence-1
  - justification
  - what
- id: private-price
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: contracts/FundRaiser.sol
  lines:
  - 91
  - 94
  has: msg.value >= amount.mul(privateSalePrice),
  says: a match with the stored master address must pay the private price
  for:
  - evidence-1
  - what
- id: public-branch
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: contracts/FundRaiser.sol
  lines:
  - 95
  - 100
  has: msg.value >= amount.mul(publicSalePrice),
  says: any other recovered address pays the public price
  for:
  - evidence-1
- id: sale-live
  call: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  fn: saleStatus()(bool)
  is: true
  says: the sale is open at the block
  for:
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  fn: totalSupply()(uint256)
  is: 10000
  says: the sale cap is 10,000 units
  for:
  - evidence-3
  - what
- id: minted
  storage: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  slot: '0x4'
  is: '0x1d'
  says: 29 units are minted at the block
  for:
  - evidence-3
  - what
- id: master
  call: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  fn: masterAddress()(address)
  is: '0xbc36f9ca16cde235f2ad90434edf30227a52d947'
  says: the stored master address is 0xbc36f9ca16cde235f2ad90434edf30227a52d947
  for:
  - what
- id: master-code
  code: '0xbc36f9ca16cde235f2ad90434edf30227a52d947'
  is: empty
  says: the master account has no code at the block
  for:
  - notes
- id: master-nonce
  nonce: '0xbc36f9ca16cde235f2ad90434edf30227a52d947'
  is: 0
  says: the master account has sent no transaction
  for:
  - notes
- id: owner
  call: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  fn: owner()(address)
  is: '0x693550710320f8c41bd8b2cf1dac964cfed8c5da'
  says: the owner is 0x693550710320f8c41bd8b2cf1dac964cfed8c5da
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x693550710320f8c41bd8b2cf1dac964cfed8c5da'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x693550710320f8c41bd8b2cf1dac964cfed8c5da'
  min: 18
  says: the owner has sent at least 18 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: contracts/FundRaiser.sol
  lines:
  - 44
  - 46
  has: function changeMasterAddress(address newMasterAddress) external onlyOwner {
  says: changeMasterAddress, onlyOwner, replaces the stored master address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 50
  - 52
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner can call an onlyOwner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-call
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - what
- id: ecdsa-zero
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid recovery reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: recover-throws
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: recover throws on an invalid recovery instead of returning zero
  for:
  - what
- id: no-1271
  bytecode: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: mint-gate
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: contracts/FundRaiser.sol
  lines:
  - 84
  - 88
  has: require(saleStatus, "Not an active Sale");
  says: mint runs only while the sale is open and under the supply cap
  for:
  - notes
- id: mint-forward
  source: '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  file: contracts/FundRaiser.sol
  lines:
  - 107
  - 109
  has: 'payable(owner()).call{value: address(this).balance}('
  says: mint forwards the payment to the owner
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa96b6290b985d5adc444d87c8095b9c6d0418428'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a96b6290, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): FundRaiser trusts a stored master address for
    its private-sale signature check; a master account taking real code stops recovering until replaced, an EIP-7702
    delegation keeps working. At block 26,438,999 masterAddress is 0xbc36... an account without code (nonce 0),
    saleStatus is true, 29 of 10,000 units are minted, and the live owner (no code, nonce 18) can call changeMasterAddress;
    neither ERC-1271 selector is in the bytecode. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: live sale, mint recovers ECDSA and compares with stored masterAddress (code-less, nonce 0), changeMasterAddress onlyOwner with live owner, no ERC-1271 selector."
  claims: "d7ccbdc2978557c1abd0d9befa7897af0e0bfb5ae747c55f6ba9de04d1c3f743"
related: []
---

## What happens

The sale is live: mints take the private price when ECDSA recovery equals the stored master address. If that account takes real code, recovery returns nothing and the check reverts, so private-price mints fail; an EIP-7702 delegation keeps working. The owner can replace it with changeMasterAddress.

## Evidence

- [mint](https://etherscan.io/address/0xa96b6290b985d5adc444d87c8095b9c6d0418428#code) recovers the signature with ECDSA, compares it with the stored master address for the private price, and charges the public price otherwise.
- [changeMasterAddress](https://etherscan.io/address/0xa96b6290b985d5adc444d87c8095b9c6d0418428#code) lets the owner replace the stored address; the owner is an account without code that has sent transactions.
- [saleStatus](https://etherscan.io/address/0xa96b6290b985d5adc444d87c8095b9c6d0418428#readContract) reads true, totalSupply reads 10,000, 29 units are minted, and the contract holds 0 ETH.

## Reviewer notes

### Mechanism

mint (FundRaiser.sol lines 80-113) requires saleStatus (line 84) and totalMinted + amount <= totalSupply (85-88). _validateWhitelisted (68-78) builds an EIP-712 digest over PrivateMinter(msg.sender) (72-74) and calls OpenZeppelin ECDSA.recover (line 76). Line 90 compares the recovered address with the stored masterAddress: a match requires privateSalePrice (91-94), any other recovered address publicSalePrice (95-100). ECDSA.recover (ECDSA.sol 88-92) calls tryRecover, which runs ecrecover (line 152); an empty result (signer == address(0), 153-155) becomes InvalidSignature and _throwError reverts with "ECDSA: invalid signature" (line 27). Under EIP-8151 ecrecover returns nothing for an account with real code, so a signature from masterAddress reverts the mint; an EIP-7702 delegation still recovers. changeMasterAddress (44-46, onlyOwner via Ownable.sol 35-38 and 50-52) writes masterAddress. At the block: saleStatus true, totalSupply 10,000, totalMinted 29 (slot 4), masterAddress 0xbc36f9ca16cde235f2ad90434edf30227a52d947 (no code, nonce 0), owner 0x693550710320f8c41bd8b2cf1dac964cfed8c5da (no code, nonce 18). No ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code. mint forwards the contract balance to owner() (107-109).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the bytecode, and _validateWhitelisted (lines 68-78) ends in ECDSA.recover with no other signature check.
- Ruled out: key unset or already a contract: masterAddress() returns 0xbc36f9ca16cde235f2ad90434edf30227a52d947, an account with no code and nonce 0 at the block.
- Ruled out: setter unusable: changeMasterAddress is onlyOwner (lines 44-46) and owner() is 0x693550710320f8c41bd8b2cf1dac964cfed8c5da, an account with no code and nonce 18, so its key is live.
- Ruled out: path closed: saleStatus() is true at the block and 29 units are minted of 10,000; the owner could close the sale with changeSaleStatus but has not.
- Ruled out: a direct path for the same act: mint always calls ECDSA.recover (line 76); a recovered address other than masterAddress pays the public price (95-100), not the private price, so the private-price mint still depends on the stored key.
- Ruled out: signature rechecked later: the signature is checked in the same call that uses it (mint, line 90); nothing stores it for a later check.
- Ruled out: a break with nobody migrating: ECDSA.sol line 152 calls Solidity's ecrecover, which forwards all gas; the dossier's scan and use blocks are empty and no replay is listed.
- Ruled out: other copies: none listed; the header facts say this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
