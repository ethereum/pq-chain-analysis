---
id: paymentchannels-affa8300-own-signature-only-exit
format: 2
title: PaymentChannels stakers must unstake before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a staker moves its own account to real code; both ways out start with that staker's own
  ECDSA signature.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  name: PaymentChannels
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
impact: funds-locked
action: Tell stakers to unstake their WETH before moving their accounts to real code.
evidence_level: source
checks:
- id: staked
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 540
  has: stakedAmount[msg.sender] += _amount;
  says: WETH sent in is credited to the staker
  for:
  - what
  - whose
- id: unstake-caller
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 804
  has: 'require(msg.sender == _commitment.stakerAddress, "Invalid caller: only stakerAddress can call unstake.");'
  says: only the staker can call unstake
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unstake-sig
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 811
  - 815
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: unstake requires the staker's recovered ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: timelock-caller
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 696
  has: only stakerAddress can call startTimelockedUnstake for the first time
  says: only the staker can start the timelocked exit
  for:
  - evidence-1
  - justification
  - what
- id: timelock-sig
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 704
  - 708
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: the timelocked exit requires the staker's recovered ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: weth-unrecoverable
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 452
  has: setTokenUnrecoverable(address(WETH));
  says: the operator's token rescue excludes WETH
  for:
  - what
- id: no-1271
  bytecode: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  is: '55671928962132100985'
  says: the contract holds 55.67 WETH
  for:
  - what
- id: claimable
  call: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  fn: totalClaimableAmount()(uint256)
  args: []
  is: '28386251687655107379'
  says: 28.39 WETH is owed to claimers; the rest is stake
  for:
  - what
  - whose
- id: timer-first
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 757
  has: 'must call startTimelockedUnstake first.'
  says: executeTimelockedUnstake pays only once startTimelockedUnstake has set a timer; it checks no signature
  for:
  - notes
  - justification
- id: notary-setter
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  lines:
  - 488
  - 492
  has: onlyOperator
  says: an operator replaces the stake notary by a direct call that recovers no signature
  for:
  - notes
- id: operator-gate
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/OperatorRole.sol
  line: 56
  has: 'require(isOperator(_msgSender()), "OperatorRole: caller does not have the Operator role.");'
  says: the operator gate is a role lookup on the caller, which still passes for an account with code
  for:
  - notes
- id: operator
  call: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - 0
  is: '0x320150a40212de9c7810c030949d9ef1e8d12660'
  says: an operator holds the role and can name a new notary
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-affa8300, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SMG PaymentChannels (WETH): a staker gets its stake out only by calling itself and signing, so
    a staker whose account takes real code locks its own stake. Re-rated HIGH to INFORMATIONAL, PQ-16: the holder''s
    own migration. The PQ-15 settlement card and the notary notice of this address are filed separately. Refuter
    agreed with no objection.'
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unstake and startTimelockedUnstake both recover the staker's signature (timelock-sig, unstake-sig); executeTimelockedUnstake pays only after a started timer (timer-first)"
  claims: "53f8240355628704f19ea98648a935761d4b613c1bef9e33e9b3705ad59f969a"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: only the staker may send unstake or startTimelockedUnstake (PaymentChannels.sol:804, :696), so its own wallet vouches for its signature; the stake notary co-signs as today, and if the notary''s key takes code an operator names a new one with setStakeNotaryAddress, a caller-checked setter, and its own migration is the rotate card''s.'
related: []
---

## What happens

It holds 55.67 WETH of stakers and claimers. A staker gets its stake back only through an exit that it starts itself with its own ECDSA signature on a commitment. A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.

## Evidence

- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) require the staker as caller and its recovered ECDSA signature.

## Reviewer notes

### Mechanism

stake (line 534) credits WETH to stakedAmount[msg.sender] (line 540). unstake (lines 798-849) requires msg.sender to be the staker (line 804) and the staker's signature recovered with OpenZeppelin ECDSA to equal the staker (line 815), plus the stake notary's. The fallback startTimelockedUnstake (lines 689-737) also requires the staker as first caller (line 696) and its recovered signature (line 708); executeTimelockedUnstake pays only after it. Under EIP-8151 a staker account with real code recovers to nothing, so it can start neither exit; only a timer it started before migrating still pays out, through executeTimelockedUnstake (lines 748-775), which checks no signature. WETH is excluded from the operator's token rescue (line 452). The contract is not upgradeable. Of the 55.67 WETH held, 28.39 is owed to claimers (totalClaimableAmount); the rest is stake.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Same act by direct call: the staker must send the call and still sign; no exit takes the call alone.
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: The rated settlement issue (staker signature rechecked in settleStakeCommitments, line 634): filed separately as paymentchannels-affa8300-signature-rechecked.
- Ruled out: The notary keys: the operator can replace them; filed separately as paymentchannels-affa8300-rotate-signer-before-migrating.
- Ruled out: The copy 0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83 runs the same code and has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: read again (issue #246): holds; the timed exit's payout needs no signature once started, which the notes now say.
