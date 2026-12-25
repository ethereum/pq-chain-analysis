---
id: berkimstaking-e580bf57-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot take their Berkim NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'Returns are switched off today; once the team opens them, an account with code is still refused.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe580bf57ef72d9d671e6603a85f3103045d4b764"
  name: "berkimStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe580bf57ef72d9d671e6603a85f3103045d4b764#code
  proxy_of: "0x9a8fbc11731f0564c6313d5ab74de7465451a813"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3333335a61767108d9444178e897da294b721676"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Return the NFTs of stakers with code with forceUnstake when unstaking opens, or drop the code check in an upgrade.'
evidence_level: onchain
checks:
- id: impl
  storage: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009a8fbc11731f0564c6313d5ab74de7465451a813'
  says: the proxy runs the code at 0x9a8fbc11
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x9a8fbc11731f0564c6313d5ab74de7465451a813'
  file: berkimStaking.sol
  line: 1144
  has: require((!_isContract(msg.sender)) && (msg.sender == tx.origin), "CONTRACTS_NOT_ALLOWED");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: exit
  source: '0x9a8fbc11731f0564c6313d5ab74de7465451a813'
  file: berkimStaking.sol
  line: 1195
  has: function unstakeTokens(uint256[] calldata tokenIds) external notContract
  says: unstakeTokens carries that check
  for:
  - what
  - evidence-1
- id: avail
  source: '0x9a8fbc11731f0564c6313d5ab74de7465451a813'
  file: berkimStaking.sol
  line: 1187
  has: function toggleBagUnStakingAvailability(uint256 bagId) external onlyTeam
  says: the team opens unstaking for one group of stakes at a time
  for:
  - what
  - evidence-2
  - notes
- id: force
  source: '0x9a8fbc11731f0564c6313d5ab74de7465451a813'
  file: berkimStaking.sol
  line: 1293
  has: nftContract.transferFrom(address(this), stakedTokens[tokenIds[index]].stakerAddress, tokenIds[index]);
  says: forceUnstake sends an NFT to its recorded staker
  for:
  - action
  - notes
- id: closed
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xc782311c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x683e1164cf26875710737c77fbbe9af8abccd0ad'
  is: 0x
  override:
    '0x64702debc7e5718640fc5a3fc599a92919c0baa3':
      code: '0x60006000fd'
  says: 'today unstakeTokens never reaches the NFT: it succeeds even when the NFT contract is replaced by one that always fails'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: reaches
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xc782311c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x683e1164cf26875710737c77fbbe9af8abccd0ad'
  override:
    '0xe580bf57ef72d9d671e6603a85f3103045d4b764':
      stateDiff:
        '0x6d5257204ebe7d88fd91ae87941cb2dd9d8062b64ae5a2bd2d28ec40b9fbf6df': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x64702debc7e5718640fc5a3fc599a92919c0baa3':
      code: '0x60006000fd'
  reverts: true
  says: with the group's switch on, the same call does reach the NFT's transfer
  for:
  - what
  - notes
- id: open
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xc782311c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x683e1164cf26875710737c77fbbe9af8abccd0ad'
  is: 0x
  override:
    '0xe580bf57ef72d9d671e6603a85f3103045d4b764':
      stateDiff:
        '0x6d5257204ebe7d88fd91ae87941cb2dd9d8062b64ae5a2bd2d28ec40b9fbf6df': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the group's switch on, a staker without code can take its NFT back
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: coded
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xc782311c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x683e1164cf26875710737c77fbbe9af8abccd0ad'
  override:
    '0xe580bf57ef72d9d671e6603a85f3103045d4b764':
      stateDiff:
        '0x6d5257204ebe7d88fd91ae87941cb2dd9d8062b64ae5a2bd2d28ec40b9fbf6df': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x683e1164cf26875710737c77fbbe9af8abccd0ad':
      code: '0x00'
  reverts_with: CONTRACTS_NOT_ALLOWED
  says: with the switch on, the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: their-code
  code: '0xf6464cd26e22edc5d7ccd39d7856bc614bb60c98'
  is: delegation
  says: another staker already has code, an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: their-stake
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xc0788555000000000000000000000000000000000000000000000000000000000000001a'
  is: '0x0000000000000000000000000000000000000000000000000000000066aa4827000000000000000000000000f6464cd26e22edc5d7ccd39d7856bc614bb60c980000000000000000000000000000000000000000000000000000000000000000'
  says: 0xf6464cd2 is the recorded staker of NFT 26
  for:
  - evidence-3
  - notes
- id: their-refusal
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xc782311c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001a'
  from: '0xf6464cd26e22edc5d7ccd39d7856bc614bb60c98'
  reverts_with: CONTRACTS_NOT_ALLOWED
  says: its own call is refused as it is
  for:
  - evidence-3
  - notes
- id: setter
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xd6139d340000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333335a61767108d9444178e897da294b721676'
  is: 0x
  says: the owner can open a group
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: setter-other
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xd6139d340000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: NOT_ALLOWED_CALLER
  says: an account outside the team cannot
  for:
  - notes
- id: owner
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  fn: owner()(address)
  is: '0x3333335a61767108d9444178e897da294b721676'
  says: the contract has one owner
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0x3333335a61767108d9444178e897da294b721676'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: repair
  call: '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  data: '0xab4cf35d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001a'
  from: '0x3333335a61767108d9444178e897da294b721676'
  is: 0x
  says: the owner can return an NFT to its staker
  for:
  - action
  - notes
- id: held
  call: '0x64702debc7e5718640fc5a3fc599a92919c0baa3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe580bf57ef72d9d671e6603a85f3103045d4b764'
  is: 57
  says: the contract holds 57 Berkim NFTs
  for:
  - evidence-3
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1e6-13f3-72b2-b931-13870a8721d5, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the proxy runs the gated code, unstakeTokens refuses a caller with code once the team opens a group (run with the switch flipped), the team can open a group and return NFTs with forceUnstake, and no other card covers this address"
  claims: "b0eaf74353190e223d5f395e27b93dbe8579a50370e7a7ba5d404cbd30feaab0"
related: []
---

## What happens

This contract keeps the Berkim NFTs that 31 accounts staked. unstakeTokens gives an NFT back to its staker and refuses an account that has code. No NFT comes back today, because the team has not opened unstaking for any group. Once it does, only accounts without code can leave.

## Evidence

- [unstakeTokens](https://etherscan.io/address/0x9a8fbc11731f0564c6313d5ab74de7465451a813#code) returns the NFT to an account without code and answers "CONTRACTS_NOT_ALLOWED" once it has code, both run with the switch on.
- Every group of stakes is closed today. [The owner](https://etherscan.io/address/0x3333335a61767108d9444178e897da294b721676), or a team account, can open one by a direct call.
- The contract holds 57 NFTs. [One staker](https://etherscan.io/address/0xf6464cd26e22edc5d7ccd39d7856bc614bb60c98) already has code, a delegation, and its call is refused.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x9a8fbc11. unstakeTokens reads the caller's code size and skips, without an error, any NFT whose group (the stakeType its staker chose) is not open. unstakingEnabled is on, but unstakingAvailable is off for all six groups in use (0 to 5), so the path is dormant. What reopens it is toggleBagUnStakingAvailability, which the owner and the accounts on the team list can call. The other guards are open: no staked NFT is on the blacklist, and the reward of every group is 0. forceUnstake returns an NFT to its recorded staker whatever code it has, and only the team can call it. The team can also replace the code. Nothing obliges it to do either.

### Checks

- eth_getCode at block 26,660,000: 225 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x9a8fbc11731f0564c6313d5ab74de7465451a813
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: 0x3333335a61767108d9444178e897da294b721676
- the verified source of 0x9a8fbc11731f0564c6313d5ab74de7465451a813 can upgrade: _authorizeUpgrade in berkimStaking does not always revert
- Sourcify for 0xe580bf57ef72d9d671e6603a85f3103045d4b764: verified, name ERC1967Proxy
- Sourcify for 0x9a8fbc11731f0564c6313d5ab74de7465451a813: verified, name berkimStaking
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Every NFT that ever moved into the contract was listed, and its owner and stake record read at the block: 57 held, 31 stakers. One staker, with one NFT, has code; it can clear its delegation first. Code adopted in place under EIP-8298 would stay.
- unstakingAvailable and rewardAmounts were read for groups 0 to 5, and unStakingBlackList for each of the 57 NFTs.
- The NFTs have no price source here, so the value on this card leaves them out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4766: filed as a PQ-26 candidate: found by listing the proxies that delegate-call the 291 implementations left out on #4710.
- 2026-12-24: #5097: at 26,690,000, 31 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xf6464cd26e22edc5d7ccd39d7856bc614bb60c98.
