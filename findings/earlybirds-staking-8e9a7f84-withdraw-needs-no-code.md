---
id: earlybirds-staking-8e9a7f84-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their EBG NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a staked NFT refuses an account with code; 17 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53"
  name: "EarlyBirds_Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xec8a26d9a20c81cbd2f47348c708215302a2490d"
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
  source: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  file: EarlyBirds_Staking.sol
  line: 404
  has: (!_isContract(msg.sender)) && (msg.sender == tx.origin),
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  file: EarlyBirds_Staking.sol
  line: 413
  has: size := extcodesize(addr)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  file: EarlyBirds_Staking.sol
  lines:
  - 441
  - 441
  has: notContract
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  file: EarlyBirds_Staking.sol
  line: 449
  has: EB_Contract.transferFrom(
  says: unstake transfers the token out
  for:
  - what
  - notes
- id: plain-stake
  call: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  fn: stakedTokens(uint256)(uint256,address,uint256,uint256,uint256)
  args:
  - 6
  is:
  - 1660449647
  - '0xbc2bdce0aefe1f7abc14aab24beca47d3c0ae672'
  - 3
  - 0
  - 100
  says: token 6 is staked by 0xbc2bdce0
  for:
  - notes
- id: lock
  call: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  fn: tiersDays(uint256)(uint256)
  args:
  - 3
  is: 31536000
  says: the lock of the staker's tier, in seconds
  for:
  - notes
- id: plain
  call: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  data: '0xe449f341000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006'
  from: '0xbc2bdce0aefe1f7abc14aab24beca47d3c0ae672'
  is: 0x
  says: that staker, without code, can call unstake for token 6
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  data: '0xe449f341000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006'
  from: '0xbc2bdce0aefe1f7abc14aab24beca47d3c0ae672'
  override:
    '0xbc2bdce0aefe1f7abc14aab24beca47d3c0ae672':
      code: '0x00'
  reverts_with: Contracts not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x6224b227401255bc24345206cde957fc9e6970cf'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  fn: stakedTokens(uint256)(uint256,address,uint256,uint256,uint256)
  args:
  - 213
  is:
  - 1660608732
  - '0x6224b227401255bc24345206cde957fc9e6970cf'
  - 3
  - 0
  - 0
  says: token 213 is staked by 0x6224b227
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  data: '0xe449f3410000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000d5'
  from: '0x6224b227401255bc24345206cde957fc9e6970cf'
  reverts_with: Contracts not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  data: '0xe449f3410000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000d5'
  from: '0x6224b227401255bc24345206cde957fc9e6970cf'
  override:
    '0x6224b227401255bc24345206cde957fc9e6970cf':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x3d84cbdc126b1d9dca50bffe0c7bb1940a4d029d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53'
  is: 775
  says: the contract holds 775 EBG tokens
  for:
  - whose
  - notes
- id: head-code
  code: '0x6224b227401255bc24345206cde957fc9e6970cf'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the 231 stakers and 775 EBG NFTs held re-run at the block; no other function returns a staked NFT."
  claims: "2ad8b827d622a185d68227b5ab0fd9b56e5c8f3e6794a96b51a5c222df815809"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "8a3746e7f93ae18299147d638d03b8fdd4d3804277d099d259a30123963188f6"
related: []
---

## What happens

This pool keeps EBG NFTs that users stake and gives them back only to the staker itself. The call that does so refuses an account that has code. A staker whose account moves to code can no longer get its NFTs back. 17 stakers' accounts already have code.

## Evidence

- [unstake](https://etherscan.io/address/0x8e9a7f848eaf0dee5d89ba9d22f6eed56f778e53#code) refuses a caller that has code. No other function returns a staked NFT.
- [A staker](https://etherscan.io/address/0x6224b227401255bc24345206cde957fc9e6970cf) with 8 NFTs in the pool already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

unstake(uint256[]) carries notContract, which reads the caller's code size, and returns a token only to its recorded staker. It skips a token whose lock is still running without an error; the locks of the tokens tested have run out (stake date plus the tier's lock). The owner has no function that moves a staked NFT.

At the block, 231 accounts have 775 EBG NFTs staked, and 17 of those accounts have code, all of it EIP-7702 delegations, with 40 NFTs. The pool holds 775. A delegated account can clear its delegation with its key and then unstake; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 17 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xbc2bdce0, which has no code, can call unstake, and is refused once it has one byte of code. 0x6224b227 is refused as it is.
- Every token id's stakedTokens record and owner were read at the block, and each staker's code and the pool's token balance read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 231 accounts; at 26,699,774, 17 have EIP-7702 delegations: 0x0976ccb6ec8f1ed12eeee0f948e04f0e853d861a, 0x0aab3404bfcb3c932167554ea17338a1479dfed9, 0x2882898129bfb577f756350d8443265038fce7cc, 0x2f530474ae9e916cfe40b031da957f569c915514, 0x3ae9a45bc6606ec1bbde71a98dd2ec6cedabfaab, 0x5df2d9a8c16c3cddd1bf073550d9b8f2d18211ef, 0x6224b227401255bc24345206cde957fc9e6970cf, 0x8423753fe03a4f0acf792e00426bf6f758ae645d, 0x9e5435685733787d1bb5b6e434353c65cab7c21d, 0xb268756774cb8257772b6496a82717917498e8ef, 0xb84404f79ebef00233e1aedb273c67c917b8840f, 0xb9d343bbe43c13475c76263d6a60f6a49718941e, 0xc4f814d88bf9a816592dad0a7f6f5ad28b39dfde, 0xc6c72124e5ce2eff432c5f07d8180d50a37dd72c, 0xdc0e734ae36f960445b5f38e4ae14133eb47cc7d, 0xed86d2803a1b2e578622777683b7160173cd0524, 0xee98bd9db1a465fbf8428f62b1d608db7961eb20.
