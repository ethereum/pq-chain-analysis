---
id: btxescrow-ffbce895-fixed-signer
format: 2
title: "BTX escrow locks deposits if its fixed funding or oracle keys take real code"
status: confirmed
severity: CRITICAL
justification: "Nothing breaks until a funding or oracle key takes real code; no function can replace those keys."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-22
block: 26684592
contract:
  address: "0xffbce895b401163e5937fb0fdb78082869f3c4c7"
  name: "BtxEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffbce895b401163e5937fb0fdb78082869f3c4c7#code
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
action: "Finalize open manual deposits and settle open deals before a key takes real code, or deploy an escrow with new keys."
evidence_level: source
checks:
- id: recover
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 723
  has: signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - what
  - action
- id: fa-imm
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 103
  has: address public immutable fundingAuthorizer;
  says: the funding authorizer is immutable
  for:
  - what
  - justification
  - action
- id: oracle-ctor
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  lines:
  - 153
  - 156
  has: isOracle[oracles_[i]] = true;
  says: the oracle set is written only in the constructor
  for:
  - what
  - justification
- id: threshold
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 152
  has: oracleThreshold = 2;
  says: release needs two oracle signatures
  for:
  - what
- id: finalize-recover
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 264
  has: if (_recoverUnprefixed(_fundingDigest(dealId, terms, reservationId, authorizationValidUntil), authorization) != fundingAuthorizer) revert Unauthorized();
  says: finalizing a manual deposit needs the funding authorizer's signature
  for:
  - what
  - evidence-1
- id: receiver-sweep
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  lines:
  - 40
  - 43
  has: if (amount > 0 && !token.transfer(escrow, amount)) revert ReceiverTransferFailed();
  says: a manual deposit receiver sends its USDC only to the escrow
  for:
  - evidence-1
  - justification
- id: finalize-reuse
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  lines:
  - 261
  - 263
  has: usedFundingReservation[reservationId]
  says: finalizing refuses an offer or reservation already used
  for:
  - notes
- id: quorum
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 698
  has: if (!isOracle[signer] || signer <= previous) revert InvalidAttestation();
  says: each attestation signature must recover to an oracle
  for:
  - what
  - evidence-2
- id: release-quorum
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 439
  has: _requireOracleQuorum(digest, validUntil, signatures);
  says: release pays the seller only after the oracle quorum
  for:
  - what
  - evidence-2
- id: release-pay
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 444
  has: if (!usdc.transfer(deal.seller, sellerAmount)) revert TransferFailed();
  says: release pays the seller from the deposit
  for:
  - evidence-2
- id: coop-refund
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 478
  has: if (_recover(digest, sellerAuthorization) != deal.seller) revert Unauthorized();
  says: a pending deal is refunded only with the seller's signature
  for:
  - notes
- id: self-refund
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  line: 452
  has: if (deal.status != Status.Funded || block.timestamp < deal.refundAvailableAt) revert TooEarly();
  says: the buyer's own refund needs a deal not yet pending
  for:
  - notes
- id: admin-pause
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  lines:
  - 159
  - 163
  has: if (msg.sender != admin) revert Unauthorized();
  says: the admin can only pause
  for:
  - evidence-3
  - justification
- id: no-redirect
  source: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  file: contracts/BtxEscrow.sol
  lines:
  - 47
  - 48
  has: Admins may pause
  says: the source states the escrow is not upgradeable and admins cannot redirect funds
  for:
  - evidence-3
  - justification
- id: fa
  call: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  fn: fundingAuthorizer()(address)
  is: '0x0ef8e3bcbaccee8b8b8ef898e9c51543c1eca1ab'
  says: the funding authorizer at the block
  for:
  - notes
- id: fa-code
  code: '0x0ef8e3bcbaccee8b8b8ef898e9c51543c1eca1ab'
  is: empty
  says: the funding authorizer has no code at the block
  for:
  - notes
- id: oracle-1
  call: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  fn: isOracle(address)(bool)
  args:
  - '0x9777beeeab6260a28c990c8e721772c19f785b68'
  is: true
  says: an oracle key from the constructor arguments
  for:
  - notes
- id: oracle-1-code
  code: '0x9777beeeab6260a28c990c8e721772c19f785b68'
  is: empty
  says: that oracle key has no code at the block
  for:
  - notes
- id: oracle-2
  call: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  fn: isOracle(address)(bool)
  args:
  - '0x75ee63aada999d1b2263b6edb414537ed63c067a'
  is: true
  says: an oracle key from the constructor arguments
  for:
  - notes
- id: oracle-2-code
  code: '0x75ee63aada999d1b2263b6edb414537ed63c067a'
  is: empty
  says: that oracle key has no code at the block
  for:
  - notes
- id: oracle-3
  call: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  fn: isOracle(address)(bool)
  args:
  - '0xf8961e6fc51e5980234df2ea96d6917f8089ddc5'
  is: true
  says: an oracle key from the constructor arguments
  for:
  - notes
- id: oracle-3-code
  code: '0xf8961e6fc51e5980234df2ea96d6917f8089ddc5'
  is: empty
  says: that oracle key has no code at the block
  for:
  - notes
- id: paused
  call: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  fn: paused()(bool)
  is: false
  says: the escrow is not paused
  for:
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  is: 0
  says: the escrow holds no USDC at the block
  for:
  - evidence-2
  - notes
- id: no-proxy
  storage: '0xffbce895b401163e5937fb0fdb78082869f3c4c7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - justification
- id: creation
  tx: '0xa64210d3c47c1c620049b802947d49f422b105d68dcb42cfd401198c4849e1d6'
  ok: true
  says: the creation transaction, whose constructor arguments name the funding authorizer and the three oracles
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for real code; only that account's own code can vouch
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a29cb2-094a-7603-9266-753365b6586c, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Funding authorizer and oracles are set only in the constructor; users' deposits and payouts need their signatures, which users cannot make vouch; third-party."
  claims: "912b73b2323a15ee3308bf535b031fee9b471bb6f213f4cbd0f6e8102320a683"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "dd75494aefa8324bd2b1b55b25b63422c58b536b46c1953cb328ad49188a3d44"
related:
- btxescrow-cef18daf-fixed-signer
- btxescrow-516198f6-fixed-signer
---

## What happens

A buyer's USDC sent to a deposit address reaches this escrow only with the signature of a funding key fixed at deployment; sellers are paid when two of three fixed oracle keys sign. A key whose account takes real code stops counting and cannot be replaced; buyers and sellers cannot make it vouch.

## Evidence

- [finalizeManualFunding](https://etherscan.io/address/0xffbce895b401163e5937fb0fdb78082869f3c4c7#code) needs the immutable funding authorizer's signature, and the deposit address sends its USDC only to the escrow.
- [release](https://etherscan.io/address/0xffbce895b401163e5937fb0fdb78082869f3c4c7#code) pays the seller after two signatures recover to oracle keys set in the constructor; it holds 0 USDC at the block.
- The [escrow](https://etherscan.io/address/0xffbce895b401163e5937fb0fdb78082869f3c4c7#code) is not upgradeable, and its admin can only pause.

## Reviewer notes

### Mechanism

_recoverUnprefixed (710-724) calls ecrecover. fundingAuthorizer is immutable (103) and checked in fund, fundWithAuthorization, finalizeManualFunding, the three buy-order funding functions and claimBuyOrderFor (200, 230, 264, 295, 325, 359, 392). A manual deposit goes to a CREATE2 ManualDepositReceiver address whose code sends USDC only to the escrow (25-44); the escrow deploys or sweeps it only in finalizeManualFunding and finalizeManualBuyOrderFunding, after the authorizer's signature (264, 359); sweepManualDepositSurplus needs a receiver that finalization recorded. This version has no manual-deposit refund, so USDC at an unfinalized deposit address is locked if the authorizer's account takes real code. Oracles: isOracle is written only in the constructor (153-156), threshold 2 (152); release, releaseBuyOrder, registerPending and the conflicted refunds need the quorum (420, 439, 470, 506, 525, 558, 698). With fewer than two oracle keys left, sellers are not paid, and a pending deal leaves only by cooperativeRefund with the seller's signature (478), since selfRefund needs status Funded (452). Admin can only pause (159-163).

### Checks

- Header facts from the scaffold at block 26,684,592: verified BtxEscrow (Etherscan, imported into Sourcify on 2026-12-22); 20,645 bytes; proxy slots empty; admin 0xcba65fa9; 0 USDC and 0 ETH.
- Keys from the creation transaction's constructor arguments: funding authorizer 0x0ef8e3bc, oracles 0x9777beee, 0x75ee63aa and 0xf8961e6f, the same keys as btxescrow-516198f6; none has code at the block.
- Ruled out: PQ-15. Finalizing refuses an offer or reservation already used (261-263), and only the authorizer's own signatures decide what uses them, so the authorizer can already make a signed deposit fail without migrating.
- Ruled out: ERC-1271, a fixed gas amount (ecrecover forwards all gas), a setter for the keys, a proxy or upgrade.
- Use: Xatu shows four transactions to it, the last at block 25,495,751, and none in the 90 days to the block. Its one deposit receiver 0xc88fb6bf holds no USDC.
- Same deployer 0x5efce7e4: btxescrow-cef18daf and -516198f6 are filed; 0xe03a3f7c and 0xd834abb1 are rows of the queue. Its other BtxEscrow versions and escrows (0x94e48c07, 0x5155a8ef, 0xae44d5c7, 0x6e251ac0, 0xdc12528a, 0xe30c95b0, 0x236e239a) have no verified source and hold nothing: not filed.

### History

- 2026-12-22: found for #4480 among the deployments of the account that deployed btxescrow-cef18daf; scaffolded by tools/new_finding.py at block 26684592.
- 2026-12-22: #4511: confirmed by a session other than its finder, on the lead's ruling that an INFORMATIONAL entry needs no other model family. Buyers and sellers lose when a fixed key cannot vouch, not the key's holder: third-party.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
