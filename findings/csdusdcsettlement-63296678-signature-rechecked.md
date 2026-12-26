---
id: csdusdcsettlement-63296678-signature-rechecked
format: 2
title: "CSD sellers lose payment if a buyer's account takes real code after the lock"
status: confirmed
severity: CRITICAL
justification: "A buyer with real code voids settlement after the seller delivered CSD; the USDC refunds and the code cannot change."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x632966788361436a4ab88463db3ea35896e9b0df"
  name: "CsdUsdcSettlement"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x632966788361436a4ab88463db3ea35896e9b0df#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a settlement that does not re-check the buyer's ECDSA signature at settlement, and move trading to it."
evidence_level: source
checks:
- id: typehash
  source: '0x632966788361436a4ab88463db3ea35896e9b0df'
  file: src/contracts/CsdUsdcSettlement.sol
  lines:
  - 48
  - 53
  has: '"CsdUsdcAuthorization(address buyer,address sellerUsdcRecipient,bytes32 sellerCsdScriptHash,"'
  says: the authorization binds the buyer, seller recipient, CSD script and amounts
  for:
  - what
  - justification
- id: lock-recover
  source: '0x632966788361436a4ab88463db3ea35896e9b0df'
  file: src/contracts/CsdUsdcSettlement.sol
  line: 199
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: the lock requires the buyer's signature on the authorization
  for:
  - what
  - evidence-1
  - justification
- id: lock-pull
  source: '0x632966788361436a4ab88463db3ea35896e9b0df'
  file: src/contracts/CsdUsdcSettlement.sol
  lines:
  - 222
  - 227
  has: if (!IERC20(auth.usdc).transferFrom(auth.buyer, address(this), lockAmount))
  says: the lock pulls the buyer's USDC into the contract
  for:
  - what
  - evidence-1
- id: settle-recover
  source: '0x632966788361436a4ab88463db3ea35896e9b0df'
  file: src/contracts/CsdUsdcSettlement.sol
  line: 267
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: settlement recovers the buyer's signature again
  for:
  - what
  - evidence-2
  - justification
  - action
- id: settle-pay
  source: '0x632966788361436a4ab88463db3ea35896e9b0df'
  file: src/contracts/CsdUsdcSettlement.sol
  lines:
  - 307
  - 312
  has: if (!IERC20(auth.usdc).transfer(auth.sellerUsdcRecipient, auth.usdcAmount))
  says: settlement pays the seller's USDC recipient after the check
  for:
  - what
  - evidence-2
- id: refund
  source: '0x632966788361436a4ab88463db3ea35896e9b0df'
  file: src/contracts/CsdUsdcSettlement.sol
  lines:
  - 235
  - 250
  has: if (!IERC20(auth.usdc).transfer(auth.buyer, amount)) revert TransferFailed();
  says: refundExpiredLock returns the locked USDC to the buyer
  for:
  - what
  - evidence-3
  - justification
- id: recover
  source: '0x632966788361436a4ab88463db3ea35896e9b0df'
  file: src/contracts/CsdUsdcSettlement.sol
  line: 536
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - what
  - justification
  - action
- id: recover-zero
  source: '0x632966788361436a4ab88463db3ea35896e9b0df'
  file: src/contracts/CsdUsdcSettlement.sol
  line: 537
  has: if (signer == address(0)) revert BadSignature();
  says: a failed recovery reverts BadSignature
  for:
  - what
  - justification
- id: oracle-call
  call: '0x632966788361436a4ab88463db3ea35896e9b0df'
  fn: csdHeaderOracle()(address)
  is: '0xe3ab8f88b2f283c792b5b336c4a53c384bdc5291'
  says: the immutable CSD header oracle at the block
  for:
  - notes
- id: no-proxy
  storage: '0x632966788361436a4ab88463db3ea35896e9b0df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - justification
- id: no-upgrade
  selector: '0x632966788361436a4ab88463db3ea35896e9b0df'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
  - justification
- id: no-owner
  selector: '0x632966788361436a4ab88463db3ea35896e9b0df'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - justification
  - action
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x632966788361436a4ab88463db3ea35896e9b0df'
  is: '0'
  says: the contract holds no USDC at the block
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a298e2-bad3-7189-8dca-79bfd13b40cd, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lock (199) and settle (267) both ecrecover the buyer; only settle pays the seller and refundExpiredLock pays the buyer; no owner, proxy or upgrade: PQ-15's delivered-seller case"
  claims: "579acbcc146f023107528e61e5d5e55694c581b7ef1c4d29d17ef3bc34566f75"
related: []
---

## What happens

A buyer's signature locks USDC; the seller pays CSD on the CSD chain, and settlement re-checks the buyer's signature before paying the seller. A buyer with real code voids settlement, the seller loses, and the USDC refunds to the buyer after the lock.

## Evidence

- [lockCsdUsdcAuthorization](https://etherscan.io/address/0x632966788361436a4ab88463db3ea35896e9b0df#code) pulls the buyer's USDC after recovering the buyer's signature.
- [settleCsdUsdc](https://etherscan.io/address/0x632966788361436a4ab88463db3ea35896e9b0df#code) recovers the buyer's signature again before paying the seller's USDC recipient.
- [refundExpiredLock](https://etherscan.io/address/0x632966788361436a4ab88463db3ea35896e9b0df#code) returns the locked USDC to the buyer after the lock without a signature; the contract has no owner or upgrade function.

## Reviewer notes

### Mechanism

CsdUsdcSettlement hashes a CsdUsdcAuthorization (buyer, sellerUsdcRecipient, sellerCsdScriptHash, csdGenesisHash, tradeIntentHash, csdAmount, usdc, usdcAmount, minConfirmations, executorFeeAmount, validAfter, validBefore, nonce; typehash lines 48-53) under DOMAIN_SEPARATOR (constructor 152-164). lockCsdUsdcAuthorization (189-230) checks `_recover(authHash, authSig) != auth.buyer` at 199, caps usdcAmount by minConfirmations (200-209), transfers usdcAmount + executorFeeAmount from auth.buyer to the contract (226), and sets usdcLocked, lockedUntil and lockedAmount (222-224); lockedUntil is max(20 min, 5 min * minConfirmations) capped at validBefore (213-220). The seller pays CSD on the CSD chain after the lock. settleCsdUsdc (255-319) requires an open lock (263) and the time window (265), recovers the buyer's signature again at 267, verifies the CSD SPV proof (290-296), and pays auth.usdcAmount to auth.sellerUsdcRecipient (307) plus executorFeeAmount to msg.sender (310-312). refundExpiredLock (235-250) needs no signature: after lockedUntil refundExpiredLock returns the locked USDC to auth.buyer (249). _recover (524-539) calls ecrecover at 536 and reverts BadSignature on a zero signer (537) or bad length, v or s; no ERC-1271 branch. Once the buyer's account has real code, ecrecover returns no address, so settleCsdUsdc reverts at 267; the seller who paid CSD is not paid, and the buyer gets the USDC back through refundExpiredLock after the lock. The contract has no owner, admin, setter or upgrade; DOMAIN_SEPARATOR and csdHeaderOracle are immutable (55-58, 152-164).

### Checks

- Header facts: block 26,438,999; verified source CsdUsdcSettlement; 8,927 bytes; proxy slots empty; no upgrade selector; owner() and admin() give no answer; csdHeaderOracle 0xe3ab8f88b2f283c792b5b336c4a53c384bdc5291; value 0.
- Ruled out: ERC-1271; _recover only calls ecrecover and reverts on a zero result.
- Ruled out: update path; no owner, admin or setter in the source, immutable oracle and domain separator, no proxy slot or upgrade function.
- Ruled out: another path for the seller; only settleCsdUsdc pays sellerUsdcRecipient, and it needs the buyer's signature; refundExpiredLock pays the buyer only.
- Ruled out: fixed gas; the ecrecover call forwards all gas.
- Related: csdusdcsettlement-8863f0c4-signature-rechecked (0x8863f0c4) and csdusdcsettlement-d8fe2edb-signature-rechecked (0xd8fe2edb) are earlier versions of this settlement with the same buyer-signature shape; this deployment has a different code hash and source.
- Deployment: block 25,476,286 from 0x942576129949810daacc27a12f28dddbe1081879; no events and no ETH or USDC at the block.

### History

- 2026-12-26: confirmed CRITICAL by the owner's census session (#4502), by R4.
- 2026-12-22: reported for #4355 by the escrow-shape scan; scaffolded at block 26438999.
