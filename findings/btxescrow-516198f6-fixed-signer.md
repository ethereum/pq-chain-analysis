---
id: btxescrow-516198f6-fixed-signer
format: 2
title: BTX escrow stops paying sellers if its fixed oracle keys take real code
status: confirmed
severity: CRITICAL
justification: Nothing breaks until an oracle or funding key takes real code; no function can replace those keys.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  name: BtxEscrow
  code: verified
  code_url: https://etherscan.io/address/0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcba65fa9a74488c057dac33e9bbbc1cbbe33f0e5'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the oracle and funding keys as plain accounts, or deploy a new escrow with new keys and settle open
  deals before they move to code.
evidence_level: source
checks:
- id: recover
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  line: 578
  has: signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - action
  - what
- id: quorum
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  lines:
  - 551
  - 557
  has: if (!isOracle[signer] || signer <= previous) revert InvalidAttestation();
  says: every recovered signer must be an oracle, and at least the threshold must sign
  for:
  - action
  - evidence-1
  - what
- id: threshold
  call: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  fn: oracleThreshold()(uint8)
  is: '2'
  says: two oracle signatures are needed
  for:
  - what
- id: oracles-set
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  lines:
  - 109
  - 129
  has: isOracle[oracles_[i]] = true;
  says: the constructor sets three oracle keys; nothing else writes isOracle
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fa-imm
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  line: 80
  has: address public immutable fundingAuthorizer;
  says: the funding key is immutable
  for:
  - action
  - justification
  - what
- id: fa-call
  call: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  fn: fundingAuthorizer()(address)
  is: '0x0ef8e3bcbaccee8b8b8ef898e9c51543c1eca1ab'
  says: the funding key at the block
  for:
  - notes
- id: fa-code
  code: '0x0ef8e3bcbaccee8b8b8ef898e9c51543c1eca1ab'
  is: empty
  says: the funding key's account has no code at the block
  for:
  - justification
- id: fa-nonce
  nonce: '0x0ef8e3bcbaccee8b8b8ef898e9c51543c1eca1ab'
  is: 0
  says: the funding key has never sent a transaction
  for:
  - notes
- id: fund-check
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  line: 165
  has: '!= fundingAuthorizer) revert Unauthorized();'
  says: a deposit needs the funding key's signature
  for:
  - what
- id: buyer-funds
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  lines:
  - 162
  - 175
  has: if (!usdc.transferFrom(msg.sender, address(this), terms.deposit)) revert TransferFailed();
  says: the buyer, as caller, deposits its own USDC
  for:
  - what
  - whose
- id: release-pay
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  lines:
  - 341
  - 347
  has: if (!usdc.transfer(deal.seller, sellerAmount)) revert TransferFailed();
  says: release pays the seller after the oracle quorum check
  for:
  - evidence-1
  - what
- id: release-open
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  lines:
  - 329
  - 342
  has: _requireOracleQuorum(digest, validUntil, signatures);
  says: release checks the deal state and the oracle signatures, not who sends it
  for:
  - what
- id: selfrefund
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  line: 355
  has: if (deal.status != Status.Funded || block.timestamp < deal.refundAvailableAt) revert TooEarly();
  says: selfRefund works only for a deal still in Funded state, after its refund time
  for:
  - evidence-2
- id: coop
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  line: 375
  has: if (_recover(digest, sellerAuthorization) != deal.seller) revert Unauthorized();
  says: cooperativeRefund needs the seller's signature
  for:
  - evidence-2
- id: conflicted
  source: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  file: contracts/BtxEscrow.sol
  lines:
  - 364
  - 367
  has: _requireOracleQuorum(digest, validUntil, signatures);
  says: refundConflicted also needs the oracle quorum
  for:
  - evidence-2
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  is: '0'
  says: the escrow holds no USDC at the block
  for:
  - evidence-1
- id: oracle1
  call: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  fn: isOracle(address)(bool)
  args:
  - '0x9777beeeab6260a28c990c8e721772c19f785b68'
  is: true
  says: 0x9777beeeab6260a28c990c8e721772c19f785b68 is one of the three oracle keys (from the constructor arguments)
  for:
  - notes
- id: oracle1-code
  code: '0x9777beeeab6260a28c990c8e721772c19f785b68'
  is: empty
  says: that oracle key has no code at the block
  for:
  - notes
- id: oracle2
  call: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  fn: isOracle(address)(bool)
  args:
  - '0x75ee63aada999d1b2263b6edb414537ed63c067a'
  is: true
  says: 0x75ee63aada999d1b2263b6edb414537ed63c067a is one of the three oracle keys (from the constructor arguments)
  for:
  - notes
- id: oracle2-code
  code: '0x75ee63aada999d1b2263b6edb414537ed63c067a'
  is: empty
  says: that oracle key has no code at the block
  for:
  - notes
- id: oracle3
  call: '0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5'
  fn: isOracle(address)(bool)
  args:
  - '0xf8961e6fc51e5980234df2ea96d6917f8089ddc5'
  is: true
  says: 0xf8961e6fc51e5980234df2ea96d6917f8089ddc5 is one of the three oracle keys (from the constructor arguments)
  for:
  - notes
- id: oracle3-code
  code: '0xf8961e6fc51e5980234df2ea96d6917f8089ddc5'
  is: empty
  says: that oracle key has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-516198f6, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a migration notice must say what to do first; it should say e.g. ''Keep the
    oracle and funding keys as plain accounts, or deploy a new escrow with new keys and settle open deals before
    moving them to code.'' (the card was edited after this answer)'
- who: reader-193, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BtxEscrow: release needs two of three oracle signatures and each deposit a funding key''s signature,
    none replaceable; buyers and sellers submit them; funds-locked for a pending deal (only cooperativeRefund with
    the seller''s signature). PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19.
    Corrections by the reader: the author''s open question (which oracles, any with code) is answered from the creation
    transaction''s constructor arguments in XATU, re-checked on the node: 0x9777beee, 0x75ee63aa and 0xf8961e6f
    are the oracles (isOracle true) and none has code, added as checks and a note; on the refuter''s objection the
    action is written (keep the keys plain, or redeploy with new keys and settle open deals first), so the card
    is confirmed.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. BtxEscrow: release needs two of three oracle signatures and each deposit a funding key's signature, none replaceable; buyers and sellers submit them; funds-locked for a pending deal (only cooperativeRefund with the seller's signature). PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Corrections by the reader: the author's open question (which oracles, any with code) is answered from the creation transaction's constructor arguments in XATU, re-checked on the node: 0x9777beee, 0x75ee63aa and 0xf8961e6f are the oracles (isOracle true) and none has code, added as checks and a note; on the refuter's objection the action is written (keep the keys plain, or redeploy with new keys and settle open deals first), so the card is confirmed."
  claims: "599df98e9f555d9d1d282cc64100c6c4223b565d071b2e2614f8cc824e35d703"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 22 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "afb864825f43d2f74068cc2343f5d3f4608171d20dfe5d5c443fcac8b75d6b58"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 22 checks and header facts re-ran ok, no other card covers this issue; the oracle and funding keys are fixed and the admin can only pause: CRITICAL by R3/R4."
  claims: "afb864825f43d2f74068cc2343f5d3f4608171d20dfe5d5c443fcac8b75d6b58"
related: []
---

## What happens

This escrow pays sellers from buyers' USDC when two of three oracle keys fixed at deployment sign; a fixed funding key signs each deposit. A key whose account takes real code stops counting and cannot be replaced. Buyers and sellers submit these signatures, so they cannot make that key vouch.

## Evidence

- [release](https://etherscan.io/address/0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5#code) pays the seller after two signatures recover to oracle keys set in the constructor; it holds 0 USDC at the block.
- [cooperativeRefund](https://etherscan.io/address/0x516198f6e6c839fe22a1d02ad1a0f7691b7139f5#code) refunds a pending deal with the seller's signature; selfRefund needs a deal not yet pending.

## Reviewer notes

### Mechanism

_recoverUnprefixed (lines 565-579) calls ecrecover. _requireOracleQuorum (547-558) recovers each signature over an EIP-191 digest and requires isOracle and strictly increasing signers, at least oracleThreshold (2, line 125). isOracle is written only in the constructor (126-129) from three addresses; no function writes it later. fundingAuthorizer is immutable (line 80) and checked in fund, fundWithAuthorization, fundBuyOrder, fundBuyOrderWithAuthorization (165, 195, 229, 259) and claimBuyOrderFor (295). release, releaseBuyOrder, registerPending and refundConflicted(BuyOrder) rely on the oracle quorum and have no caller gate on release (329-350). If an oracle key takes real code and fewer than two remain, sellers cannot be paid; a deal marked pending leaves escrow only through cooperativeRefund with the seller's signature (371-377), since selfRefund needs status Funded (355). If the funding key takes real code, no new deal can be funded; claimBuyOrder (283-289) still lets a registered seller claim directly. The contract is not upgradeable, and admin can only pause (132-136).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: _recoverUnprefixed only calls ecrecover (565-579).
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: a signature checked later after another party acted on it: each oracle attestation and funding authorization is checked in the call that uses it.
- Ruled out: a setter for the keys: the only writes of isOracle are in the constructor, and fundingAuthorizer is immutable; admin can only pause.
- Ruled out: the funding key already having code: it has no code and nonce 0 at the block.
- Ruled out: the seller's own cooperative-refund signature (lines 375, 457) is a separate key holder's notice, not this one.
- Ruled out: an oracle with real code today, which would break release with nobody migrating: the three oracle keys, read from the constructor arguments of the creation transaction, are 0x9777beee...5b68, 0x75ee63aa...067a and 0xf8961e6f...ddc5; isOracle returns true for each and none has code at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
