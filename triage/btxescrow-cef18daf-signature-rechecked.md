---
id: btxescrow-cef18daf-signature-rechecked
format: 2
title: "Buyers' manual USDC deposits lock if the funding authorizer takes real code"
status: candidate
severity: HIGH
justification: "No update path: real code at the funding authorizer locks USDC a buyer already sent to its manual deposit address."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be"
  name: "BtxEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcba65fa9a74488c057dac33e9bbbc1cbbe33f0e5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Finalize manual deposits before the funding authorizer's account takes real code, or deploy an escrow whose check accepts code."
evidence_level: source
checks:
- id: recover
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  line: 962
  has: signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - what
  - evidence-1
  - justification
- id: fa-imm
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  line: 128
  has: address public immutable fundingAuthorizer;
  says: the funding authorizer is immutable
  for:
  - what
  - action
  - justification
- id: finalize-recover
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  line: 315
  has: if (_recoverUnprefixed(_fundingDigest(dealId, terms, reservationId, authorizationValidUntil), authorization) != fundingAuthorizer) revert Unauthorized();
  says: finalizeManualFunding needs the funding authorizer's signature
  for:
  - what
  - evidence-1
- id: refund-recover
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  line: 345
  has: if (_recoverUnprefixed(_fundingDigest(dealId, terms, reservationId, authorizationValidUntil), authorization) != fundingAuthorizer) revert Unauthorized();
  says: refundManualDeposit needs the same funding authorizer signature
  for:
  - what
  - evidence-1
  - justification
- id: refund-too-early
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  lines:
  - 345
  - 350
  has: if (block.timestamp <= authorizationValidUntil && !offerAlreadyFunded) revert TooEarly();
  says: refundManualDeposit's time check sits after its signature check
  for:
  - what
  - justification
- id: only-escrow
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  lines:
  - 35
  - 46
  has: if (msg.sender != escrow) revert ReceiverTransferFailed();
  says: the deposit receiver moves funds only when the escrow calls it
  for:
  - what
  - evidence-2
  - justification
- id: manual-address
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  lines:
  - 901
  - 906
  has: return address(uint160(uint256(digest)));
  says: the deposit receiver address is a deterministic CREATE2 address
  for:
  - what
  - evidence-2
- id: manual-addr-call
  call: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  fn: manualDepositAddress(bytes32,bytes32,address)(address)
  args:
  - '0x0b422d234cfa31fa90d41c8a0cd3d112286f9ea8432b227691cbf82f221f1ae6'
  - '0xde05ec276b4e770ad98401c513a53c636432d1582f0cab702d0271b732be215e'
  - '0xddd7ba61403dcd282da3a321034522873aa843cc'
  is: '0x35eb660d14346a297127a0a31d49c7735d374784'
  says: the recorded manual deposit went to the address derived from this deal
  for:
  - evidence-2
  - what
- id: deposit-transfer
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25497217
  to: 25497217
  topics:
  - null
  - '0x00000000000000000000000035eb660d14346a297127a0a31d49c7735d374784'
  has: '0x000000000000000000000000000000000000000000000000000000000004baf0'
  says: USDC moved to the deposit receiver before finalize
  for:
  - evidence-2
  - what
- id: fa-call
  call: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  fn: fundingAuthorizer()(address)
  is: '0x0ef8e3bcbaccee8b8b8ef898e9c51543c1eca1ab'
  says: the immutable funding authorizer at the block
  for:
  - notes
  - justification
- id: fa-code
  code: '0x0ef8e3bcbaccee8b8b8ef898e9c51543c1eca1ab'
  is: empty
  says: the funding authorizer account has no code at the block
  for:
  - notes
  - justification
- id: fa-nonce
  nonce: '0x0ef8e3bcbaccee8b8b8ef898e9c51543c1eca1ab'
  is: 0
  says: the funding authorizer has never sent a transaction
  for:
  - notes
- id: admin-call
  call: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  fn: admin()(address)
  is: '0xcba65fa9a74488c057dac33e9bbbc1cbbe33f0e5'
  says: the admin address at the block
  for:
  - admin
  - notes
- id: admin-code
  code: '0xcba65fa9a74488c057dac33e9bbbc1cbbe33f0e5'
  is: empty
  says: the admin is an account with no code
  for:
  - notes
- id: admin-pause
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  lines:
  - 188
  - 192
  has: if (msg.sender != admin) revert Unauthorized();
  says: the admin can only set the pause flag
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
  - justification
- id: no-proxy
  storage: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - justification
- id: paused
  call: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  fn: paused()(bool)
  is: false
  says: the escrow is not paused at the block
  for:
  - notes
  - what
- id: self-refund
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  lines:
  - 571
  - 586
  has: function selfRefund(bytes32 dealId) external {
  says: after finalize the buyer can refund without a signature
  for:
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  is: '0'
  says: the escrow holds no USDC at the block
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a298e2-bad3-7189-8dca-79bfd13b40cd"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This escrow lets a buyer send USDC to a deterministic deposit address before finalizing. Finalize and refund both recover the funding authorizer's signature. If that account takes real code, both checks fail and the buyer's USDC stays locked in the deposit receiver.

## Evidence

- [finalizeManualFunding](https://etherscan.io/address/0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be#code) and [refundManualDeposit](https://etherscan.io/address/0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be#code) both require the funding authorizer's signature.
- A manual deposit [transfer](https://etherscan.io/tx/0x288604df6d5362c46cd5a1e29e7527f7bd5120c0dd4c64265342871326367f84) sent USDC to the [deposit receiver](https://etherscan.io/address/0x35eb660d14346a297127a0a31d49c7735d374784#code) before finalize; only the escrow can move it.
- The [contract](https://etherscan.io/address/0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be#code) has no proxy slot or upgrade function; its admin can only pause, and the funding authorizer is immutable.

## Reviewer notes

### Mechanism

BtxEscrow V7 lets a buyer pay from a wallet that cannot call the contract: manualDepositAddress (233) returns a CREATE2 address from _manualDepositAddress (901-906) (chain id, escrow, deal id, reservation id, refund wallet; ManualDepositReceiver(usdc, escrow)). The buyer sends USDC to it. finalizeManualFunding (305) recovers the immutable fundingAuthorizer (128, 180) over _fundingDigest (868-877), binding the terms, reservationId and validUntil; the recovery must equal fundingAuthorizer (315) before the receiver is swept into escrow (912-921). refundManualDeposit (336) checks the same digest and signer (345) before sending the receiver's balance to terms.buyer (923-929, 44-46). The receiver's sweepToEscrow (40) and refundTo (44) are onlyEscrow (35-38); before finalize manualReceiverByDeal is not recorded, so sweepManualDepositSurplus reverts. _recoverUnprefixed (949-963) calls ecrecover (962) and returns address(0) on a bad length, v or s; no ERC-1271 branch. Once fundingAuthorizer has real code, ecrecover returns no address: finalizeManualFunding reverts Unauthorized at 315 and refundManualDeposit at 345, before its TooEarly check at 350, locking the USDC sent to the receiver. fundingAuthorizer is immutable, admin can only setPaused (188-192), no proxy or upgrade.

### Checks

- Header facts: block 26,438,999; verified source; 24,500 bytes; proxy slots empty; no upgrade selector; admin() 0xcba65fa9... (no code, nonce 21); fundingAuthorizer() 0x0ef8e3bc... (no code, nonce 0); paused false; oracleThreshold 2; value 0.
- Ruled out: the signer can take back what the buyer relies on without migrating. fundingAuthorizer has no function here; only the escrow can call the receiver, and only after the recovery matches.
- Ruled out: another path before finalize. Receiver functions are onlyEscrow; manualReceiverByDeal is written only in finalize (320, 451); refundManualDeposit needs the same signature. After finalize, selfRefund (571) and refundExpired (580) refund without a signature.
- Ruled out: update path. No proxy, no upgrade, admin only pauses, fundingAuthorizer immutable.
- Ruled out: ERC-1271 or code-size branch; _recoverUnprefixed only ecrecover, zero on malformed signature.
- Ruled out: fixed gas; ecrecover forwards all gas, not PQ-14.
- On-chain: block 25497217 USDC transfer of 310,000 atomic ($0.31) from 0xad347d00... to receiver 0x35eb660d...; manualDepositAddress(dealId, reservationId, buyer) returns that receiver; tx 0x191e8a54... (block 25497222) called finalizeManualFunding; refundExpired refunded at block 25497538. No USDC or ETH at the block.
- Related open rows: 0xe03a3f7c... (BtxEscrow, same manual-deposit path, reader-201); 0xd834abb1... (unverified deal escrow, pool). 0x516198f6... (older BtxEscrow without manual deposits) is carded as btxescrow-516198f6-fixed-signer.

### History

- 2026-12-22: reported for #4355 after reader-200 left the BtxEscrow row as a question on #4298; scaffolded at block 26438999.
