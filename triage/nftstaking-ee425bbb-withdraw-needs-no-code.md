---
id: nftstaking-ee425bbb-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their CAWS NFTs back'
status: candidate
severity: INFORMATIONAL
justification: 'The calls that return a staked NFT refuse an account with code; 8 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a"
  name: "NftStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 3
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
  source: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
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
  source: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  file: NftStaking.sol
  line: 1228
  has: return account.code.length > 0;
  says: isContract reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  file: NftStaking.sol
  line: 1588
  has: function withdraw(uint256[] calldata tokenIds)
  says: withdraw, whose modifiers include noContractsAllowed
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  file: NftStaking.sol
  line: 1612
  has: function emergencyWithdraw(uint256[] calldata tokenIds) external noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: plain
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000943'
  from: '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d'
  is: 0x
  says: a staker without code can take a token back
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000943'
  from: '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d'
  override:
    '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  is: delegation
  says: a staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  fn: depositsOf(address)(uint256[])
  args:
  - '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  is:
  - 1962
  - 1570
  - 1363
  - 1387
  - 1388
  - 57
  - 4885
  - 4886
  - 4887
  - 4888
  - 4889
  - 6534
  - 7841
  - 7840
  - 7839
  - 7922
  - 8067
  - 8068
  - 8975
  - 8974
  - 4260
  - 9817
  - 9820
  - 9866
  - 9867
  - 9920
  - 9921
  - 684
  - 1399
  says: 0x07ebeb41 has 29 tokens staked
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0xd1941b060000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000007aa'
  from: '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  reverts_with: No Contracts Allowed!
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0xd1941b060000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000007aa'
  from: '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  override:
    '0x07ebeb4187493edbf794ea1816d14765cdc318e8':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xd06cf9e1189feab09c844c597abc3767bc12608c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  is: 233
  says: the contract holds 233 CAWS tokens
  for:
  - whose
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

This pool keeps CAWS NFTs that users stake and gives them back only to the staker itself. The calls that do so refuse an account that has code. A staker whose account moves to code can no longer get its NFTs back. 8 stakers' accounts already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a#code) refuse any caller that has code. No other function returns a staked NFT.
- [A staker](https://etherscan.io/address/0x07ebeb4187493edbf794ea1816d14765cdc318e8) with 29 NFTs in the pool already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry noContractsAllowed, which reads the caller's code size, and pay only the caller. The owner has no function that moves a staked NFT.

At the block, 101 accounts have 225 NFTs staked, and 8 of those accounts have code, with 40 NFTs. The pool holds 233. withdraw fails for everyone tried, because it also pays rewards; emergencyWithdraw, which gives them up, still works. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x03ee3efc, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code. 0x07ebeb41 is refused as it is.
- Every account that ever sent the contract a transaction was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
