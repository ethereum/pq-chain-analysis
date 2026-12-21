---
id: shortorder-3c96c6e7-own-signature-only-exit
format: 2
title: ShortOrder short seller's coupon exit stops if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The seller's coupon leaves only by its own ECDSA signature; if its account takes real code, that
  exit stops.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  name: ShortOrder
  code: verified
  code_url: https://etherscan.io/address/0x3c96c6e76c403c774ba2ab023df5730375c09b2d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d79d64953424c53606277949205f621775360b5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Withdraw the coupon with nonActivationShortWithdrawal before the seller's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: place-sig
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 166
  - 167
  has: require( ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
    &&
  says: placeLong recovers the order signature and requires it to equal tokenUser[1], the short seller
  for:
  - notes
- id: place-pay
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 172
  - 173
  has: orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender] = safeAdd(orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender],msg.value);
    orderRecord[tokenUser[1]][orderHash].balance = safeAdd(orderRecord[tokenUser[1]][orderHash].balance,msg.value);
  says: placeLong credits the caller's ETH to its longBalance and to the order's balance
  for:
  - notes
- id: exercise-sig
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 202
  - 206
  has: require( ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
    && block.number > minMaxDMWCPNonce[3] && block.number <= minMaxDMWCPNonce[4] && orderRecord[tokenUser[1]][orderHash].balance
    >= minMaxDMWCPNonce[0]
  says: exerciseLong requires the recovered signer to be tokenUser[1] in the exercise window
  for:
  - notes
- id: exercise-pay
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 222
  - 223
  has: couponAmount = safeMul(orderRecord[tokenUser[1]][orderHash].coupon,couponProportion); msg.sender.transfer(safeAdd(couponAmount,orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender]));
  says: exerciseLong pays the caller its longBalance and coupon share
  for:
  - notes
- id: withdraw-sig
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 293
  - 299
  has: require( ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
    && block.number > minMaxDMWCPNonce[3] && block.number <= minMaxDMWCPNonce[4] && orderRecord[tokenUser[1]][orderHash].balance
    < minMaxDMWCPNonce[0] ); msg.sender.transfer(orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender]);
  says: nonActivationWithdrawal requires the recovered signer to be tokenUser[1] and pays the caller its longBalance
  for:
  - notes
- id: claim-admin
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  line: 231
  has: function claimDonations(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs) external onlyAdmin
    {
  says: claimDonations can be called only by the admin
  for:
  - evidence-2
  - justification
  - what
- id: claim-sig
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 244
  - 246
  has: require( ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
    && block.number > minMaxDMWCPNonce[4]
  says: claimDonations also requires the recovered signer to be tokenUser[1] after the window
  for:
  - evidence-2
  - justification
  - what
- id: short-pay
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 269
  - 275
  has: require( ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == msg.sender &&
    block.number > minMaxDMWCPNonce[3] && block.number <= minMaxDMWCPNonce[4] && orderRecord[tokenUser[1]][orderHash].balance
    < minMaxDMWCPNonce[0] ); msg.sender.transfer(orderRecord[msg.sender][orderHash].coupon);
  says: nonActivationShortWithdrawal requires the caller's own signature and pays only the caller's own coupon
  for:
  - action
  - evidence-1
  - justification
  - what
- id: change-admin
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 101
  - 102
  has: function changeAdmin(address _admin) external onlyAdmin { admin = _admin;
  says: changeAdmin only sets the admin address and cannot change the signature check
  for:
  - action
  - evidence-3
  - what
- id: deposit-open
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  line: 132
  has: function depositCoupon(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs) external payable
    {
  says: depositCoupon is external payable with no owner or pause modifier
  for:
  - notes
- id: place-open
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  line: 153
  has: function placeLong(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs) external payable
    {
  says: placeLong is external payable with no owner or pause modifier
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address when the recovered account has real code and still recovers a delegation
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall function
  for:
  - action
  - evidence-3
  - what
- id: no-impl-slot
  storage: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - what
- id: admin-slot
  storage: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  slot: '0x0'
  is: '0x0000000000000000000000008d79d64953424c53606277949205f621775360b5'
  says: storage slot 0 holds the admin address 0x8d79d64953424c53606277949205f621775360b5
  for:
  - admin
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-3
- id: short-sig
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 269
  - 270
  has: require( ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == msg.sender &&
  says: nonActivationShortWithdrawal requires the recovered signer to be the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy-sig
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 177
  - 182
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",longTransferHash[0]),v,hashRS[1],hashRS[2]) == sellerShort[1]
    && msg.value >= amountNonceExpiry[0]
  says: buyLong checks only the short seller's signature over a one-byte hash and a price floor the seller sets
  for:
  - notes
- id: buy-move
  source: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  file: ShortOrder.sol
  lines:
  - 183
  - 185
  has: sellerShort[0].transfer(msg.value); orderRecord[sellerShort[1]][hashRS[0]].longBalance[msg.sender] = orderRecord[sellerShort[1]][hashRS[0]].longBalance[sellerShort[0]];
    orderRecord[sellerShort[1]][hashRS[0]].longBalance[sellerShort[0]] = uint(0);
  says: buyLong pays the long the caller's msg.value and moves its longBalance to the caller
  for:
  - notes
- id: buy-call
  call: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  data: '0xac8c5e8e00000000000000000000000011111111111111111111111111111111111111110000000000000000000000005f2dfbcb62c7b0f223c2f0cec8cb3463a1d2ca2e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c222222222222222222222222222222222222222222222222222222222222222227cad17440affed7021a2efb8661e88a68707e498ca3279684fb8fecbd9cd33b34fb18045d602556379242703971f7dc7ba8ff8fe70f7e9f22ac301790aa67cd'
  from: '0x5f2dfbcb62c7b0f223c2f0cec8cb3463a1d2ca2e'
  override:
    '0x3c96c6e76c403c774ba2ab023df5730375c09b2d':
      stateDiff:
        '0x922251b9871a1fcc52ae00caef956544ae9c10f17d308d085650ec5a8b47e313': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0x21fe6f4458e51fa7be1da676e9ea41d441885e802b1c4b74895db5202d65e9f0': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: 0x
  says: a buyLong call from the seller's own key with price floor 0 and msg.value 0 succeeds against a longBalance
    of 1 ETH
  for:
  - notes
- id: code-size
  code: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  is: contract
  bytes: 10570
  says: the address holds the 10,570-byte ShortOrder contract code
  for:
  - notes
- id: place-selector
  selector: '0x3c96c6e76c403c774ba2ab023df5730375c09b2d'
  fn: placeLong(address[2],uint256[8],uint8,bytes32[2])
  says: the runtime code carries placeLong's selector, matching the verified source
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c96c6e7, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-15 is wrong; the short seller can already take the long''s deposit without migrating
    via buyLong (it signs the transfer itself, sets the price floor to 0, moves the long''s longBalance to the caller
    and withdraws it with exerciseLong/nonActivationShortWithdrawal), so by Choosing between patterns step 2 this
    is a migration notice (PQ-16), not PQ-15.; severity: HIGH is wrong for the same reason; a migration notice is
    INFORMATIONAL.; justification: should say the seller''s own key stops wo (the card was edited after this answer)'
- who: reader-171, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: ShortOrder 0x3c96c6e7 (verified source, no upgrade) is not PQ-15: the short seller can already
    take the long''s deposit without migrating, since buyLong requires only the seller''s own signature, moves the
    long''s longBalance to the caller for msg.value 0, and exerciseLong/nonActivationWithdrawal pays it to msg.sender.
    The remaining migration notice is PQ-16 own-signature-only-exit, INFORMATIONAL, liveness: the seller''s own
    coupon leaves only by its own ECDSA signature in nonActivationShortWithdrawal (claimDonations is admin-only
    and also recovers the seller); if the seller''s account takes real code, that exit stops (a delegation still
    recovers). The contract holds no ETH at the block and cannot be upgraded. Corrected per refuter: pattern PQ-15
    to PQ-16, severity HIGH to INFORMATIONAL, title/justification/What happens rewritten around the seller''s own
    coupon exit, action tells the seller to withdraw its coupon with nonActivationShortWithdrawal before migrating,
    and the long''s deposit is explained as already takeable by the seller without migrating. Confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: nonActivationShortWithdrawal requires ecrecover == msg.sender and pays only that caller's coupon, with no ERC-1271, no upgrade path and no other exit for the seller's coupon; the card states the path is live and the amended text's vouch covers it."
  claims: "d31d9a03532497997ed888e2c25ac58a026bbe821499d856efe0bda8e19bc69f"
related: []
---

## What happens

The seller's coupon leaves only by its own ECDSA signature in nonActivationShortWithdrawal; claimDonations is admin-only and also checks it. If the seller's account takes real code, the exit stops; an EIP-7702 delegation keeps working. The contract holds no ETH at the block and cannot be upgraded.

## Evidence

- [nonActivationShortWithdrawal](https://etherscan.io/address/0x3c96c6e76c403c774ba2ab023df5730375c09b2d#code) requires the recovered signer to be the caller and pays the caller's own coupon.
- [claimDonations](https://etherscan.io/address/0x3c96c6e76c403c774ba2ab023df5730375c09b2d#code) is admin-only and requires the recovered signer to be tokenUser[1], the short seller.
- [The contract](https://etherscan.io/address/0x3c96c6e76c403c774ba2ab023df5730375c09b2d) holds no ETH at the block; its source has no ERC-1271 path, no upgrade function, and changeAdmin only sets the admin.

## Reviewer notes

### Mechanism

ShortOrder.sol is verified source with no upgrade function. nonActivationShortWithdrawal (lines 256-278) requires ecrecover over the signed order hash to equal msg.sender (line 270) and pays that caller its orderRecord[msg.sender][orderHash].coupon (line 275); claimDonations (231-254) is onlyAdmin and also requires ecrecover == tokenUser[1] (line 245), paying the admin. So the seller's own coupon leaves only by the seller's ECDSA signature. Under EIP-8151 ecrecover returns no address when the recovered account has real code (a 7702 delegation still recovers), so the seller's coupon exit stops. The long's deposit is not a PQ-15 loss: buyLong (177-187) checks only the seller's signature over a hash the seller signs, with a price floor the seller sets, moves the long's longBalance to the caller for msg.value 0, and exerciseLong/nonActivationWithdrawal pays that longBalance to msg.sender; the seller can already take the long's deposit without migrating. At the block the contract holds no ETH; depositCoupon (132) and placeLong (153) have no pause or owner modifier. changeAdmin (101-103) only sets the admin address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-15: the short seller can already take the long's deposit without migrating: buyLong (lines 177-187) requires only the seller's own signature, moves the long's longBalance to the caller for msg.value 0, and exerciseLong/nonActivationWithdrawal pays it to msg.sender; the seller's own key is what stops, so this is a migration notice.
- Ruled out: An ERC-1271 path: the runtime code holds no ERC-1271 selector (no-1271), and the exits compare ecrecover with msg.sender or tokenUser[1] (lines 270, 245).
- Ruled out: A direct path for the seller's coupon: nonActivationShortWithdrawal (lines 270-275) requires the caller's own signature; claimDonations (lines 231, 245) is admin-only and requires the seller's signature.
- Ruled out: An update path: no upgradeToAndCall selector (no-upgrade), the EIP-1967 implementation slot is empty (no-impl-slot), and changeAdmin only sets the admin address (lines 101-102).
- Ruled out: A closed path at the block: the contract has no pause, and depositCoupon (line 132) and placeLong (line 153) have no modifier, so new orders and coupons can still use the path.
- Ruled out: The long's exercise and withdrawal fail for a seller with real code, but the seller could already take the deposit without migrating, so that is not an EIP-8151 loss (buy-sig, buy-move, buy-call).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
