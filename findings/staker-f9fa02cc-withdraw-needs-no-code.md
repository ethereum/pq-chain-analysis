---
id: staker-f9fa02cc-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their POOF back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 4 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756"
  name: "Staker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4064abf89bb6a7999483806461bf3ce65f27a5b2"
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
  source: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  file: contracts/Staker.sol
  line: 43
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  file: contracts/Staker.sol
  line: 51
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  file: contracts/Staker.sol
  lines:
  - 237
  - 239
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  file: contracts/Staker.sol
  lines:
  - 264
  - 266
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  file: contracts/Staker.sol
  line: 246
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000338d08c19e1978d740000'
  from: '0x823f220b641aaa693a6d6527ad832382459956eb'
  is: 0x
  says: an account without code can call withdraw for 3,895,077 POOF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000338d08c19e1978d740000'
  from: '0x823f220b641aaa693a6d6527ad832382459956eb'
  override:
    '0x823f220b641aaa693a6d6527ad832382459956eb':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9aed5b111e3c522ba1b938d7b7bd47afe85cfa74'
  is: 105000000000000000000
  says: 0x9aed5b11 has 105 POOF in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x9aed5b111e3c522ba1b938d7b7bd47afe85cfa74'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000005b12aefafa8040000'
  from: '0x9aed5b111e3c522ba1b938d7b7bd47afe85cfa74'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000005b12aefafa8040000'
  from: '0x9aed5b111e3c522ba1b938d7b7bd47afe85cfa74'
  override:
    '0x9aed5b111e3c522ba1b938d7b7bd47afe85cfa74':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  is: 5419240886202213360525744
  says: the contract holds 5,419,240.89 POOF
  for:
  - whose
  - notes
- id: total
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  fn: 'totalSupply()(uint256)'
  is: 3925777000000000000000000
  says: 'the pool records 3,925,777 POOF staked in all'
  for:
  - notes
  - whose
- id: owner-take
  source: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  file: 'contracts/Staker.sol'
  line: 351
  has: 'IERC20(tokenAddress).safeTransfer(msg.sender, tokenAmount);'
  says: 'the owner can transfer any token out with recoverERC20'
  for:
  - notes
- id: code-2
  code: '0x08756d96ecca6bb6ff52f7a3d27696a7ee50e2c8'
  is: delegation
  says: 'one of the four stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x08756d96ecca6bb6ff52f7a3d27696a7ee50e2c8'
  is: 100000000000000000000
  says: '0x08756d96 has 100 POOF in it'
  for:
  - notes
- id: code-3
  code: '0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85'
  is: delegation
  says: 'one of the four stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85'
  is: 1000000000000000000
  says: '0x5853ed4f has 1 POOF in it'
  for:
  - notes
- id: code-4
  code: '0xcf10b967a9e422753812004cd59990f62e360760'
  is: delegation
  says: 'one of the four stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xcf10b967a9e422753812004cd59990f62e360760'
  is: 103000000000000000000
  says: '0xcf10b967 has 103 POOF in it'
  for:
  - notes

- id: head-code
  code: '0x9aed5b111e3c522ba1b938d7b7bd47afe85cfa74'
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
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry notContract reading extcodesize(msg.sender), pay only msg.sender, and revert with 'contract not allowed' once the caller has code. The pool holds 5,419,240.89 POOF and records 3,925,777 staked; 4 stakers have EIP-7702 delegations holding 105, 100, 1 and 103 POOF, their withdrawal is refused today and passes once the delegation is cleared; the owner's recoverERC20 can move tokens out. No other card covers this address."
  claims: "171fe9945e185eaf2fb5038bf90be75e0cd2d70db702e91b6ea7b800bbc3b508"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "709240ba18e7736cf20056b8c17141f396520e7fc9faa85e8910e28f46e2105c"
related: []
---

## What happens

This POOF staking pool keeps the POOF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its POOF back. 4 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xf9fa02cc165dbd70ff34d27b5ac9e0ae6d74d756#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x9aed5b111e3c522ba1b938d7b7bd47afe85cfa74) with 105 POOF in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with recoverERC20, so it could repay a refused user by hand; nothing obliges it to.

At the block, 14 accounts have a stake, 3,925,777 POOF in all; 4 of them have code, all of it EIP-7702 delegations, with 309 POOF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x823f220b, which has no code, can call withdraw, and is refused once it has one byte of code. 0x9aed5b11 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 14 accounts; at 26,699,774, 4 have EIP-7702 delegations: 0x9aed5b111e3c522ba1b938d7b7bd47afe85cfa74, 0x08756d96ecca6bb6ff52f7a3d27696a7ee50e2c8, 0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85, 0xcf10b967a9e422753812004cd59990f62e360760.
