---
id: fegexv2-42fdd09f-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot get their INU back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its balance refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x42fdd09fca12359f32e3d36f1700e480ff6ebb49"
  name: "FEGexV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x42fdd09fca12359f32e3d36f1700e480ff6ebb49#code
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
- id: gate
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: fegex 2.sol
  line: 682
  has: require(isContract(msg.sender) == false, 'Unapproved contracts are not allowed to interact with the swap');
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: fegex 2.sol
  line: 664
  has: codehash := extcodehash(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdrawtoken
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: fegex 2.sol
  line: 874
  has: function withdrawToken(uint256 amt) external noContract
  says: withdrawToken carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  file: fegex 2.sol
  line: 881
  has: _pushUnderlying(tokenIn, msg.sender, amt);
  says: the balance is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  data: '0x50baa62200000000000000000000000000000000000000000000000000001e3e33578163'
  from: '0x3be891a598351b050aab90729abcb11a0e54a24d'
  is: 0x
  says: an account without code can call withdrawToken for 33,252.5 INU
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  data: '0x50baa62200000000000000000000000000000000000000000000000000001e3e33578163'
  from: '0x3be891a598351b050aab90729abcb11a0e54a24d'
  override:
    '0x3be891a598351b050aab90729abcb11a0e54a24d':
      code: '0x00'
  reverts_with: Unapproved contracts are not allowed to interact with the swap
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x00f29171d7bcdc464a0758cf3217fe83173772b9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42fdd09fca12359f32e3d36f1700e480ff6ebb49'
  is: 170862889391607
  says: the contract holds 170,862.89 INU
  for:
  - whose
  - notes
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

FEGexV2 keeps the INU that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its INU back.

## Evidence

- [withdrawToken](https://etherscan.io/address/0x42fdd09fca12359f32e3d36f1700e480ff6ebb49#code) refuses any caller that has code. No other function returns a balance to its owner.
- [The contract](https://etherscan.io/address/0x42fdd09fca12359f32e3d36f1700e480ff6ebb49#code) holds 170,862.89 INU. 0x3be891a5 can take out 33,252.5 INU today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawToken carries a check that reads the caller's code size, and pays only the caller. PayToken, SELLSmart and the liquidity functions, which could also move the balance, carry the same check. No whitelist lets an account past it.

At the block, 3 accounts have a balance, 33,252.5 INU in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x3be891a5, which has no code, can call withdrawToken, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its balance and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
