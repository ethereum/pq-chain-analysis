---
id: constantreturnstaking-0b92e7f0-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their DYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0b92e7f074e7ade0181a29647ea8474522e6a7c2"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b92e7f074e7ade0181a29647ea8474522e6a7c2#code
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
  source: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  file: ConstantReturnStaking.sol
  line: 857
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  file: ConstantReturnStaking.sol
  line: 188
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  file: ConstantReturnStaking.sol
  lines:
  - 1177
  - 1177
  has: noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  file: ConstantReturnStaking.sol
  line: 1189
  has: IERC20(TRUSTED_DEPOSIT_TOKEN_ADDRESS).safeTransfer(msg.sender, amountAfterFee);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0x77016e79c2b67262a6a5649a3109b49b2c99c3d3'
  is: 0x
  says: an account without code can call unstake for 0.1 DYP
  for: &id001
  - what
  - justification
  - action
- id: coded
  call: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0x77016e79c2b67262a6a5649a3109b49b2c99c3d3'
  override:
    '0x77016e79c2b67262a6a5649a3109b49b2c99c3d3':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-stake
  call: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x1d80ba0ee02eab793e390da21bdece91a43e3aef'
  is: 2545890620489815527817
  says: 0x1d80ba0e has 2,545.89 DYP in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x1d80ba0ee02eab793e390da21bdece91a43e3aef'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0x1d80ba0ee02eab793e390da21bdece91a43e3aef'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0x1d80ba0ee02eab793e390da21bdece91a43e3aef'
  override:
    '0x1d80ba0ee02eab793e390da21bdece91a43e3aef':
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
  - '0x0b92e7f074e7ade0181a29647ea8474522e6a7c2'
  is: 495713331691533960
  says: the contract holds 0.495713 DYP
  for:
  - whose
  - notes
- id: head-code
  code: '0x1d80ba0ee02eab793e390da21bdece91a43e3aef'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the holder list's 28 stakers and one delegated refusal re-run at the block; no other function returns a stake."
  claims: "5a37db438570ccefc8ce12a2db4856e5cf2ce34c28afe0eb9783e800244f59a9"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "964f51b2903b4ecd3eff3ac81a51a849f1719ac797259214e1c78f67d2ef2910"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DYP back. One account with a stake already has code.

## Evidence

- [unstake](https://etherscan.io/address/0x0b92e7f074e7ade0181a29647ea8474522e6a7c2#code) refuses a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x1d80ba0ee02eab793e390da21bdece91a43e3aef) with 2,545.89 DYP in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

unstake carries a check that reads the caller's code size, and pays only the caller. The owner can move tokens out with claimAnyToken once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 28 accounts have a stake, 35,511.5 DYP in all; 1 of them has code, an EIP-7702 delegation, with 2,545.89 DYP. The contract holds 0.495713 DYP, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. The executed calls take out 0.1 DYP, because the pool holds too little for a full withdrawal. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x77016e79, which has no code, can call unstake, and is refused once it has one byte of code.
- The contract's holder list was read at the block, and each holder's stake and code read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 28 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x1d80ba0ee02eab793e390da21bdece91a43e3aef.
