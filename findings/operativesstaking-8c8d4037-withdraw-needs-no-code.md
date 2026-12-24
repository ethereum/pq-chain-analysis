---
id: operativesstaking-8c8d4037-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their AICO NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a staked NFT refuses an account with code; 12 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35"
  name: "OperativesStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3fd45f7fc6da24a360e75aff9de577ab5fbdcfe7"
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
  source: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  file: OperativesStaking.sol
  line: 414
  has: (!_isContract(msg.sender)) && (msg.sender == tx.origin),
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  file: OperativesStaking.sol
  line: 423
  has: size := extcodesize(addr)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  file: OperativesStaking.sol
  lines:
  - 455
  - 455
  has: notContract
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  file: OperativesStaking.sol
  line: 463
  has: OperativesContract.transferFrom(
  says: unstake transfers the token out
  for:
  - what
  - notes
- id: plain-stake
  call: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  fn: stakedTokens(uint256)(uint256,address,uint256)
  args:
  - 212
  is:
  - 1662519049
  - '0xae717794d80c996adabfaae312cd14a259f1dd06'
  - 4
  says: token 212 is staked by 0xae717794
  for:
  - notes
- id: lock
  call: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  fn: tiersDays(uint256)(uint256)
  args:
  - 4
  is: 5184000
  says: the lock of the staker's tier, in seconds
  for:
  - notes
- id: plain
  call: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  data: '0xe449f3410000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000d4'
  from: '0xae717794d80c996adabfaae312cd14a259f1dd06'
  is: 0x
  says: that staker, without code, can call unstake for token 212
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  data: '0xe449f3410000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000d4'
  from: '0xae717794d80c996adabfaae312cd14a259f1dd06'
  override:
    '0xae717794d80c996adabfaae312cd14a259f1dd06':
      code: '0x00'
  reverts_with: Contracts not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x08fbbd722421674603f8062e6b916f65015920f5'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  fn: stakedTokens(uint256)(uint256,address,uint256)
  args:
  - 57
  is:
  - 1663848599
  - '0x08fbbd722421674603f8062e6b916f65015920f5'
  - 3
  says: token 57 is staked by 0x08fbbd72
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  data: '0xe449f341000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000039'
  from: '0x08fbbd722421674603f8062e6b916f65015920f5'
  reverts_with: Contracts not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  data: '0xe449f341000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000039'
  from: '0x08fbbd722421674603f8062e6b916f65015920f5'
  override:
    '0x08fbbd722421674603f8062e6b916f65015920f5':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35'
  is: 192
  says: the contract holds 192 AICO tokens
  for:
  - whose
  - notes
- id: head-code
  code: '0x08fbbd722421674603f8062e6b916f65015920f5'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the 90 stakers and 192 AICO NFTs held re-run at the block; no other function returns a staked NFT."
  claims: "57f46b8d7b76a5d6db0d1d8019213d7f171b4bbe3fb9f7bc94d3f16de3769844"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "bbcaacf26a944aebe6b1c22148ced0ab2050c484fa908dbd722e33916b63679b"
related: []
---

## What happens

This pool keeps AICO NFTs that users stake and gives them back only to the staker itself. The call that does so refuses an account that has code. A staker whose account moves to code can no longer get its NFTs back. 12 stakers' accounts already have code.

## Evidence

- [unstake](https://etherscan.io/address/0x8c8d40378a9bfd2eb2f6e08f62b47524286a9a35#code) refuses a caller that has code. No other function returns a staked NFT.
- [A staker](https://etherscan.io/address/0x08fbbd722421674603f8062e6b916f65015920f5) with 2 NFTs in the pool already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

unstake(uint256[]) carries notContract, which reads the caller's code size, and returns a token only to its recorded staker. It skips a token whose lock is still running without an error; the locks of the tokens tested have run out (stake date plus the tier's lock). The owner has no function that moves a staked NFT.

At the block, 90 accounts have 192 AICO NFTs staked, and 12 of those accounts have code, all of it EIP-7702 delegations, with 16 NFTs. The pool holds 192. A delegated account can clear its delegation with its key and then unstake; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 12 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xae717794, which has no code, can call unstake, and is refused once it has one byte of code. 0x08fbbd72 is refused as it is.
- Every token id's stakedTokens record and owner were read at the block, and each staker's code and the pool's token balance read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 90 accounts; at 26,699,774, 12 have EIP-7702 delegations: 0x08fbbd722421674603f8062e6b916f65015920f5, 0x2f27bd0821fb4f18cd4938c01f61adbed913f05d, 0x2fa0bd091b78d9ef6a2fa308a562deb8b5c5019b, 0x4de76a2d2a4decfd68566889e63d571173f930e4, 0x961aadeccd348d6c13b68637d17ac6b14c2207ff, 0xa754a4b33f4c4657f39e314704db3aa84df2a6f9, 0xb6410de8a11361bc10d75adc3b70b4cf07dbf509, 0xcf495e2cc0b1a59ea07d71e322eced8c71bafa99, 0xd4f770c9d344a8885e4ee94ff327fd3f78c947a0, 0xd605383e005688499d7befeda60b63acbcf88d17, 0xe919f7e48372ce22d63da57e0375d2e00e421d8f, 0xec57d038243cdac140ded49e0925a23be619b3ee.
