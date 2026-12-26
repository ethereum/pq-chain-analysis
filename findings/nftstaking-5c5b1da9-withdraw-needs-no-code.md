---
id: nftstaking-5c5b1da9-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot take their NFTs out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a staker moves its account to code; then both exits, withdraw and emergencyWithdraw, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5c5b1da92bf8e70fe105c95386c043e60b9954ae"
  name: "NftStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5c5b1da92bf8e70fe105c95386c043e60b9954ae#code
  proxy_of:
  copies: 3
  family: "0x34b5237920937043871dc851202acd5f278f7c781dea0c1ad4b5ae37ba383653"
  upgradeable: "no"
  admin: "0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the NFTs before the account moves to code; a delegated account can clear its delegation first.'
evidence_level: onchain
checks:
- id: gate
  source: '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  file: NftStaking.sol
  line: 1445
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  file: NftStaking.sol
  line: 1228
  has: return account.code.length > 0;
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: stake
  call: '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  data: '0xe3a9db1a000000000000000000000000a44adcfed2b09cd13b97134bc37dcc3fe6964e5e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000017000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000150000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001300000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000011'
  says: 0xa44adcfe has 10 NFTs staked
  for:
  - evidence-2
  - notes
- id: plain
  call: '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  data: '0xd1941b0600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001a'
  from: '0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e'
  is: 0x
  says: an account without code can take a staked NFT out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  data: '0xd1941b0600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001a'
  from: '0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e'
  override:
    '0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: unpaused
  call: '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: pause
  source: '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  file: NftStaking.sol
  line: 1471
  has: 'function pause() public onlyOwner {'
  says: the owner can pause withdraw
  for:
  - notes
- id: no-pause-emergency
  source: '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  file: NftStaking.sol
  line: 1615
  has: 'function emergencyWithdraw(uint256[] calldata tokenIds) external noContractsAllowed nonReentrant() {'
  says: emergencyWithdraw carries no pause check
  for:
  - notes
- id: held
  call: '0xf41cf5f9743f4d415709f38fb6299d5111082cf4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5c5b1da92bf8e70fe105c95386c043e60b9954ae'
  is: 13
  says: the contract holds 13 of the NFTs
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and emergencyWithdraw refuse a coded caller and pay an uncoded one; the two stakers' depositsOf sum to the 13 NFTs held; the contract is not paused."
  claims: "b350bcf76547432ecef22d41c32c25ca9c52b574331a3ebc28993fec80e25c75"
related: []
---

## What happens

This contract holds 13 NFTs that two accounts staked. It gives them back only in withdraw and emergencyWithdraw, which refuse a caller that has code. A staker whose account moves to code can no longer get its NFTs back.

## Evidence

- [emergencyWithdraw](https://etherscan.io/address/0x5c5b1da92bf8e70fe105c95386c043e60b9954ae#code) refuses a caller that has code, with "No Contracts Allowed!". withdraw carries the same check.
- [A staker](https://etherscan.io/address/0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e) with 10 NFTs staked can take them out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw, emergencyWithdraw and claimRewards carry noContractsAllowed, which reads the caller's code size and compares it with tx.origin. Both exits send NFTs only to the staker that calls. The collection is named Test, so this may be a trial deployment.

At the block, two stakers have 13 NFTs staked; none of them has code. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xa44adcfe, which has no code, can take an NFT out, and is refused once it has one byte of code.
- Each staker's NFTs were read from depositsOf at the block: 3 for 0x0438331a and 10 for 0xa44adcfe, the 13 the NFT contract holds. The contract is not paused at the block; its owner can pause withdraw with pause(), while emergencyWithdraw carries no pause check.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
