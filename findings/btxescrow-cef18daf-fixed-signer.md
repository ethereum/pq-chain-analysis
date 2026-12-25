---
id: btxescrow-cef18daf-fixed-signer
format: 2
title: "BTX escrow locks deposits if its fixed funding or oracle keys take real code"
status: confirmed
severity: CRITICAL
justification: "Nothing breaks until a funding or oracle key takes real code; no function can replace those keys."
category: migration-notice
pattern: PQ-17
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
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Finalize or refund manual deposits and settle open deals before a key takes real code, or deploy an escrow with new keys."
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
- id: used-id
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  lines:
  - 343
  - 344
  has: "if (deals[dealId].status != Status.None) revert InvalidState();"
  says: the refund refuses a deal id that is already in use
  for:
  - notes
- id: used-reservation
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  line: 344
  has: "if (reservationId == bytes32(0) || usedFundingReservation[reservationId]) revert InvalidAttestation();"
  says: the refund refuses a reservation that is already used
  for:
  - notes
- id: oracles-set
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  line: 184
  has: "isOracle[oracles_[i]] = true;"
  says: the constructor sets the oracle keys and nothing else writes them
  for:
  - what
  - justification
  - evidence-3
- id: oracle-quorum
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  line: 937
  has: "if (!isOracle[signer] || signer <= previous) revert InvalidAttestation();"
  says: each payout signature must recover to an oracle key
  for:
  - what
  - justification
- id: release-pay
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  lines:
  - 548
  - 566
  has: "if (!usdc.transfer(deal.seller, sellerAmount)) revert TransferFailed();"
  says: release pays the seller after the oracle quorum
  for:
  - what
- id: oracle-threshold
  call: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  fn: oracleThreshold()(uint8)
  is: '2'
  says: two oracle signatures are needed
  for:
  - what
- id: buyer-funds
  source: '0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be'
  file: contracts/BtxEscrow.sol
  lines:
  - 241
  - 264
  has: "if (!usdc.transferFrom(msg.sender, address(this), terms.deposit)) revert TransferFailed();"
  says: the escrow holds the buyer's own USDC
  for:
  - whose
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
- who: "skylenet:T-01a298e2-bad3-7189-8dca-79bfd13b40cd, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact re-ran ok; the key is fixed after deployment or its one-time setting, users submit its signatures, so PQ-17 and third-party hold."
  claims: "9ee58bfdcf2f9c97cd037c64e07e291768a2b5d9969ba2111a5190fd13977faa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: R3/R4 holds: a buyer's USDC at a deposit address moves only on the immutable funding key's signature, for finalize and refund alike; no setter or upgrade, and the admin only pauses."
  claims: "5b3fab5c8f6c980c5cdf8aaf734fad1662d06f5f9ae39f1a2b1f6756b6b33d8e"
related: []
---

## What happens

A fixed key signs every deposit, and two of three fixed oracle keys sign every payout to a seller. If the funding key's account takes real code, USDC already sent to a manual deposit address can be neither finalized nor refunded. Buyers and sellers cannot make a key vouch.

## Evidence

- [finalizeManualFunding](https://etherscan.io/address/0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be#code) and [refundManualDeposit](https://etherscan.io/address/0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be#code) both require the funding authorizer's signature.
- A manual deposit [transfer](https://etherscan.io/tx/0x288604df6d5362c46cd5a1e29e7527f7bd5120c0dd4c64265342871326367f84) sent USDC to the [deposit receiver](https://etherscan.io/address/0x35eb660d14346a297127a0a31d49c7735d374784#code) before finalize; only the escrow can move it.
- The [contract](https://etherscan.io/address/0xcef18daf0bb0cb1ce90a68e63d513403bb70d7be#code) has no proxy slot or upgrade function; its admin can only pause, and the funding key and the oracle keys are set at deployment.

## Reviewer notes

### Mechanism

A buyer whose wallet cannot call the contract sends USDC to a CREATE2 address derived from the deal id, the reservation id and its refund wallet (901-906). finalizeManualFunding (305) and refundManualDeposit (336) both recover the immutable fundingAuthorizer (128) over the same digest (315, 345) before the receiver moves its USDC, and the receiver answers only the escrow (35-46). _recoverUnprefixed (949-963) uses ecrecover alone, so with real code at the authorizer both revert Unauthorized and the USDC stays in the receiver. Direct deposits need the same key. After finalize, selfRefund (571) and refundExpired (580) need no signature unless the deal is pending. The admin only pauses (188-192); there is no proxy or upgrade.

### Checks

- Header facts: block 26,438,999; verified source; 24,500 bytes; proxy slots empty; no upgrade selector; admin() 0xcba65fa9... (no code, nonce 21); fundingAuthorizer() 0x0ef8e3bc... (no code, nonce 0); paused false; oracleThreshold 2; value 0.
- Ruled out: PQ-15, as first filed. Finalize and refund also refuse a deal id or a reservation that is already used (312-314, 343-344), and only the authorizer's own signatures decide what uses them. So the authorizer can already make a signed deposit fail without migrating, and migrating adds nothing ("Choosing between patterns", step 2). This also answers the question left on #4298 and on 0xe03a3f7c. Whether a buyer holds the signature when it pays no longer decides it.
- Oracles: release and the conflicted refund need two of three keys set only in the constructor; with fewer than two left, sellers are not paid, and a pending deal leaves only by cooperativeRefund with the seller's signature.
- Ruled out: fixed gas; ecrecover forwards all gas, not PQ-14.
- Ruled out: ERC-1271, an update path, a fixed gas amount: ecrecover alone with all gas; no setter, proxy or upgrade.
- On-chain: block 25497217 USDC transfer of 310,000 atomic ($0.31) from 0xad347d00... to receiver 0x35eb660d...; manualDepositAddress(dealId, reservationId, buyer) returns that receiver; tx 0x191e8a54... (block 25497222) called finalizeManualFunding; refundExpired refunded at block 25497538. No USDC or ETH at the block.

### History

- 2026-12-22: reported for #4355 after reader-200 left the BtxEscrow row as a question on #4298; scaffolded at block 26438999.
- 2026-12-22: #4393: re-patterned from PQ-15 (HIGH) to PQ-17, and the oracle keys added, like btxescrow-516198f6.
- 2026-12-22: #4393: confirmed by a session other than its finder.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
