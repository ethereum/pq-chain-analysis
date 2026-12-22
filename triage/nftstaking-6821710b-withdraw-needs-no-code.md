---
id: nftstaking-6821710b-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their NFTs back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with one already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6821710b0d6e9e10acfd8433ad023f874ed782f1"
  name: "NftStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6821710b0d6e9e10acfd8433ad023f874ed782f1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 180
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
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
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
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  file: NftStaking.sol
  line: 1228
  has: return account.code.length > 0;
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  file: NftStaking.sol
  line: 1591
  has: function withdraw(uint256[] calldata tokenIds) external whenNotPaused noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  file: NftStaking.sol
  line: 1615
  has: function emergencyWithdraw(uint256[] calldata tokenIds) external noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: owner-tokens
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  file: NftStaking.sol
  line: 1636
  has: function withdrawTokens() external onlyOwner {
  says: the owner's withdrawTokens moves the reward token, not the NFTs
  for:
  - notes
- id: plain
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009'
  from: '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0'
  is: 0x
  says: an account without code can take its NFT back
  for: &id001
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009'
  from: '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0'
  override:
    '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-code
  code: '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000188'
  from: '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000188'
  from: '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  override:
    '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xcd60d912655281908ee557ce1add61e983385a03'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  is: 339
  says: the contract holds 339 WorldofDypians NFTs
  for:
  - whose
  - what
  - notes
- id: theirs
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: depositsOf(address)(uint256[])
  args:
  - '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  is:
  - 392
  says: NFT 392 is recorded as that account's
  for:
  - evidence-2
  - notes
- id: owner-stake
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: owner()(address)
  is: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  says: the owner is 0x910090ea, the largest depositor
  for:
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

NftStaking holds 339 WorldofDypians NFTs for 5 accounts and gives an NFT back only to the account that staked it. That call refuses an account that has code. One account with a staked NFT already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x6821710b0d6e9e10acfd8433ad023f874ed782f1#code) refuse any caller that has code. No other function returns an NFT to its owner.
- [An account](https://etherscan.io/address/0xe42c37f8f382fe2f2e042b518c5e72d3247100e8) with a staked NFT already has code, a delegation. Its emergencyWithdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and send the NFT only to the caller. The owner's withdrawTokens moves the reward token, not the NFTs, and no function lets anyone else return them. withdraw also pays rewards; for 0x09e62eb7 it reverts at the block while emergencyWithdraw works.

At the block, 5 accounts have 339 NFTs staked, 326 of them the owner's (0x910090ea). One of the five has code, an EIP-7702 delegation. It can clear the delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x09e62eb7, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
