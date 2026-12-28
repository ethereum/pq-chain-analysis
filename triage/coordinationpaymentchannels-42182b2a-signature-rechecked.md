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
  whose: users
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
  - whose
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

### History

- 2026-12-19: Written by script from the reviewed card of the same code (coordinationpaymentchannels-2f06f0df-signature-rechecked), by tools/copies.py; no reader has read this address.
