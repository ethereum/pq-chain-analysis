---
id: coordinationpaymentchannels-2f06f0df-own-signature-only-exit
format: 2
title: 'CoordinationPaymentChannels: withdraw before moving to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a keeper moves its own account to real code; the keeper can withdraw first.
category: migration-notice
pattern: PQ-16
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
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw each keeper's stake, or start its timelocked withdrawal, before that keeper's account takes real
  code.
evidence_level: source
checks:
- id: stake
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 204
  - 211
  has: stakedAmount[msg.sender] += _amount;
  says: stake credits WETH to the caller's channel
  for:
  - what
- id: start
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 309
  - 311
  has: only stakeAddress can start the withdrawal process
  says: only the keeper starts a timelocked withdrawal
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keeper-sig
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 321
  - 324
  has: require(recoveredStakeAddress == _commitment.stakeAddress, "recovered address is not the stake address");
  says: the timelocked withdrawal recovers the keeper's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: execute
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 356
  - 369
  has: WETH.safeTransfer(_stakeAddress, withdrawalAmount);
  says: after the timelock the stake is paid with no signature
  for:
  - action
- id: instant-caller
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 386
  has: require(msg.sender == _commitment.stakeAddress, "only stakeAddress can perform instant withdrawal");
  says: only the keeper calls the instant withdrawal
  for:
  - what
- id: instant-sig
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 395
  - 398
  has: require(recoveredStakeAddress == _commitment.stakeAddress, "recovered address is not the stake address");
  says: the instant withdrawal also recovers the keeper's ECDSA signature
  for:
  - justification
  - what
- id: blacklist
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 170
  has: blacklistRecoverableToken(address(WETH));
  says: the constructor makes WETH unrecoverable
  for:
  - evidence-2
  - what
- id: recover-tokens
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CanReclaimTokens.sol
  lines:
  - 18
  - 22
  has: 'CanReclaimTokens: token is not recoverable'
  says: recoverTokens refuses a blacklisted token
  for:
  - evidence-2
  - what
- id: staked
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: stakedAmount(address)(uint256)
  args:
  - '0x766648e039e663eea55463782a5f0543dce7fe17'
  is: '10700000000000000000'
  says: this keeper has 10.7 WETH staked
  for:
  - evidence-3
  - whose
- id: spent
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: stakeSpent(address)(uint256)
  args:
  - '0x766648e039e663eea55463782a5f0543dce7fe17'
  is: '5545387280275626479'
  says: 5.545 WETH of it is settled as spent, owed to the coordinator's side
  for:
  - evidence-3
  - whose
- id: no-timelock
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: getCurrentWithdrawalTimelock(address)(uint256)
  args:
  - '0x766648e039e663eea55463782a5f0543dce7fe17'
  is: '0'
  says: this keeper has started no withdrawal
  for:
  - evidence-3
- id: keeper-eoa
  code: '0x766648e039e663eea55463782a5f0543dce7fe17'
  is: empty
  says: the keeper's account has no code today
  for:
  - evidence-3
- id: coord-setter
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 183
  - 185
  has: ) external onlyOperator {
  says: an operator replaces the coordinator by a direct call that recovers no signature
  for:
  - notes
- id: operator-gate
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/KRoles.sol
  line: 23
  has: 'require(isOperator(_msgSender()), "OperatorRole: caller does not have the Operator role");'
  says: the operator gate is a role lookup on the caller, which still passes for an account with code
  for:
  - notes
- id: coordinator
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: coordinator()(address)
  is: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  says: the coordinator is 0x3a8f...bb36
  for:
  - notes
- id: coordinator-operates
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: isOperator(address)(bool)
  args:
  - '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: true
  says: the same account holds the operator role, so it can name a new coordinator itself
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
- who: r-2f06f0df, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoordinationPaymentChannels, the keeper''s own exit: a keeper leaves only by its own ECDSA signature
    (timelocked or instant withdrawal), no ERC-1271, WETH blacklisted from recoverTokens, so a keeper that moves
    to real code locks its own stake. Re-rated HIGH to INFORMATIONAL, PQ-16. The PQ-15 card of this address is filed
    separately. Refuter agreed with no objection.'
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: only the keeper may send executeInstantWithdrawal or initiateTimelockedWithdrawal (CoordinationPaymentChannels.sol:386, :310), so its own wallet vouches for its signature; the coordinator co-signs as today; if the coordinator''s key takes code, the operator (the same account) names a new coordinator with updateCoordinatorAddress (lines 183-185), a caller-checked setter that recovers no signature.'
related: []
---

## What happens

Keepers stake WETH here and leave only by a withdrawal that the keeper starts with its own ECDSA signature on a commitment. A keeper whose account takes real code can no longer start one, and the operator cannot move WETH out. An EIP-7702 delegation keeps working.

## Evidence

- [initiateTimelockedWithdrawal](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) is started by the keeper and recovers its signature with ECDSA.
- [recoverTokens](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) refuses WETH, which the constructor blacklists.
- A [keeper](https://etherscan.io/address/0x766648e039e663eea55463782a5f0543dce7fe17) without code has 10.7 WETH staked here, 5.55 WETH of it settled as spent, and no withdrawal started.

## Reviewer notes

### Mechanism

stake (lines 204-211) credits WETH to the caller. A keeper leaves by initiateTimelockedWithdrawal (305-349), which only the keeper may start (309-311) and which recovers the keeper's signature with ECDSA and compares it with the stake address (321-324), then executeTimelockedWithdrawal (356-372) after seven days with no signature; or by executeInstantWithdrawal (383-414), which the keeper calls and which recovers its signature the same way (386, 395-398). Under EIP-8151 a keeper whose account has real code recovers no address, so it can start neither. recoverTokens (CanReclaimTokens.sol 18-22) refuses WETH, blacklisted in the constructor (line 170), so the operator cannot move it out either. The contract has no proxy and no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a keeper with code: every commitment check uses ECDSA.recover and compares with stakeAddress (lines 272-275, 321-324, 395-398).
- Ruled out: a keeper that started a timelocked withdrawal before migrating: executeTimelockedWithdrawal pays it with no signature (356-372).
- Ruled out: the coordinator withdrawing for the keeper: it may only answer a withdrawal the keeper started (309-319), and still needs the keeper's signature.
- Ruled out: the coordinator's newer state voided by a keeper's migration: filed separately as findings/coordinationpaymentchannels-2f06f0df-signature-rechecked.md.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
