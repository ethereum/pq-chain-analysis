---
id: constantreturnstaking-11666850-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their DYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x11666850ea73956afcd014e86ed2ae473939421d"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x11666850ea73956afcd014e86ed2ae473939421d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x65c3d0f9438644945df5bf321c9f0fcf333302b8"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x11666850ea73956afcd014e86ed2ae473939421d'
  file: ConstantReturnStaking.sol
  line: 567
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x11666850ea73956afcd014e86ed2ae473939421d'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x11666850ea73956afcd014e86ed2ae473939421d'
  file: ConstantReturnStaking.sol
  line: 717
  has: function unstake(uint amountToWithdraw) external noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0x11666850ea73956afcd014e86ed2ae473939421d'
  file: ConstantReturnStaking.sol
  line: 741
  has: function emergencyUnstake(uint amountToWithdraw) external noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x11666850ea73956afcd014e86ed2ae473939421d'
  file: ConstantReturnStaking.sol
  line: 728
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x11666850ea73956afcd014e86ed2ae473939421d'
  data: '0x2e17de780000000000000000000000000000000000000000000a65b70fcb7752b200e7c9'
  from: '0x73584b9451d6582860a13b928ec9c58b1207912b'
  is: 0x
  says: an account without code can call unstake for 12,569,594.1 DYP
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x11666850ea73956afcd014e86ed2ae473939421d'
  data: '0x2e17de780000000000000000000000000000000000000000000a65b70fcb7752b200e7c9'
  from: '0x73584b9451d6582860a13b928ec9c58b1207912b'
  override:
    '0x73584b9451d6582860a13b928ec9c58b1207912b':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x11666850ea73956afcd014e86ed2ae473939421d'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x61568dfd978fcecc8caec1c8057bfc4143b64159'
  is: 28778970169900000000000
  says: 0x61568dfd has 28,778.97 DYP in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0x61568dfd978fcecc8caec1c8057bfc4143b64159'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0x11666850ea73956afcd014e86ed2ae473939421d'
  data: '0x2e17de780000000000000000000000000000000000000000000006181c70fc0154aeb800'
  from: '0x61568dfd978fcecc8caec1c8057bfc4143b64159'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x11666850ea73956afcd014e86ed2ae473939421d'
  data: '0x2e17de780000000000000000000000000000000000000000000006181c70fc0154aeb800'
  from: '0x61568dfd978fcecc8caec1c8057bfc4143b64159'
  override:
    '0x61568dfd978fcecc8caec1c8057bfc4143b64159':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x39b46b212bdf15b42b166779b9d1787a68b9d0c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11666850ea73956afcd014e86ed2ae473939421d'
  is: 17052357949716645721028743
  says: the contract holds 17,052,357.95 DYP
  for:
  - whose
  - notes
- id: head-code
  code: '0x61568dfd978fcecc8caec1c8057bfc4143b64159'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake and emergencyUnstake, the delegated staker's refusal and the DYP balance re-run at the block; no other function returns the stake."
  claims: "70205fa67bd3d20a341340c6bc08099ea2ff0253fec16d423c71842b89e46640"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "a3217eb9402355b4668acb3692b9484c45fe76c4009b901f8f0eceffd52b570d"
related: []
---

## What happens

this DYP staking pool keeps the DYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DYP back. Some accounts with a stake already have code.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0x11666850ea73956afcd014e86ed2ae473939421d#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x61568dfd978fcecc8caec1c8057bfc4143b64159) with 28,778.97 DYP in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 19 accounts have a stake, 20,065,522.06 DYP in all; 2 of them have code, all of it EIP-7702 delegations, with 35,191.29 DYP. The contract holds 17,052,357.95 DYP, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x73584b94, which has no code, can call unstake, and is refused once it has one byte of code. 0x61568dfd is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 19 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0xd732d553192277f48d591932d3f4ec7a405db191, 0x61568dfd978fcecc8caec1c8057bfc4143b64159.
