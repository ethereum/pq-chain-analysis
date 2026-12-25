---
id: contract-8386954c-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'The call that returns a stake refuses an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8386954c44e9d72aa7a5433a7af64b6f8b740f59"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8386954c44e9d72aa7a5433a7af64b6f8b740f59#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
- id: exit
  selector: '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  fn: unstake(address,uint256)
  says: the code has unstake(address,uint256), the staker's exit
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  bytecode: '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  has: '506c656173652075736520796f757220696e646976696475616c206163636f75'
  says: the code holds the refusal "Please use your individual account"
  for:
  - what
  - evidence-1
- id: plain
  call: '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  data: '0xc2a672e0000000000000000000000000aeaf0c8f9b6b281a1f552f3bda1958091c762de3000000000000000000000000000000000000000000000002f26583fd063c0000'
  from: '0xe4069c2c2793d2e984a2b9fa2992d158a4d301b3'
  is: 0x
  says: a staker without code can take out its 54.36 LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  data: '0xc2a672e0000000000000000000000000aeaf0c8f9b6b281a1f552f3bda1958091c762de3000000000000000000000000000000000000000000000002f26583fd063c0000'
  from: '0xe4069c2c2793d2e984a2b9fa2992d158a4d301b3'
  override:
    '0xe4069c2c2793d2e984a2b9fa2992d158a4d301b3':
      code: '0x00'
  reverts_with: Please use your individual account
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  fn: accountLpInfos(address,address)(uint256,uint256,uint256)
  args:
  - '0xaeaf0c8f9b6b281a1f552f3bda1958091c762de3'
  - '0x779677c15162419b30ec8220236ad7151b872411'
  is:
  - 11186000000000000000
  - 1632946620
  - 1632946620
  says: 0x779677c1 has 11.186 LP tokens in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0x779677c15162419b30ec8220236ad7151b872411'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  data: '0xc2a672e0000000000000000000000000aeaf0c8f9b6b281a1f552f3bda1958091c762de30000000000000000000000000000000000000000000000009b3ca7bbe9850000'
  from: '0x779677c15162419b30ec8220236ad7151b872411'
  reverts_with: Please use your individual account
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  data: '0xc2a672e0000000000000000000000000aeaf0c8f9b6b281a1f552f3bda1958091c762de30000000000000000000000000000000000000000000000009b3ca7bbe9850000'
  from: '0x779677c15162419b30ec8220236ad7151b872411'
  override:
    '0x779677c15162419b30ec8220236ad7151b872411':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xaeaf0c8f9b6b281a1f552f3bda1958091c762de3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  is: 195948000000000000000
  says: the contract holds 195.948 LP tokens
  for:
  - whose
  - notes
- id: exit-migrate
  call: '0x8386954c44e9d72aa7a5433a7af64b6f8b740f59'
  data: '0xce5494bb000000000000000000000000aeaf0c8f9b6b281a1f552f3bda1958091c762de3'
  from: '0x779677c15162419b30ec8220236ad7151b872411'
  reverts_with: Please use your individual account
  says: migrate(address), the move to a follow-up contract, refuses that account too
  for:
  - what
  - evidence-1
  - notes

- id: head-code
  code: '0x779677c15162419b30ec8220236ad7151b872411'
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
  note: "tools/verify_card.py, another model, from --prepare: The bytecode gate on unstake and migrate, the delegated staker's refusal and the LP balance re-run at the block; no other call returns a stake."
  claims: "8d5c198b73e36fa71162a2485453bed5e92f84771d756adc9a417e95d4648d2a"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "54bb993151a74c7bfdfa8ed1f692d16326141844f3b2be9d94ae6affa1cab97e"
related: []
---

## What happens

This pool keeps the LP tokens that users stake and gives them back only to the staker itself. That call refuses an account that has code. A staker whose account moves to code can no longer get its LP tokens back. Some accounts with a stake already have code.

## Evidence

- [unstake](https://etherscan.io/address/0x8386954c44e9d72aa7a5433a7af64b6f8b740f59#code) refuses a caller that has code. The decompiled code shows no other call that returns a stake to its owner.
- [An account](https://etherscan.io/address/0x779677c15162419b30ec8220236ad7151b872411) with 11.186 LP tokens in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

The source is not verified. unstake(address,uint256) (0xc2a672e0) requires that the caller has no code ("Please use your individual account") and pays the caller's recorded stake. migrate(address), which moves a stake to a follow-up contract, carries the same check. stake(address,uint256) does not, so an account with code can put tokens in and not take them out.

At the block, 35 accounts have a stake, 195.948 LP tokens of 0xaeaf0c8f in all; 7 of them have code, all of it EIP-7702 delegations, with 24.13 LP tokens. The contract holds 195.948 LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 7 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as read-only calls at the block: 0xe4069c2c, which has no code, can take out its whole stake, and is refused once it has one byte of code. 0x779677c1 is refused as it is.
- Every account that ever staked was listed from the contract's transactions, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 35 accounts; at 26,699,774, 7 have EIP-7702 delegations: 0xb94be5cdf97401560507792e92c3a29102e5457f, 0x7b9f788dcc0c87b92514cd8298255aacb8df1a6e, 0x0ca78ed9f48dfc2dbbff9e1d55227e52359776f0, 0x3d8ef995a36965f17b4461848a8fbe92789a18db, 0x779677c15162419b30ec8220236ad7151b872411, 0x5853ed4f26a3fcea565b3fbc698bb19cdf6deb85, 0xed39a2d3a17c0377160b8aeba665e227e5ee511e.
