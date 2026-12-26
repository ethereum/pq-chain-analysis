---
id: constantreturnstaking-ff32a380-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their DYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; two accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xff32a38016422f51e8c0af5d333472392822feef"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xff32a38016422f51e8c0af5d333472392822feef#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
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
  source: '0xff32a38016422f51e8c0af5d333472392822feef'
  file: staking_new.sol
  line: 857
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xff32a38016422f51e8c0af5d333472392822feef'
  file: staking_new.sol
  line: 188
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0xff32a38016422f51e8c0af5d333472392822feef'
  file: staking_new.sol
  lines:
  - 1177
  - 1177
  has: noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xff32a38016422f51e8c0af5d333472392822feef'
  file: staking_new.sol
  line: 1189
  has: IERC20(TRUSTED_DEPOSIT_TOKEN_ADDRESS).safeTransfer(msg.sender, amountAfterFee);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xff32a38016422f51e8c0af5d333472392822feef'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0x8d033ec65dcfd6fcccef68b1f4c895d1e88dc580'
  is: 0x
  says: an account without code can call unstake for 0.1 DYP
  for: &id001
  - what
  - justification
  - action
- id: coded
  call: '0xff32a38016422f51e8c0af5d333472392822feef'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0x8d033ec65dcfd6fcccef68b1f4c895d1e88dc580'
  override:
    '0x8d033ec65dcfd6fcccef68b1f4c895d1e88dc580':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-stake
  call: '0xff32a38016422f51e8c0af5d333472392822feef'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x8157a72cf6ec98a9b2d58321892569a3ddbc2eaf'
  is: 2024012400599271237846
  says: 0x8157a72c has 2,024.01 DYP in it
  for:
  - notes
- id: their-code
  code: '0x8157a72cf6ec98a9b2d58321892569a3ddbc2eaf'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-2
  call: '0xff32a38016422f51e8c0af5d333472392822feef'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xdb63bb0e356e8d2ddfe0ebf9e508ee6b8758be15'
  is: 2419678242446243722592
  says: 0xdb63bb0e has 2,419.68 DYP in it
  for:
  - evidence-2
  - notes
- id: their-code-2
  code: '0xdb63bb0e356e8d2ddfe0ebf9e508ee6b8758be15'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xff32a38016422f51e8c0af5d333472392822feef'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0xdb63bb0e356e8d2ddfe0ebf9e508ee6b8758be15'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xff32a38016422f51e8c0af5d333472392822feef'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0xdb63bb0e356e8d2ddfe0ebf9e508ee6b8758be15'
  override:
    '0xdb63bb0e356e8d2ddfe0ebf9e508ee6b8758be15':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x961c8c0b1aad0c0b10a51fef6a867e3091bcef17'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff32a38016422f51e8c0af5d333472392822feef'
  is: 166536644176156225
  says: the contract holds 0.166537 DYP
  for:
  - whose
  - notes
- id: head-code
  code: '0x8157a72cf6ec98a9b2d58321892569a3ddbc2eaf'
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
- who: "skylenet:T-01a29f89-b152-75ad-822a-5dce49778d0e, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the holder list's 29 stakers and two delegated holders' stakes and code re-run at the block; no other function returns a stake."
  claims: "fbfcd2ce158da3a409d84290a70a93c027716f4dab2169feff4b56f17499fcaf"
- who: "skylenet:T-01a29f89-b152-75ad-822a-5dce49778d0e, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the holder list's 29 stakers and two delegated holders' stakes and code re-run at the block; no other function returns a stake."
  claims: "8096e85fc1ced2d51568f9d088b8a47794f3c2def6a6ebf8ca93654f7cebc230"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "f81e8c06d4292ad920af38f15d62262c56b4173eb7384b9637bfc14d19e2c6d6"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DYP back. Two accounts with a stake already have code.

## Evidence

- [unstake](https://etherscan.io/address/0xff32a38016422f51e8c0af5d333472392822feef#code) refuses a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xdb63bb0e356e8d2ddfe0ebf9e508ee6b8758be15) with 2,419.68 DYP in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

unstake carries a check that reads the caller's code size, and pays only the caller. The owner can move tokens out with claimAnyToken once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 29 accounts have a stake, 74,232.17 DYP in all; 2 of them have code, all of it EIP-7702 delegations, with 4,443.69 DYP. The contract holds 0.166537 DYP, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. The executed calls take out 0.1 DYP, because the pool holds too little for a full withdrawal. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x8d033ec6, which has no code, can call unstake, and is refused once it has one byte of code.
- The contract's holder list was read at the block, and each holder's stake and code read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 29 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0x8157a72cf6ec98a9b2d58321892569a3ddbc2eaf, 0xdb63bb0e356e8d2ddfe0ebf9e508ee6b8758be15.
