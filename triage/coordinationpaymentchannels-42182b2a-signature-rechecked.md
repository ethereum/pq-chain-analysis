---
id: coordinationpaymentchannels-42182b2a-signature-rechecked
format: 2
title: Keeper channel states stop counting once the keeper's account takes real code
status: candidate
severity: CRITICAL
justification: Only the keeper's own code could vouch for its signed states, which the coordinator cannot make it
  do.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  name: CoordinationPaymentChannels
  code: verified
  code_url: https://etherscan.io/address/0x42182b2a508e08fa23154a26ae63e77f9a583720#code
  copies: 2
  family: 0d0deff0f3a759cfc98bad3d4001f3df
  upgradeable: 'no'
value:
  usd: 268
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Settle each keeper's latest signed commitment with settleSpentStake before any keeper's account can take
  real code.
evidence_level: source
checks:
- id: stake
  source: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 204
  - 211
  has: stakedAmount[msg.sender] += _amount;
  says: stake credits WETH to the caller's channel
  for:
  - what
- id: start
  source: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 309
  - 311
  has: only stakeAddress can start the withdrawal process
  says: only the keeper starts a withdrawal; afterwards the call is open
  for:
  - justification
  - what
- id: challenge
  source: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 316
  - 319
  has: msg.sender == _commitment.stakeAddress || msg.sender == coordinator
  says: the coordinator may resubmit a newer commitment during the timelock
  for:
  - evidence-1
  - justification
  - what
- id: keeper-sig
  source: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 321
  - 324
  has: require(recoveredStakeAddress == _commitment.stakeAddress, "recovered address is not the stake address");
  says: the keeper's signature is recovered with ECDSA on every submission, including the coordinator's
  for:
  - evidence-1
  - justification
  - what
- id: coord-sig
  source: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 325
  - 328
  has: require(recoveredCoordinatorAddress == coordinator, "recovered address is not the coordinator");
  says: the coordinator's signature on the same commitment is also required
  for:
  - what
- id: execute
  source: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 356
  - 369
  has: WETH.safeTransfer(_stakeAddress, withdrawalAmount);
  says: after the timelock, stake minus recorded spend is paid with no signature
  for:
  - evidence-2
  - what
- id: settle
  source: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 257
  - 279
  has: function settleSpentStake(
  says: settleSpentStake records a commitment's spend when the keeper's and coordinator's signatures recover
  for:
  - action
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - justification
- id: keeper1-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakedAmount(address)(uint256)
  args: ['0x5b07d1237db6c361c93fbcb217121cfc11d514de']
  is: '200300000000000000'
  at: 26714000
  says: keeper 1 has 0.2003 WETH staked
  for:
  - notes
- id: keeper1-code-now
  code: '0x5b07d1237db6c361c93fbcb217121cfc11d514de'
  is: empty
  at: 26714000
  says: keeper 1 has no code
  for:
  - notes
- id: keeper2-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakedAmount(address)(uint256)
  args: ['0x333d1ecc55e5e27c29ad39ba4e435bb78f6a7141']
  is: '300000000000000'
  at: 26714000
  says: keeper 2 has 0.0003 WETH staked
  for:
  - notes
- id: keeper2-code-now
  code: '0x333d1ecc55e5e27c29ad39ba4e435bb78f6a7141'
  is: empty
  at: 26714000
  says: keeper 2 has no code
  for:
  - notes
- id: keeper3-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakedAmount(address)(uint256)
  args: ['0x55c09403fa691c92f9c286fa55ed922493d62c7a']
  is: '300000000000000'
  at: 26714000
  says: keeper 3 has 0.0003 WETH staked
  for:
  - notes
- id: keeper3-code-now
  code: '0x55c09403fa691c92f9c286fa55ed922493d62c7a'
  is: empty
  at: 26714000
  says: keeper 3 has no code
  for:
  - notes
- id: keeper4-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakedAmount(address)(uint256)
  args: ['0x407ea0314f43e4cbbab28bfd47f391e8968c9643']
  is: '300000000000000'
  at: 26714000
  says: keeper 4 has 0.0003 WETH staked
  for:
  - notes
- id: keeper4-code-now
  code: '0x407ea0314f43e4cbbab28bfd47f391e8968c9643'
  is: empty
  at: 26714000
  says: keeper 4 has no code
  for:
  - notes
- id: keeper5-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakedAmount(address)(uint256)
  args: ['0xe91f7bb6c34315d50a739bb94bbdeac916e17233']
  is: '300000000000000'
  at: 26714000
  says: keeper 5 has 0.0003 WETH staked
  for:
  - notes
- id: keeper5-code-now
  code: '0xe91f7bb6c34315d50a739bb94bbdeac916e17233'
  is: empty
  at: 26714000
  says: keeper 5 has no code
  for:
  - notes
- id: keeper6-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakedAmount(address)(uint256)
  args: ['0x89479b89ce1d2f7c3b43cd12a7ed003ffee15ae7']
  is: '400000000000000'
  at: 26714000
  says: keeper 6 has 0.0004 WETH staked
  for:
  - notes
- id: keeper6-code-now
  code: '0x89479b89ce1d2f7c3b43cd12a7ed003ffee15ae7'
  is: empty
  at: 26714000
  says: keeper 6 has no code
  for:
  - notes
- id: keeper7-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakedAmount(address)(uint256)
  args: ['0xfddf76b638bb018cd853a95afb60bb360f3029ad']
  is: '400000000000000'
  at: 26714000
  says: keeper 7 has 0.0004 WETH staked
  for:
  - notes
- id: keeper7-code-now
  code: '0xfddf76b638bb018cd853a95afb60bb360f3029ad'
  is: empty
  at: 26714000
  says: keeper 7 has no code
  for:
  - notes
- id: keeper8-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakedAmount(address)(uint256)
  args: ['0xff4b01275a04fcfe615012d6386734e75c47ce8b']
  is: '400000000000000'
  at: 26714000
  says: keeper 8 has 0.0004 WETH staked
  for:
  - notes
- id: keeper8-code-now
  code: '0xff4b01275a04fcfe615012d6386734e75c47ce8b'
  is: empty
  at: 26714000
  says: keeper 8 has no code
  for:
  - notes
- id: keeper1-spent-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: stakeSpent(address)(uint256)
  args: ['0x5b07d1237db6c361c93fbcb217121cfc11d514de']
  is: '136760565358309189'
  at: 26714000
  says: keeper 1 has 0.1368 WETH recorded as spent
  for:
  - notes
- id: claimable-now
  call: '0x42182b2a508e08fa23154a26ae63e77f9a583720'
  fn: totalClaimableAmount()(uint256)
  is: '82298779986030786'
  at: 26714000
  says: 0.0823 WETH waits to be claimed as earnings
  for:
  - notes
- id: weth-now
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args: ['0x42182b2a508e08fa23154a26ae63e77f9a583720']
  is: '148238214627721597'
  at: 26714000
  says: the contract holds 0.1482 WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related:
- coordinationpaymentchannels-2f06f0df-signature-rechecked
---

## What happens

Keepers stake WETH and pay the coordinator off chain with channel states both sign. If a keeper withdraws with an old state, the coordinator answers with a newer one the keeper signed. Once the keeper's account has real code, that signature stops counting and the keeper leaves with WETH it spent.

## Evidence

- [initiateTimelockedWithdrawal](https://etherscan.io/address/0x42182b2a508e08fa23154a26ae63e77f9a583720#code) requires the keeper's ECDSA signature, also on the coordinator's challenge.
- [executeTimelockedWithdrawal](https://etherscan.io/address/0x42182b2a508e08fa23154a26ae63e77f9a583720#code) pays out after seven days with no signature.

## Reviewer notes

### Mechanism

The same code family as 0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6 (the same code), whose reviewed card (coordinationpaymentchannels-2f06f0df-signature-rechecked) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check staked and what rests on it (evidence-3, whose), because it gives FAIL: 0.
- Left out here: check spent and what rests on it (evidence-3, whose), because it gives FAIL: 0.
- Left out here: check claimable and what rests on it (whose), because it gives FAIL: 82298779986030786.
- Left out with those parts: check keeper-eoa.
- Stake (block 26,714,000): eight keepers have an open channel and none has code. 0x5b07…14de can still take 0.0635 of its 0.2003 WETH; the other seven staked 0.0003 or 0.0004 WETH each. The remaining 0.0823 WETH is earnings to claim. Together that is the whole balance, 0.1482 WETH.

### History

- 2026-12-19: Written by script from the reviewed card of the same code (coordinationpaymentchannels-2f06f0df-signature-rechecked), by tools/copies.py; no reader has read this address.
- 2026-12-26: #5638: added who has something at stake: eight keepers, none refused today.
