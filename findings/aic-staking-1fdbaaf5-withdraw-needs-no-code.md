---
id: aic-staking-1fdbaaf5-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their AIC NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a staked NFT refuses an account with code; 10 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6"
  name: "AIC_Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6#code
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
  source: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  file: AIC_Staking.sol
  line: 393
  has: require((!_isContract(msg.sender)) && (msg.sender == tx.origin), "Contracts not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  file: AIC_Staking.sol
  line: 400
  has: size := extcodesize(addr)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  file: AIC_Staking.sol
  lines:
  - 419
  - 419
  has: notContract
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  file: AIC_Staking.sol
  line: 422
  has: AIC_Contract.transferFrom(
  says: unstake transfers the token out
  for:
  - what
  - notes
- id: plain-stake
  call: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  fn: stakedTokens(uint256)(uint256,address)
  args:
  - 106
  is:
  - 1654577613
  - '0x7a37410fd3fd23120cb3fbfc69b2d6a93c1cf325'
  says: token 106 is staked by 0x7a37410f
  for:
  - notes
- id: plain
  call: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  data: '0xe449f34100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006a'
  from: '0x7a37410fd3fd23120cb3fbfc69b2d6a93c1cf325'
  is: 0x
  says: that staker, without code, can call unstake for token 106
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  data: '0xe449f34100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006a'
  from: '0x7a37410fd3fd23120cb3fbfc69b2d6a93c1cf325'
  override:
    '0x7a37410fd3fd23120cb3fbfc69b2d6a93c1cf325':
      code: '0x00'
  reverts_with: Contracts not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xc941b6df1cb43025457c7e75d1795bbbac4e9587'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  fn: stakedTokens(uint256)(uint256,address)
  args:
  - 2
  is:
  - 1657019808
  - '0xc941b6df1cb43025457c7e75d1795bbbac4e9587'
  says: token 2 is staked by 0xc941b6df
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  data: '0xe449f341000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0xc941b6df1cb43025457c7e75d1795bbbac4e9587'
  reverts_with: Contracts not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  data: '0xe449f341000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0xc941b6df1cb43025457c7e75d1795bbbac4e9587'
  override:
    '0xc941b6df1cb43025457c7e75d1795bbbac4e9587':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6'
  is: 130
  says: the contract holds 130 AIC tokens
  for:
  - whose
  - notes
- id: head-code
  code: '0xc941b6df1cb43025457c7e75d1795bbbac4e9587'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the delegated staker's refusal, the 115 stakers and 130 AIC held re-run at the block; no other function returns a staked NFT."
  claims: "790d009621e9ed75169be35911c95d32c5ba457d356c311a620247306142ac83"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "72cd81001d5c5afe86976fd4f6e033c36bb8c7df54b5189b9b373fc8793da1f4"
related: []
---

## What happens

This pool keeps AIC NFTs that users stake and gives them back only to the staker itself. The call that does so refuses an account that has code. A staker whose account moves to code can no longer get its NFTs back. 10 stakers' accounts already have code.

## Evidence

- [unstake](https://etherscan.io/address/0x1fdbaaf5a73c308a3d66f620201983a28b49d7f6#code) refuses a caller that has code. No other function returns a staked NFT.
- [A staker](https://etherscan.io/address/0xc941b6df1cb43025457c7e75d1795bbbac4e9587) with 1 NFT in the pool already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

unstake(uint256[]) carries notContract, which reads the caller's code size, and returns a token only to its recorded staker. The owner has no function that moves a staked NFT.

At the block, 115 accounts have 130 AIC NFTs staked, and 10 of those accounts have code, all of it EIP-7702 delegations, with 10 NFTs. The pool holds 130. A delegated account can clear its delegation with its key and then unstake; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 10 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x7a37410f, which has no code, can call unstake, and is refused once it has one byte of code. 0xc941b6df is refused as it is.
- Every token id's stakedTokens record and owner were read at the block, and each staker's code and the pool's token balance read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 115 accounts; at 26,699,774, 10 have EIP-7702 delegations: 0x14053b06d0094b3004d07d89745654f7b45e23e7, 0x2fa0bd091b78d9ef6a2fa308a562deb8b5c5019b, 0x60d71d296875cfb701949cec1ea6ac1ffd2e9a62, 0x6b5e8fa4a4399ad73985da3b50a32522a81e2f00, 0x9d9fa64bd35f06c9f0e9598a7df93c31d72d14ce, 0xc941b6df1cb43025457c7e75d1795bbbac4e9587, 0xc9d0b84cc579e50c5140be56faf6aaaae6878250, 0xcf495e2cc0b1a59ea07d71e322eced8c71bafa99, 0xd605383e005688499d7befeda60b63acbcf88d17, 0xe9504835ac8a68178aaffd3145fd7e4a48683d2a.
