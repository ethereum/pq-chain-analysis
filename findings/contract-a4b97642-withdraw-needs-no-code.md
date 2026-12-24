---
id: contract-a4b97642-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their CRYPT back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; one account with a deposit already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa4b9764227c55857d23be9bc7dce67cb42740b37"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa4b9764227c55857d23be9bc7dce67cb42740b37#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf7431b299ae82902ef8d39cc7042e2d0f837f1a4"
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
  selector: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  fn: withdraw(uint256)
  says: the code has withdraw(uint256), the exit
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  bytecode: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  has: 5050565b3b151590565b
  says: the code reads the size of an account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  selector: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  fn: withdraw(uint256)
  says: the code has withdraw
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  selector: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  fn: withdrawAll()
  says: the code has withdrawAll
  for:
  - what
  - evidence-1
- id: getter
  selector: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  fn: userInfo(address)
  says: the code records a stake per account
  for:
  - what
  - notes
- id: plain
  call: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000342641f1706fdb7dac944'
  from: '0x97d081e35e42ea7850c4f1f0fc0b3ee7ea7b17e0'
  is: 0x
  says: an account without code can call withdraw for 3,940,300.56 vault shares
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000342641f1706fdb7dac944'
  from: '0x97d081e35e42ea7850c4f1f0fc0b3ee7ea7b17e0'
  override:
    '0x97d081e35e42ea7850c4f1f0fc0b3ee7ea7b17e0':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  fn: userInfo(address)(uint256)
  args:
  - '0x482fb3f1c3ca2baf0c6b32d2fb7255a2c0e187fa'
  is: 10788277108079547953227653
  says: 0x482fb3f1 has 10,788,277.11 vault shares in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x482fb3f1c3ca2baf0c6b32d2fb7255a2c0e187fa'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000047640d6424842327853c2'
  from: '0x482fb3f1c3ca2baf0c6b32d2fb7255a2c0e187fa'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000047640d6424842327853c2'
  from: '0x482fb3f1c3ca2baf0c6b32d2fb7255a2c0e187fa'
  override:
    '0x482fb3f1c3ca2baf0c6b32d2fb7255a2c0e187fa':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  fn: balanceOf()(uint256)
  is: 2117355561044135273511696844
  says: the vault counts 2,117,355,561.04 CRYPT for depositors
  for:
  - whose
  - notes
- id: owner-rescue
  call: '0xa4b9764227c55857d23be9bc7dce67cb42740b37'
  data: '0xdef68a9c00000000000000000000000033d40a6876ef79eb93ab78957a47227738a4f5a1'
  from: '0xf7431b299ae82902ef8d39cc7042e2d0f837f1a4'
  reverts_with: Token cannot be same as deposit token
  says: the admin's rescue refuses the deposit token
  for:
  - notes
- id: head-code
  code: '0x482fb3f1c3ca2baf0c6b32d2fb7255a2c0e187fa'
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
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and withdrawAll, the delegated depositor's refusal, the 2,117,355,561.04 CRYPT held and every holder's code re-run at the block; the admin rescue refuses the deposit token."
  claims: "708a06178c0a8757850f378a022dc00535588c70e57f9c7f38562df99ac07515"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "b4132896ca89a44dcfc7dbd563304bea0ede13922618c1a4a32c74b8f668293c"
related: []
---

## What happens

This vault stakes the CRYPT that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its CRYPT back. One account with a deposit already has code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xa4b9764227c55857d23be9bc7dce67cb42740b37#code) refuse any caller that has code. The decompiled code shows no other call that returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x482fb3f1c3ca2baf0c6b32d2fb7255a2c0e187fa) with 10,788,277.11 vault shares in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

The source is not verified. withdraw and withdrawAll carry a check that reads the caller's code size, and pay only the caller. The admin's rescue function, inCaseTokensGetStuck, refuses the deposited token.

At the block, 14 accounts have a deposit, 839,903,981.82 vault shares in all; 1 of them has code, all of it EIP-7702 delegations, with 10,788,277.11 vault shares. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. Shares are recorded per account. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as read-only calls at the block: 0x97d081e3, which has no code, can call withdraw, and is refused once it has one byte of code. 0x482fb3f1 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 14 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x482fb3f1c3ca2baf0c6b32d2fb7255a2c0e187fa.
