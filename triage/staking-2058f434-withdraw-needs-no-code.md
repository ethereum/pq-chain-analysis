---
id: staking-2058f434-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their Apex back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2058f43415717cda8400028a8467ccb3fc7699ec"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2058f43415717cda8400028a8467ccb3fc7699ec#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xab8420bf5e9fea3e85ad0508aab916905d82de20"
value:
  usd: 137
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit-withdrawfrommainpool
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  lines:
  - 1591
  - 1592
  has: require(!Address.isContract(_msgSender())
  says: withdrawFromMainPool carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawfromotherpools
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  lines:
  - 1642
  - 1643
  has: require(!Address.isContract(_msgSender())
  says: withdrawFromOtherPools carries that check
  for:
  - what
  - evidence-1
- id: exit-claim
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  lines:
  - 1701
  - 1702
  has: require(!Address.isContract(_msgSender())
  says: claim carries that check
  for:
  - what
  - evidence-1
- id: size
  source: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  file: Staking.sol
  line: 357
  has: return account.code.length > 0;
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  is: 0x
  says: an account without code can withdraw its whole stake, 10,546.95 Apex
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061'
  override:
    '0x18a7a3e8aaeeb5571aa9331137d4a3b7c1769061':
      code: '0x00'
  reverts_with: Message sender cannot be a contract
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xf345754d715fb208f7b3965fa5fa0b4cff2dfe8f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2058f43415717cda8400028a8467ccb3fc7699ec'
  is: 128510583027059
  says: the contract holds 128,510.58 Apex
  for:
  - whose
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Apex staking pool keeps the tokens users put in and gives them back only to the user itself. Every exit refuses an account that has code. A user whose account moves to code can no longer get its tokens or rewards back.

## Evidence

- [withdrawFromMainPool, withdrawFromOtherPools and claim](https://etherscan.io/address/0x2058f43415717cda8400028a8467ccb3fc7699ec#code) refuse any caller that has code; withdrawAll and withdrawPercent call them.
- [The contract](https://etherscan.io/address/0x2058f43415717cda8400028a8467ccb3fc7699ec#code) holds 128,510.58 Apex. 0x18a7a3e8 can take out its 10,546.95 today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawFromMainPool, withdrawFromOtherPools and claim require that the caller is not a contract, by its code size, and pay only the caller; withdrawAll and withdrawPercent go through the first two. The owner can take the collected penalties, but no function pays one account's stake for it.

At the block, 8 accounts have a stake, 28,534.75 Apex in all; none of them has code. The rest of what the contract holds is rewards, collected penalties and 0.09 ETH. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x18a7a3e8, which has no code, can call withdrawAll, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
