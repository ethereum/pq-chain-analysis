---
id: paymentchannels-d60eea94-own-signature-only-exit
format: 2
title: PaymentChannels ETH stakers must unstake before their accounts take real code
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
  address: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  name: PaymentChannels
  code: verified
  code_url: https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6594
  whose: users
  basis: held
activity:
  txs_90d: 5589
impact: funds-locked
action: Tell stakers to unstake their ETH before moving their accounts to real code.
evidence_level: source
checks:
- id: staked
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 709
  has: stakedAmount[msg.sender] += msg.value;
  says: ETH sent in is credited to the staker
  for:
  - what
  - whose
- id: unstake-caller
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 956
  has: 'require(msg.sender == _commitment.stakerAddress, "Invalid caller: only stakerAddress can call unstake.");'
  says: only the staker can call unstake
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unstake-sig
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 963
  - 967
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: unstake requires the staker's recovered ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: timelock-caller
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 844
  has: 'require(msg.sender == _commitment.stakerAddress, "Invalid caller: only stakerAddress can call startTimelockedUnstake
    for the first time.");'
  says: only the staker can start the timelocked exit
  for:
  - evidence-1
  - justification
  - what
- id: timelock-sig
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 853
  - 857
  has: require(recoveredStakerAddress == _commitment.stakerAddress
  says: the timelocked exit requires the staker's recovered ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: eth-unrecoverable
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/OperatorRecoverable.sol
  line: 56
  has: /* ERC20 only - ETH is not recoverable */
  says: the operator's token rescue excludes ETH
  for:
  - what
- id: no-1271
  bytecode: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  is: '3654015715019611819'
  says: the contract holds 3.65 ETH
  for:
  - what
- id: claimable
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: totalClaimableAmount()(uint256)
  args: []
  is: '3392185098471323937'
  says: 3.39 ETH is owed to claimers; the rest is stake
  for:
  - what
  - whose
- id: timer-first
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  line: 907
  has: 'must call startTimelockedUnstake first.'
  says: executeTimelockedUnstake pays only once startTimelockedUnstake has set a timer; it checks no signature
  for:
  - notes
  - justification
- id: notary-setter
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/PaymentChannels.sol
  lines:
  - 642
  - 646
  has: onlyOperator
  says: an operator replaces the stake notary by a direct call that recovers no signature
  for:
  - notes
- id: operator-gate
  source: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  file: src/OperatorRole.sol
  line: 56
  has: 'require(isOperator(_msgSender()), "OperatorRole: caller does not have the Operator role.");'
  says: the operator gate is a role lookup on the caller, which still passes for an account with code
  for:
  - notes
- id: operator
  call: '0xd60eea947aae39e507430b30ce11f142304d9cb1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - 0
  is: '0xa63717a9d0662355cffa2be6ae1badd8fdfb2093'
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
- who: RefuterB8b, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SMG PaymentChannels (ETH): unstake and startTimelockedUnstake require caller == staker and the
    staker''s own recovered signature; the operator''s rescue moves ERC-20 tokens only, so a staker with real code
    locks its own stake. Re-rated HIGH to INFORMATIONAL, PQ-16. The settlement (PQ-15) and notary cards of this
    address are separate. Refuter agreed with no objection.'
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unstake and startTimelockedUnstake both recover the staker's signature (timelock-sig, unstake-sig); executeTimelockedUnstake pays only after a started timer (timer-first)"
  claims: "a7f3673531dd5a8443b2abe5e21c46d751a85af48171874333e7bb21398e64ca"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: only the staker may send unstake or startTimelockedUnstake (PaymentChannels.sol:956, :844), so its own wallet vouches for its signature; the stake notary co-signs as today, and if the notary''s key takes code an operator names a new one with setStakeNotaryAddress, a caller-checked setter, and the ETH leaves by a call with all gas.'
related: []
---

## What happens

It holds 3.65 ETH of stakers and claimers. A staker gets its stake back only through an exit that it starts itself with its own ECDSA signature on a commitment. A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.

## Evidence

- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) require the staker as caller and its recovered ECDSA signature.

## Reviewer notes

### Mechanism

stake (line 701) credits ETH sent as msg.value to stakedAmount[msg.sender] (line 709). unstake (lines 949-994) requires msg.sender to be the staker (line 956) and the staker's signature recovered with OpenZeppelin ECDSA to equal the staker (line 967), plus the stake notary's (line 973). The fallback startTimelockedUnstake (lines 837-886) also requires the staker as first caller (line 844) and its recovered signature (line 857); executeTimelockedUnstake (lines 897-926) pays only after it, with no signature of its own. Under EIP-8151 a staker account with real code recovers to nothing, so it can start neither exit; only a timer it started before migrating still pays out, through executeTimelockedUnstake (lines 897-926), which checks no signature. The operator's token rescue (recoverToken, OperatorRecoverable.sol lines 49-62) only moves ERC20 tokens; its own comment says ETH is not recoverable. The contract is not upgradeable. Of the 3.65 ETH held, 3.39 is owed to claimers (totalClaimableAmount); the rest is stake.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Same act by direct call: the staker must send the call and still sign; no exit takes the call alone.
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: The rated settlement issue (staker signature rechecked in settleStakeCommitments, line 782): filed separately as paymentchannels-d60eea94-signature-rechecked.
- Ruled out: The notary keys (stakeNotaryAddress, claimNotaryAddress, reserveNotaryAddress): the operator can replace them; filed separately as paymentchannels-d60eea94-rotate-signer-before-migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: read again (issue #246): holds; the timed exit's payout needs no signature once started, which the notes now say.
