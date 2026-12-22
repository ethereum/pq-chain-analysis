---
id: staking-f0168522-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their SHIBA back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 3 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf01685220ef7a2766dcf34812a3c901ba7717c9c"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf01685220ef7a2766dcf34812a3c901ba7717c9c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe31ec0a607cc2c6a85f9fa9d60455c3cc363413c"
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
  source: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  file: Staking.sol
  line: 527
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  file: Staking.sol
  line: 535
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  file: Staking.sol
  lines:
  - 672
  - 674
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  file: Staking.sol
  lines:
  - 696
  - 698
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  file: Staking.sol
  line: 683
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  data: '0x2e1a7d4d000000000000000000000000000000000000000c9f2c9cd038943736989c0000'
  from: '0x2532c1aa5d5a9aef0e0c70216189de4409a821ed'
  is: 0x
  says: an account without code can call withdraw for 999,999,999,999 SHIBA
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  data: '0x2e1a7d4d000000000000000000000000000000000000000c9f2c9cd038943736989c0000'
  from: '0x2532c1aa5d5a9aef0e0c70216189de4409a821ed'
  override:
    '0x2532c1aa5d5a9aef0e0c70216189de4409a821ed':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  is: 1000000000000000000
  says: 0x3be2a072 has 1 SHIBA in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  override:
    '0x3be2a0727eb9dc377b62e5853f60d952667a1fea':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xfd1450a131599ff34f3be1775d8c8bf79e353d8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf01685220ef7a2766dcf34812a3c901ba7717c9c'
  is: 2948562766057620252060701093587
  says: the contract holds 2.949 trillion SHIBA
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This SHIBA staking pool keeps the SHIBA that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its SHIBA back. 3 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xf01685220ef7a2766dcf34812a3c901ba7717c9c#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x3be2a0727eb9dc377b62e5853f60d952667a1fea) with 1 SHIBA in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with removeTokens two hours after the reward period, so it could repay a refused user by hand; nothing obliges it to.

At the block, 44 accounts have a stake, 2.001 trillion SHIBA in all; 3 of them have code, all of it EIP-7702 delegations, with 3 SHIBA. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2532c1aa, which has no code, can call withdraw, and is refused once it has one byte of code. 0x3be2a072 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
