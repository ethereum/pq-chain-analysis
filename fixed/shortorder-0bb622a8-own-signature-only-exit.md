---
id: shortorder-0bb622a8-own-signature-only-exit
format: 2
title: Short seller's coupon locks if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the seller moves to real code; its coupon needs its own signature, and it can already
  take buyers' ETH.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  name: ShortOrder
  code: verified
  code_url: https://etherscan.io/address/0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
value:
  usd: 8
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Call nonActivationShortWithdrawal to withdraw the seller's coupon before moving the account to real code;
  a delegation works.
evidence_level: source
checks:
- id: no-impl
  storage: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - evidence-3
- id: admin-slot
  storage: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  slot: '0x0'
  is: '0x00000000000000000000000026a5ee1f601c47c820cf102ce0d16092d062379e'
  says: storage slot 0 holds the admin 0x26a5ee1f601c47c820cf102ce0d16092d062379e
  for:
  - admin
- id: place-fn
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 154
  has: function placeLong(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs) external payable
    {
  says: placeLong is permissionless and takes a seller-signed order
  for:
  - what
- id: place-sig
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 168
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1] &&
  says: placeLong requires ecrecover of the order hash to equal the seller tokenUser[1]
  for:
  - what
- id: place-credit
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  lines:
  - 173
  - 174
  has: orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender] = safeAdd(orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender],msg.value);
    orderRecord[tokenUser[1]][orderHash].balance = safeAdd(orderRecord[tokenUser[1]][orderHash].balance,msg.value);
  says: placeLong credits the buyer's ETH to its long balance and the order's balance
  for:
  - what
  - whose
- id: exercise-fn
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 197
  has: function exerciseLong(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs) external {
  says: exerciseLong is callable by anyone
  for:
  - evidence-2
  - justification
  - what
- id: exercise-sig
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  lines:
  - 210
  - 215
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1] && block.number
    > minMaxDMWCPNonce[3] && block.number <= minMaxDMWCPNonce[4] && orderRecord[tokenUser[1]][orderHash].balance
    >= minMaxDMWCPNonce[0]
  says: exerciseLong re-checks the seller's signature after the exercise window opens
  for:
  - evidence-2
  - justification
  - what
- id: exercise-pay
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  lines:
  - 229
  - 234
  has: msg.sender.transfer(safeAdd(couponAmount,orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender]));
  says: exerciseLong pays the caller its coupon share plus its long balance and zeroes it
  for:
  - evidence-2
  - justification
  - what
- id: short-fn
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 264
  has: function nonActivationShortWithdrawal(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs)
    external {
  says: nonActivationShortWithdrawal is the short seller's own coupon withdrawal
  for:
  - action
  - evidence-1
  - justification
  - what
- id: short-sig
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 278
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == msg.sender &&
  says: nonActivationShortWithdrawal requires ecrecover to equal the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: short-pay
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 282
  has: msg.sender.transfer(orderRecord[msg.sender][orderHash].coupon);
  says: it pays only the caller's own coupon, not a holder's long balance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-coupon
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 150
  has: orderRecord[msg.sender][orderHash].coupon = safeAdd(orderRecord[msg.sender][orderHash].coupon,msg.value);
  says: depositCoupon credits the ETH sent to the caller's coupon
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - action
  - justification
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  is: '4680000000000000'
  says: the contract holds 0.00468 ETH
  for:
  - evidence-3
  - whose
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - justification
  - what
- id: buy-fn
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 178
  has: function buyLong(address[2] sellerShort,uint[5] amountNonceExpiryDM,uint8 v,bytes32[3] hashRS) external payable
    {
  says: buyLong is permissionless and takes the seller's signature
  for:
  - evidence-2
  - justification
  - what
- id: buy-sig
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  line: 186
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",longTransferHash),v,hashRS[1],hashRS[2]) == sellerShort[1]
    &&
  says: buyLong's only signer is the short seller sellerShort[1]
  for:
  - evidence-2
  - justification
  - what
- id: buy-moves
  source: '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea'
  file: ShortOrder.sol
  lines:
  - 192
  - 193
  has: orderRecord[sellerShort[1]][hashRS[0]].longBalance[msg.sender] = orderRecord[sellerShort[1]][hashRS[0]].longBalance[sellerShort[0]];
    orderRecord[sellerShort[1]][hashRS[0]].longBalance[sellerShort[0]] = uint(0);
  says: buyLong moves sellerShort[0]'s long balance to msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: buy-take-sim
  call: '0x000000000000000000000000000000000000c0de'
  data: '0x00000000'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x5a61271010600957005b6101646100716000396000600061016460006000730bb622a8c564bdc98e8f40f23e5077cd4a8699ea5af16080526101a46101d561020039600060006101a46102006000730bb622a8c564bdc98e8f40f23e5077cd4a8699ea5af16060524760a05260606060f31761eab4000000000000000000000000ef02b7f62e72fced84e41458465814f57776fa10000000000000000000000000a1c2de6b24649195442c7105dec285003104c4d30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c4b0fd261ce3cd7239a713cbd4dc6b491e1e53424bc585272ede6bd8f1afe29db5b30951d279919f8bdf20f94aca2ce88a972f5a59515783ad77196ee4a378da93d793b91a677a269b35c07fa6734c849fc45d885a7cfe9b29d6a0dc058aadfd8677ffb0d0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a1c2de6b24649195442c7105dec285003104c4d30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b0c68820b7ffcf96ca36cd4a976a2ab43670e0c2cc2be71ea9d2dd4bc161c087f2bc471b4be218175f2c952208194bab2dbd02f4c173745e069eca4f8237a3dd2'
    '0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea':
      stateDiff:
        '0x4546b2879a6339959c680dcbbbb34589395a545a2247556c0d962cd6ed8afdaf': '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
        '0xbd70962a378ad79fb9f3cec1aef18a0405dc8fb09b3f4fcc60790eb27bf6632b': '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000038d7ea4c68000'
  says: with the buyer's 0.001 ETH long balance set, the seller's buyLong and exerciseLong signatures pay the caller
    0.001 ETH
  for:
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0bb622a8, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-15 is wrong; the seller can already take the buyer''s ETH without migrating (buyLong
    with sellerShort[0]=buyer, sellerShort[1]=seller, price 0, then exerciseLong/nonActivationWithdrawal with its
    order signature; the state-override call at block 26438999 succeeds and pays the caller 0.001 ETH), so the buyer
    never had a claim the seller could not void and this is a migration notice (INFORMATIONAL, PQ-16/PQ-17 by step
    3), not a rated finding.; severity: HIGH is wrong for the same reason; (the card was edited after this answer)'
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-16 own-signature-only-exit: ShortOrder 0x0bb622a8 pays a seller''s own coupon only to
    its signature; the seller can already take buyers'' ETH through buyLong and exerciseLong, so the buyer''s loss
    is not a rated PQ-15 finding. Real code locks the seller''s coupon; migration notice INFORMATIONAL funds-locked,
    covered by the amended vouch. Refuter objected to PQ-15 and HIGH; corrected pattern, issue, severity, title,
    what, evidence and ruled_out; settled with note. Reworded non-public check notes per lead.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the seller can already take buyers' ETH via buyLong and exerciseLong, and its own coupon needs its own signature; PQ-16 migration notice fits."
  claims: "6be4cf8d7545a44084f89ea22bdec1f3d146588662ad2c9ed3c4899776ae734b"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seller is the only address the check can match (ecrecover == msg.sender), so it sends
    nonActivationShortWithdrawal itself and its own account code runs first in that transaction and vouches for
    the order signature; the transfer then pays the seller's warm account in its own transaction, which does not
    lock under the owner's #3455 ruling. A delegation still signs and works without the vouch."
related: []
---

## What happens

A short seller deposits a coupon and signs an order; buyers place ETH against it. The seller can already take the buyer's ETH with its signature through buyLong and exerciseLong. If its account takes real code, its own coupon, paid only to its signature, locks; a delegation works.

## Evidence

- [nonActivationShortWithdrawal](https://etherscan.io/address/0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea#code) pays the caller's coupon only when ecrecover equals the caller.
- [buyLong](https://etherscan.io/address/0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea#code) moves a buyer's long balance to the caller on the seller's signature, and exerciseLong pays it out.
- The [contract](https://etherscan.io/address/0x0bb622a8c564bdc98e8f40f23e5077cd4a8699ea#code) holds 0.00468 ETH and has no upgrade function.

## Reviewer notes

### Mechanism

placeLong (154-176) accepts a buyer's ETH on the seller's ECDSA order signature; depositCoupon (134-152) credits the caller's coupon on its own signature. nonActivationShortWithdrawal (264-285) requires ecrecover == msg.sender (278) and transfers orderRecord[msg.sender][orderHash].coupon to the caller (282); no other function returns the coupon. buyLong (178-195) takes the seller's signature, pays sellerShort[0] the price (191) and moves sellerShort[0]'s longBalance to msg.sender (192-193); exerciseLong (197-237) then pays msg.sender that longBalance plus its coupon share on the seller's signature (211, 231). The seller can take the buyer's long ETH without migrating (buy-take-sim); migrating adds nothing to its power. The seller loses its own coupon: ecrecover returns nothing for an account with real code (a delegation still recovers), so nonActivationShortWithdrawal reverts and the coupon stays locked. The amended text lets the seller's own account code vouch in the withdrawal; no ERC-1271 path, and no function or upgrade changes the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated signature-rechecked finding: the seller can already take the buyer's ETH without migrating (buyLong with price 0 moves sellerShort[0]'s longBalance to the caller, then exerciseLong pays it out; buy-take-sim), so the buyer never had a claim the seller could not void; this is a migration notice (PQ-16 for the seller's own coupon).
- Ruled out: ERC-1271: no isValidSignature selector, plain or shifted, in the code; every check compares ecrecover with tokenUser[1] or msg.sender.
- Ruled out: a direct call for the seller's coupon: nonActivationShortWithdrawal requires ecrecover == msg.sender (278), and depositCoupon also requires the caller's signature; no function returns the coupon without a signature.
- Ruled out: an update path: no proxy (EIP-1967 slot empty), no upgradeTo selector; admin slot 0 is EOA 0x26a5ee1f601c47c820cf102ce0d16092d062379e (no code, nonce 54), changeAdmin only replaces it (101-103), and claimDonations needs the seller's signature (253).
- Ruled out: Nobody-migrating failure: the recovery calls get gasleft() minus 25,710, not a fixed amount; the dossier has no failing transaction or replay.
- Ruled out: Other copies: the dossier lists none, and the address runs its own code.
- Ruled out: the buyer's long balance: exerciseLong and nonActivationWithdrawal pay longBalance[msg.sender] on the seller's signature, but the seller can already take it via buyLong, so the migration notice is the seller's own coupon.
- Ruled out: the amended text covers this notice: the seller sends nonActivationShortWithdrawal and its own account code can vouch in that transaction, so no unfixed field.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
