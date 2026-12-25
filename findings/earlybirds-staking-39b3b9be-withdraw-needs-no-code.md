---
id: earlybirds-staking-39b3b9be-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their EBG NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a staked NFT refuses an account with code; 20 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x39b3b9bea1af40812b238e72f2bf6448f019cf76"
  name: "EarlyBirds_Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x39b3b9bea1af40812b238e72f2bf6448f019cf76#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9984f19fb4fffcdd9c2f9548691f77997a5388cb"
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
  source: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  file: EarlyBirds_Staking.sol
  line: 402
  has: (!_isContract(msg.sender)) && (msg.sender == tx.origin),
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  file: EarlyBirds_Staking.sol
  line: 411
  has: size := extcodesize(addr)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  file: EarlyBirds_Staking.sol
  lines:
  - 527
  - 527
  has: notContract
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  file: EarlyBirds_Staking.sol
  line: 535
  has: EB_Contract.transferFrom(
  says: unstake transfers the token out
  for:
  - what
  - notes
- id: plain-stake
  call: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  fn: stakedTokens(uint256)(uint256,address,uint256,uint256,uint256)
  args:
  - 29
  is:
  - 1664042195
  - '0x927ce84e8d916cc384cca304f0f7ba706313dacf'
  - 2
  - 83999999897856000000
  - 400
  says: token 29 is staked by 0x927ce84e
  for:
  - notes
- id: lock
  call: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  fn: tiersDays(uint256)(uint256)
  args:
  - 2
  is: 7776000
  says: the lock of the staker's tier, in seconds
  for:
  - notes
- id: plain
  call: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  data: '0xe449f34100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001d'
  from: '0x927ce84e8d916cc384cca304f0f7ba706313dacf'
  is: 0x
  says: that staker, without code, can call unstake for token 29
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  data: '0xe449f34100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001d'
  from: '0x927ce84e8d916cc384cca304f0f7ba706313dacf'
  override:
    '0x927ce84e8d916cc384cca304f0f7ba706313dacf':
      code: '0x00'
  reverts_with: Contracts not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xed86d2803a1b2e578622777683b7160173cd0524'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  fn: stakedTokens(uint256)(uint256,address,uint256,uint256,uint256)
  args:
  - 113
  is:
  - 1700184599
  - '0xed86d2803a1b2e578622777683b7160173cd0524'
  - 4
  - 7299999953280000000000
  - 1000
  says: token 113 is staked by 0xed86d280
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  data: '0xe449f341000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000071'
  from: '0xed86d2803a1b2e578622777683b7160173cd0524'
  reverts_with: Contracts not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  data: '0xe449f341000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000071'
  from: '0xed86d2803a1b2e578622777683b7160173cd0524'
  override:
    '0xed86d2803a1b2e578622777683b7160173cd0524':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x01a8f00c64bbcbfe80087a14e9cc48001e8cb810'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39b3b9bea1af40812b238e72f2bf6448f019cf76'
  is: 588
  says: the contract holds 588 EBG tokens
  for:
  - whose
  - notes
- id: head-code
  code: '0xed86d2803a1b2e578622777683b7160173cd0524'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the 239 stakers and 588 EBG NFTs held re-run at the block; no other function returns a staked NFT."
  claims: "7dec3184c6b560e44dfea63ee376d9aafd4fa0372dff5487d2d6958a89d78be9"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "d2d41c1397ca6ff12d6909f8e68b59163bd5a8c4e27b186e066691f714680c62"
related: []
---

## What happens

This pool keeps EBG NFTs that users stake and gives them back only to the staker itself. The call that does so refuses an account that has code. A staker whose account moves to code can no longer get its NFTs back. 20 stakers' accounts already have code.

## Evidence

- [unstake](https://etherscan.io/address/0x39b3b9bea1af40812b238e72f2bf6448f019cf76#code) refuses a caller that has code. No other function returns a staked NFT.
- [A staker](https://etherscan.io/address/0xed86d2803a1b2e578622777683b7160173cd0524) with 5 NFTs in the pool already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

unstake(uint256[]) carries notContract, which reads the caller's code size, and returns a token only to its recorded staker. It skips a token whose lock is still running without an error; the locks of the tokens tested have run out (stake date plus the tier's lock). Until it calls disableEditing, the owner can rename a token's staker (changeStakersAddresses), so it could move a refused stake to another account; nothing obliges it to.

At the block, 239 accounts have 588 EBG NFTs staked, and 20 of those accounts have code, all of it EIP-7702 delegations, with 30 NFTs. The pool holds 588. A delegated account can clear its delegation with its key and then unstake; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 20 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x927ce84e, which has no code, can call unstake, and is refused once it has one byte of code. 0xed86d280 is refused as it is.
- Every token id's stakedTokens record and owner were read at the block, and each staker's code and the pool's token balance read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 239 accounts; at 26,699,774, 20 have EIP-7702 delegations: 0x0976ccb6ec8f1ed12eeee0f948e04f0e853d861a, 0x0bf683c0470954cbc7faeb787310afd8cb7a1b3b, 0x3ae9a45bc6606ec1bbde71a98dd2ec6cedabfaab, 0x575161e774566fb51e0a217ff6f64825eafe850a, 0x5d10a28a0abc0e6f10286ada27b251594a4e3e6a, 0x5df2d9a8c16c3cddd1bf073550d9b8f2d18211ef, 0x62a56027f77583b0662aef7811d7329660d641d8, 0x79ead0993971c5a339e48fe7017d7acce443ea5c, 0x8423753fe03a4f0acf792e00426bf6f758ae645d, 0x961651bf13116f56d4383fa36f9ee3240cd40bc8, 0x97925f0a1e19e8334e7af54b153d0b5ee739197a, 0x9ba439ca5d14d044def0caf2643b52d73e590f8b, 0xad74eb0f253b729a940dba8479c8e21ddf6fb775, 0xb268756774cb8257772b6496a82717917498e8ef, 0xb84404f79ebef00233e1aedb273c67c917b8840f, 0xb9d343bbe43c13475c76263d6a60f6a49718941e, 0xc4f814d88bf9a816592dad0a7f6f5ad28b39dfde, 0xc6c72124e5ce2eff432c5f07d8180d50a37dd72c, 0xed86d2803a1b2e578622777683b7160173cd0524, 0xee98bd9db1a465fbf8428f62b1d608db7961eb20.
