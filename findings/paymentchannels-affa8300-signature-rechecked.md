---
id: paymentchannels-affa8300-signature-rechecked
format: 2
title: Payment channel spends stop settling once a staker's account takes real code
status: confirmed
severity: CRITICAL
justification: A staker who moves to real code voids its signed spends; nothing can change the contract.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  name: PaymentChannels
  project: special-mechanisms-group
  code: verified
  code_url: https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code
  copies: 2
  family: f37d66ccf0e1a2b64767777737114dec
  upgradeable: 'no'
value:
  usd: 100463
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-loss
action: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through
  ERC-1271.
evidence_level: source
checks:
- id: project
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 27
  has: Copyright (c) 2023 Special Mechanisms Group
  says: the contract's own header names Special Mechanisms Group as its copyright holder
  for: [notes]
- id: settle-staker
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 634
  has: require(recoveredStakerAddress == commitment.stakerAddress
  says: settling a commitment requires the recovered staker signature to match the staker
  for:
  - evidence-1
  - justification
  - what
- id: settle-anyone
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 592
  has: Any address may call this function
  says: anyone holding co-signed commitments can settle them
  for:
  - action
- id: unstake-staker
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 804
  - 815
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: instant unstake requires the staker's own signature
  for:
  - evidence-2
  - what
- id: timelock-staker
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 701
  - 708
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: the timelocked unstake and the notary's challenge require the staker's signature
  for:
  - evidence-2
  - what
- id: execute-timelock
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 748
  - 775
  has: WETH.safeTransfer(_stakerAddress, unstakeAmount);
  says: after an already-started timelock expires, anyone pays the recorded unspent stake without another signature
  for:
  - what
  - evidence-2
  - notes
- id: timelock-duration
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 728
  has: block.timestamp + 7 days;
  says: starting or challenging an exit sets a seven-day timer
  for:
  - what
  - notes
- id: weth-unrecoverable
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 452
  has: setTokenUnrecoverable(address(WETH));
  says: the operator's token rescue excludes WETH from deployment
  for:
  - evidence-2
  - justification
  - what
- id: staked
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 540
  - 541
  has: stakedAmount[msg.sender] += _amount;
  says: WETH sent in is credited to the staker
  for:
  - what
  - whose
- id: claim-pay
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 941
  has: WETH.safeTransfer(_claimerAddress, claimAmount);
  says: claimable WETH is paid to claimers
  for:
  - whose
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  is: '55671928962132100985'
  says: the contract holds about 55.67 WETH
  for:
  - what
- id: no-1271
  bytecode: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: team-line
  source: "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"
  file: contracts/PaymentChannels.sol
  line: 27
  has: "* @notice Copyright (c) 2023 Special Mechanisms Group"
  says: the verified source carries Special Mechanisms Group's copyright
  for: [project]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-affa8300, the row's refuter
  date: 2026-11-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-27
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: SMG PaymentChannels (WETH): stakers'' spends, co-signed off chain by the staker and the stake notary,
    are settled later by recovering the staker''s ECDSA signature (settleStakeCommitments) and paid to claimers
    from totalClaimableAmount on the claim notary''s signature. A staker that moves to real code voids spends already
    served, and its own stake stays locked because every exit needs its signature. PQ-15, CRITICAL: not upgradeable,
    WETH excluded from the operator''s rescue, and others lose. Fix: settle held commitments promptly and deploy
    a version with ERC-1271. Refuter agreed. The author''s open question (are the claimers the operator''s own addresses,
    which would make it MEDIUM) answered by the reader from the Claimed logs: 804 claims, the three largest claimers
    are Safes with overlapping owners and none holds the operator role; no check ties them to the operator, so CRITICAL
    stands. Checks claims and claimer-1..3-not-operator added; card text unchanged. The notary keys'' own rotate-before-migrating
    notice is a separate issue not filed here.'
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PaymentChannels.sol:689-737 rechecks challenges; 748-775 pays after an existing seven-day timer without recovery; the correction distinguishes migration before and after starting it."
  claims: "124c7b3863c458c2aef5e5e132bba1d0771f0eaaae9dfd6876ea5c7ceb4bc0f8"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contracts/PaymentChannels.sol:27 names Special Mechanisms Group as copyright holder, author SMG on the next lines; every other check re-runs ok, claims as #258 confirmed them"
  claims: "2d81bd538088b2879df409ccfc7894c1f0bf04e65acb71f0d0a297f9872f83e7"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle and unstake check the notary's ECDSA signature over the commitment; the verified source carries Special Mechanisms Group's copyright, backing the project"
  claims: "caa3730a480c430faac8399adb0f3518167253038d50ab92ce1e2e0eba7f2d7f"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle-staker (634) and timelock-staker (708) recheck the staker's ECDSA; execute-timelock pays without one; eip-amended: only the staker's code vouches, the notary cannot; all-gas ECDSA.recover"
  claims: "de19aa5737501214f3b448d52aa8179b36dc5eae5c36580074a5c3e4b743011b"
related: []
---

## What happens

It holds stakers' WETH; they co-sign spends with a notary. If a staker starts a timed exit and then takes real code, the notary cannot prove a newer spend; after seven days the staker withdraws the stored unspent balance. Only the staker's own code could vouch, which the notary cannot make it do.

## Evidence

- [settleStakeCommitments](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) recovers the staker's signature and requires it to match the staker.
- [startTimelockedUnstake and executeTimelockedUnstake](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) recheck signatures on challenges, but not on the final payout.

## Reviewer notes

### Mechanism

A staker stakes WETH (stake, 534). Off chain the staker and stake notary co-sign StakeCommitments recording cumulative spend; service is delivered against them. settleStakeCommitments (602-660), callable by anyone, requires the staker's ECDSA recovery (634) before crediting totalClaimableAmount, from which claimers are paid (908-946). startTimelockedUnstake (689-737) rechecks that signature (708), including on the notary's newer challenge. Under EIP-8151 real code at the staker voids both held commitments and challenges. A staker can start a timer on an older commitment before migrating, then executeTimelockedUnstake (748-775) pays the stored unspent WETH after seven days without another signature. If migration precedes any timer, neither startTimelockedUnstake nor instant unstake (815) passes. EIP-7702 delegation still recovers. recoverToken excludes WETH from deployment (452; OperatorRecoverable 48-49, 82-85). No proxy or upgrade path.

### Checks

- Team attribution: PaymentChannels.sol:27 reads Copyright (c) 2023 Special Mechanisms Group, and the next lines credit author SMG.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: taken back without migrating: a staker can start a timelocked unstake with an older commitment, but the notary can challenge it with a newer one for 7 days (lines 672-676, 701), so the staker cannot take back spends alone.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-27: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: OpenAI second reading corrects the exit claim: an already-started timelock pays without another signature.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
