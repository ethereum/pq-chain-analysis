---
id: staking-4f9edd43-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their MANYU back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; an account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4f9edd43dc262b79d22e3746e3820c4536f9c689"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f9edd43dc262b79d22e3746e3820c4536f9c689#code
  proxy_of:
  copies: 2
  family: "0xf6cc6d22f23dd45b5ea55cdbd93c1bebb400095a6aae3b5314e360c0a89881d9"
  upgradeable: "no"
  admin: "0x6d3e375a349826814b5d2fe4453305e5b8c375d4"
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
  source: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  file: contracts/1_Storage.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  file: contracts/1_Storage.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  file: contracts/1_Storage.sol
  lines:
  - 646
  - 648
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  file: contracts/1_Storage.sol
  lines:
  - 670
  - 672
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  file: contracts/1_Storage.sol
  line: 657
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x2bb1d88961e07d6856b1d1d2b8a401a80379637e'
  is: 0x
  says: an account without code can call withdraw for 1,000,000,000 MANYU
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x2bb1d88961e07d6856b1d1d2b8a401a80379637e'
  override:
    '0x2bb1d88961e07d6856b1d1d2b8a401a80379637e':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  fn: balanceOf(address)(uint256)
  args:
  - '0xebe46544c6a926cab9d8df770a5e0013a1785fc0'
  is: 4000000000000000000
  says: 0xebe46544 has 4,000,000,000 MANYU in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0xebe46544c6a926cab9d8df770a5e0013a1785fc0'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000003782dace9d900000'
  from: '0xebe46544c6a926cab9d8df770a5e0013a1785fc0'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000003782dace9d900000'
  from: '0xebe46544c6a926cab9d8df770a5e0013a1785fc0'
  override:
    '0xebe46544c6a926cab9d8df770a5e0013a1785fc0':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x95af4af910c28e8ece4512bfe46f1f33687424ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f9edd43dc262b79d22e3746e3820c4536f9c689'
  is: 15106788997983182785
  says: the contract holds 15,106,788,997.98 MANYU
  for:
  - whose
  - notes
- id: head-code
  code: '0xebe46544c6a926cab9d8df770a5e0013a1785fc0'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the delegated staker's refusal and the MANYU balance re-run at the block; no other function returns the stake."
  claims: "7c2426f6872c9a1648c1cf16e2235f0fecca43d431ad269da9ae4d90a9fc84cd"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "d2a6caff2eb72d9482517e2e203e17ddfa1f5f79e0e0b78cc4d0564d83b944f5"
related: []
---

## What happens

This MANYU staking pool keeps the MANYU that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its MANYU back. An account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x4f9edd43dc262b79d22e3746e3820c4536f9c689#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xebe46544c6a926cab9d8df770a5e0013a1785fc0) with 4,000,000,000 MANYU in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take tokens out with removeTokens two hours after the reward period, so it could repay a refused user by hand; nothing obliges it to.

At the block, 3 accounts have a stake, 5,100,000,000 MANYU in all; one of them has code, an EIP-7702 delegation, with 4,000,000,000 MANYU. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2bb1d889, which has no code, can call withdraw, and is refused once it has one byte of code. 0xebe46544 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xebe46544c6a926cab9d8df770a5e0013a1785fc0.
