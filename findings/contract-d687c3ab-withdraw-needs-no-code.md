---
id: contract-d687c3ab-withdraw-needs-no-code
format: 2
title: Users whose account has code cannot take their MIDAS out of this vault
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a user moves its account to code; then the vault refuses to return its deposit.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xd687c3abf5f801f71dec83a5707814b5ff2888c8#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xf7431b299ae82902ef8d39cc7042e2d0f837f1a4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.
evidence_level: onchain
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0c2-f48c-72d9-89c8-36634b6820e3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: notContract and origin guards match source, 3 coded holders read as delegation with stakes, shares, held MIDAS and earlier tx match."
  claims: "7381d8e55accd377daf6c7ba425b610435209466684d50e470dd9bb7b2e1c362"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "295076c6ff7563778b147a8857933f1d65402997b3245e26b97c6d98e6f16725"
related: []
checks:
- id: plain
  call: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  data: '0x853828b6'
  is: 0x
  from: '0xac3be69904b62edd0cb433eee4342ef0be92dc30'
  says: an account without code can call withdrawAll
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded
  call: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  data: '0x853828b6'
  reverts_with: contract not allowed
  from: '0xac3be69904b62edd0cb433eee4342ef0be92dc30'
  override:
    '0xac3be69904b62edd0cb433eee4342ef0be92dc30':
      code: '0x00'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action
  - notes
- id: their-code
  code: '0x42bbfa8437ce2903a1d0dfc2941fbbe03214076f'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - what
  - notes
- id: refused
  call: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  data: '0x853828b6'
  reverts_with: contract not allowed
  from: '0x42bbfa8437ce2903a1d0dfc2941fbbe03214076f'
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  data: '0x853828b6'
  is: 0x
  from: '0x42bbfa8437ce2903a1d0dfc2941fbbe03214076f'
  override:
    '0x42bbfa8437ce2903a1d0dfc2941fbbe03214076f':
      code: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: stake
  call: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  fn: userInfo(address)(uint256)
  args:
  - '0xac3be69904b62edd0cb433eee4342ef0be92dc30'
  is: '2347504545299759305916533'
  says: 0xac3be699 has 2,347,504.55 vault shares
  for:
  - what
  - notes
- id: their-stake
  call: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  fn: userInfo(address)(uint256)
  args:
  - '0x42bbfa8437ce2903a1d0dfc2941fbbe03214076f'
  is: '956440426046064412614515'
  says: 0x42bbfa84 has 956,440.43 vault shares
  for:
  - evidence-2
  - what
  - notes
- id: pool
  call: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  fn: balanceOf()(uint256)
  is: '22721586294375308244654006'
  says: the vault counts 22,721,586.29 MIDAS, what it stakes in a farm included
  for:
  - what
  - whose
  - notes
- id: shares
  call: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  fn: totalShares()(uint256)
  is: '19226641703641394720631052'
  says: the vault has 19,226,641.70 shares outstanding
  for:
  - whose
  - notes
- id: paid
  tx: '0x9f89e43455629b8c59d90020f2d1d54efcb700cf4c9c79e8293649ed3d8af82c'
  to: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  ok: true
  says: an earlier withdrawal paid its caller in MIDAS
  for:
  - what
  - evidence-1
  - notes
- id: stuck
  selector: '0xd687c3abf5f801f71dec83a5707814b5ff2888c8'
  fn: inCaseTokensGetStuck(address)
  says: the code has the function the notes name for the admin
  for:
  - notes
- id: code-2
  code: "0x190f352848e520a3d86ba7ff2dd2c966ad5cdf87"
  is: delegation
  says: "one of the 3 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-2
  call: "0xd687c3abf5f801f71dec83a5707814b5ff2888c8"
  fn: "userInfo(address)(uint256)"
  args:
  - "0x190f352848e520a3d86ba7ff2dd2c966ad5cdf87"
  is: "912285379731405810855089"
  says: "0x190f3528 has 912,285.38 vault shares"
  for:
  - notes
- id: code-3
  code: "0xb6aa99c580a5203a6c0d7fa40b88d09cb5d65911"
  is: delegation
  says: "one of the 3 accounts with a deposit that have code, an EIP-7702 delegation"
  for:
  - notes
- id: stake-3
  call: "0xd687c3abf5f801f71dec83a5707814b5ff2888c8"
  fn: "userInfo(address)(uint256)"
  args:
  - "0xb6aa99c580a5203a6c0d7fa40b88d09cb5d65911"
  is: "23780039907383582057718"
  says: "0xb6aa99c5 has 23,780.04 vault shares"
  for:
  - notes
- id: origin
  bytecode: "0xd687c3abf5f801f71dec83a5707814b5ff2888c8"
  has: "70726f787920636f6e7472616374206e6f7420616c6c6f776564"
  says: "the code has the origin check the vault uses"
  for:
  - notes
- id: head-code
  code: '0x42bbfa8437ce2903a1d0dfc2941fbbe03214076f'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
---

## What happens

This unverified vault keeps users' MIDAS and gives it back only to the user itself, in a call that refuses an account with code. A user whose account moves to code can no longer get its MIDAS back. 3 accounts with a deposit already have code.

## Evidence

- [An earlier withdrawal](https://etherscan.io/tx/0x9f89e43455629b8c59d90020f2d1d54efcb700cf4c9c79e8293649ed3d8af82c) paid its caller in MIDAS. withdrawAll from an account with code fails with "contract not allowed".
- [An account](https://etherscan.io/address/0x42bbfa8437ce2903a1d0dfc2941fbbe03214076f) with 956,440.43 vault shares already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and withdrawAll read the caller's code size and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. The vault stakes the MIDAS in a farm. Its admin can pull everything from the farm (emergencyWithdraw) and take tokens out with inCaseTokensGetStuck; nothing obliges it to repay a refused user. At the block 39 accounts have a deposit, 19,226,641.70 shares in all, against 22,721,586.29 MIDAS counted by the vault; 3 of them have code, EIP-7702 delegations, with 1,892,505.85 shares. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- eth_getCode at block 26,660,000: 11,538 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xf7431b299ae82902ef8d39cc7042e2d0f837f1a4
- Sourcify and Etherscan for 0xd687c3abf5f801f71dec83a5707814b5ff2888c8: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block, with and without one byte of code at the user, for up to four users without code and four with a delegation; all gave the same answers.
- Every account that ever sent the contract a transaction was listed, and its deposit and code read at the block. Shares credited by a deposit for another user can be missing from that list.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 39 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x42bbfa8437ce2903a1d0dfc2941fbbe03214076f, 0x190f352848e520a3d86ba7ff2dd2c966ad5cdf87, 0xb6aa99c580a5203a6c0d7fa40b88d09cb5d65911.
