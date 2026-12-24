---
id: cakevault-a909b4a6-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their EHX back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; one account with a deposit already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa909b4a6089a857d10a474657f8252b26c7a0e04"
  name: "CakeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa909b4a6089a857d10a474657f8252b26c7a0e04#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd933d9e1d526615483165784d89c568cb031b32a"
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
  source: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  file: autocompound.sol
  line: 976
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  file: autocompound.sol
  line: 1233
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  file: autocompound.sol
  lines:
  - 1151
  - 1151
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  file: autocompound.sol
  lines:
  - 1015
  - 1015
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  file: autocompound.sol
  line: 1185
  has: safeTransfer(msg.sender, currentAmount)
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0xd8e1d70838b3d6a4e3261edf2fb7d74d84a77b78'
  is: 0x
  says: an account without code can call withdraw for 0.1 vault shares
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0xd8e1d70838b3d6a4e3261edf2fb7d74d84a77b78'
  override:
    '0xd8e1d70838b3d6a4e3261edf2fb7d74d84a77b78':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  fn: userInfo(address)(uint256)
  args:
  - '0x6895cf0c00e416dcb7e2e78254015118a4c8f84e'
  is: 11776454584411034746719
  says: 0x6895cf0c has 11,776.45 vault shares in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x6895cf0c00e416dcb7e2e78254015118a4c8f84e'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x6895cf0c00e416dcb7e2e78254015118a4c8f84e'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x6895cf0c00e416dcb7e2e78254015118a4c8f84e'
  override:
    '0x6895cf0c00e416dcb7e2e78254015118a4c8f84e':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  fn: balanceOf()(uint256)
  is: 28604659999999999572041374
  says: the vault counts 28,604,660 EHX for depositors
  for:
  - whose
  - notes
- id: owner-rescue
  source: '0xa909b4a6089a857d10a474657f8252b26c7a0e04'
  file: autocompound.sol
  line: 1217
  has: function rescueToken(
  says: the owner can move tokens out with rescueToken
  for:
  - notes
- id: head-code
  code: '0x6895cf0c00e416dcb7e2e78254015118a4c8f84e'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and withdrawAll, the delegated depositor's refusal, the 28,604,660 EHX the vault counts and every holder's code re-run at the block; the owner's rescueToken can move tokens out."
  claims: "4622cf3fac3efefcd570f7ebded8d9b6a3f0bf7b5fe48485f80912c804b9bc41"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "3eb478105467c4274d7d97aa4f9f3cfd31f7d510aa035301f8cd634c60ada0a0"
related: []
---

## What happens

This vault stakes the EHX that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its EHX back. One account with a deposit already has code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xa909b4a6089a857d10a474657f8252b26c7a0e04#code) refuse any caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x6895cf0c00e416dcb7e2e78254015118a4c8f84e) with 11,776.45 vault shares in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and withdrawAll carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with rescueToken, so it could repay a refused user by hand; nothing obliges it to.

At the block, 43 accounts have a deposit, 28,374,832.91 vault shares in all; 1 of them has code, all of it EIP-7702 delegations, with 11,776.45 vault shares. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. Shares are recorded per account and can't be transferred. The executed calls redeem a small part, because the vault can't pay a full withdrawal now. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xd8e1d708, which has no code, can call withdraw, and is refused once it has one byte of code. 0x6895cf0c is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 43 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x6895cf0c00e416dcb7e2e78254015118a4c8f84e.
