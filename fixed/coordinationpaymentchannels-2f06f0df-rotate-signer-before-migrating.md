---
id: coordinationpaymentchannels-2f06f0df-rotate-signer-before-migrating
format: 2
title: Coordinator key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The operator, the same account, can replace both keys; it only breaks if that account moves unprepared.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  name: CoordinationPaymentChannels
  code: verified
  code_url: https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code
  copies: 2
  family: 0d0deff0f3a759cfc98bad3d4001f3df
  upgradeable: 'no'
value:
  usd: 15511
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving that account to real code, set new keys with updateCoordinatorAddress and updateClaimGeneratorAddress.
evidence_level: source
checks:
- id: rec-settle
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 279
  has: require(recoveredCoordinatorAddress == coordinator,
  says: settleSpentStake compares the recovered signer with the stored coordinator
  for:
  - evidence-1
  - what
- id: rec-init
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 328
  has: require(recoveredCoordinatorAddress == coordinator,
  says: initiateTimelockedWithdrawal compares the recovered signer with the stored coordinator
  for:
  - evidence-1
  - what
- id: rec-instant
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 402
  has: require(recoveredCoordinatorAddress == coordinator,
  says: executeInstantWithdrawal compares the recovered signer with the stored coordinator
  for:
  - evidence-1
  - what
- id: rec-claim
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 488
  has: require(recoveredClaimGeneratorAddress == claimGenerator,
  says: processClaim compares the recovered signer with the stored claim generator
  for:
  - evidence-2
  - what
- id: rot-coord
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 183
  - 188
  has: function updateCoordinatorAddress(
  says: an operator replaces the coordinator
  for:
  - action
  - justification
  - what
- id: rot-claim
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 194
  - 199
  has: function updateClaimGeneratorAddress(
  says: an operator replaces the claim generator
  for:
  - action
  - justification
  - what
- id: stake
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 208
  has: WETH.safeTransferFrom(msg.sender, address(this), _amount);
  says: stakers deposit their own WETH
  for:
  - whose
- id: coordinator
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: coordinator()(address)
  is: '0x3a8f4dFF08c45814d730b5f6B268aD8378BebB36'
  says: the stored coordinator
  for:
  - justification
  - what
- id: claimgen
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: claimGenerator()(address)
  is: '0x3a8f4dFF08c45814d730b5f6B268aD8378BebB36'
  says: the stored claim generator is the same account
  for:
  - justification
  - what
- id: operator
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: isOperator(address)(bool)
  args:
  - '0x3a8f4dFF08c45814d730b5f6B268aD8378BebB36'
  is: 'true'
  says: that account is an operator
  for:
  - action
  - justification
  - what
- id: eoa
  code: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: empty
  says: the account has no code at the block
  for:
  - what
- id: no1271
  selector: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 selector, so no signer is asked
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  is: '8595354470388056094'
  says: the contract holds 8.6 WETH
  for:
  - whose
- id: nonce-then
  nonce: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  at: 19246815
  is: 312
  says: the account's transaction count at block 19,246,815
  for:
  - what
- id: nonce-now
  nonce: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: 312
  says: 'the same count at the pinned block: nothing sent since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f06f0df, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CoordinationPaymentChannels (verified): withdrawals of staked WETH need the coordinator''s ECDSA
    signature and claims the claim generator''s; one plain account is both keys and an operator (no transaction
    since block 19,246,815); updateCoordinatorAddress / updateClaimGeneratorAddress replace them; no ERC-1271 selector;
    the coordinator can already void commitments, so not PQ-15. The staker''s own signature (PQ-16) is the author''s
    second issue and already has its own row. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover-and-compare lines 279/328/402/488 and onlyOperator rotation functions verified; coordinator is a codeless account and no 1271 selector; other cards cover different issues"
  claims: "7e50657be4a1ec52c7e221e90bb88275bf86072b02bb49ed6a0d5e13d70d1e1d"
related: []
---

## What happens

Withdrawals of staked WETH need the coordinator's ECDSA signature, and claims the claim generator's. One account is both keys and an operator. If it takes real code, both signatures stop counting; an EIP-7702 delegation keeps working. That account has sent nothing since block 19,246,815.

## Evidence

- [Withdrawals and settlement](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) recover the coordinator's signature and compare it with the stored coordinator.
- [Claims](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) recover the claim generator's signature and compare it with the stored claim generator.

## Reviewer notes

### Mechanism

settleSpentStake, initiateTimelockedWithdrawal and executeInstantWithdrawal recover the coordinator's signature on a stake commitment with ECDSA.recover and require it to equal the stored coordinator (CoordinationPaymentChannels.sol 276-279, 325-328, 399-402); processClaim does the same with claimGenerator (485-488). No ERC-1271 call: the selector 0x1626ba7e is not in the runtime code. coordinator and claimGenerator are one plain account (no code, nonce 312) that is also operator and default admin. updateCoordinatorAddress and updateClaimGeneratorAddress (onlyOperator, checked on msg.sender, so a direct call from that account) install new keys. If the account takes real code first, every withdrawal, settlement and claim reverts until it sets new keys by a call from its new code. A stake address's own signature is also checked in the same functions; that is a separate notice (own-signature-only-exit).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the three recoveries and processClaim use ECDSA.recover only, and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a rated PQ-15 finding: keepers hold coordinator-signed commitments off chain, but the coordinator (also operator) can already void them by calling updateCoordinatorAddress, whose own comment says commitments of the old coordinator must be re-signed; migrating adds nothing.
- Ruled out: a direct-call path: the coordinator has no function that does the same act without a signature; withdrawing staked WETH needs the coordinator's signature, and recoverTokens excludes WETH.
- Ruled out: this notice leaves out the stake address's own ECDSA signature, required in settleSpentStake, initiateTimelockedWithdrawal and executeInstantWithdrawal: a staker whose account takes real code cannot withdraw. That is a separate migration notice on this contract (own-signature-only-exit) for the reader to add.
- Ruled out: dormancy: the account's nonce is 312 at block 19,246,815 and at the pinned block; the operator role is live, so nothing is closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
