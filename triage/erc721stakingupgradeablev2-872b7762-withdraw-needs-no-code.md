---
id: erc721stakingupgradeablev2-872b7762-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot unstake their GEM NFTs'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 20 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x872b77628616c066b9506f23dfdb93bd1ba7f95f"
  name: "ERC721StakingUpgradeableV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x872b77628616c066b9506f23dfdb93bd1ba7f95f#code
  proxy_of: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'In the next upgrade, let an account with code leave; a delegated staker can clear its delegation first and then leave.'
evidence_level: onchain
checks:
- id: impl
  storage: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000097a268d4db491e4189c63974193d2578c16eb55a'
  says: the proxy runs the code at 0x97a268d4
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  line: 2882
  has: if (AddressUpgradeable.isContract(msg.sender)) revert("no bots here");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  line: 2283
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-unstakebatch
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  lines:
  - 2999
  - 3002
  has: addressVerify
  says: unstakeBatch carries that check
  for:
  - what
  - evidence-1
- id: plain-stake
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0x2e63eb0f000000000000000000000000000000000000000000000000000000000000004c'
  is: '0x000000000000000000000000f7ca6595a5cd1011b455eb54d82a5ca64b43015a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000063e5ac9f'
  says: 0xf7ca6595 has 187 GEM NFTs staked
  for:
  - notes
- id: plain
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0xe64a21f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004c'
  from: '0xf7ca6595a5cd1011b455eb54d82a5ca64b43015a'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0xe64a21f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004c'
  from: '0xf7ca6595a5cd1011b455eb54d82a5ca64b43015a'
  override:
    '0xf7ca6595a5cd1011b455eb54d82a5ca64b43015a':
      code: '0x00'
  reverts_with: no bots here
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x19d69924b545feb6b50096addf540c5618663291'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0x2e63eb0f000000000000000000000000000000000000000000000000000000000000003c'
  is: '0x00000000000000000000000019d69924b545feb6b50096addf540c561866329100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000063e5eeb7'
  says: 0x19d69924 has 101 GEM NFTs staked
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0xe64a21f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003c'
  from: '0x19d69924b545feb6b50096addf540c5618663291'
  reverts_with: no bots here
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0xe64a21f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003c'
  from: '0x19d69924b545feb6b50096addf540c5618663291'
  override:
    '0x19d69924b545feb6b50096addf540c5618663291':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This pool holds the GEM NFTs that users stake and releases them only when the staker itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 20 stakers already have code.

## Evidence

- [unstakeBatch](https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code) refuses any caller that has code. claimRewards, which pays the staking rewards, refuses it too.
- [A staker](https://etherscan.io/address/0x19d69924b545feb6b50096addf540c5618663291) with 101 GEM NFTs staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x97a268d4. unstakeBatch and claimRewards carry addressVerify, which reads the caller's code size; unstakeBatch returns a token only to its recorded staker. The owner can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 116 accounts have 1,128 GEM NFTs staked; 20 of them have code, all of it EIP-7702 delegations, with 280 NFTs. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xf7ca6595, which has no code, can leave, and is refused once it has one byte of code. 0x19d69924 is refused as it is.
- Every token was listed, and its recorded staker and that staker's code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
