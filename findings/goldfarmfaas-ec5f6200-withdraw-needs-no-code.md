---
id: goldfarmfaas-ec5f6200-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their FEAST back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xec5f62003080808fdf5e91149aa36828a0aaa9b7"
  name: "GoldFarmFaaS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec5f62003080808fdf5e91149aa36828a0aaa9b7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4c9bc793716e8dc05d1f48d8ca8f84318ec3043c"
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
  source: '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  file: GoldFarmFaaS.sol
  line: 692
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  file: GoldFarmFaaS.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  file: GoldFarmFaaS.sol
  line: 816
  has: function withdraw(uint256 amount) public updateReward(msg.sender)
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  file: GoldFarmFaaS.sol
  line: 821
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000008f051f17564f65c3'
  from: '0xe3980fc8220fa08a7c2e4ba1951ac6fd647353dd'
  is: 0x
  says: an account without code can call withdraw for 10,305,677,507.4 FEAST
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000008f051f17564f65c3'
  from: '0xe3980fc8220fa08a7c2e4ba1951ac6fd647353dd'
  override:
    '0xe3980fc8220fa08a7c2e4ba1951ac6fd647353dd':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xf2df8458130f00c94bcde2dd3f288cf608187f87'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  is: 336059988193275652600
  says: the contract holds 336,059,988,193.28 FEAST
  for:
  - whose
  - notes
  - evidence-2
- id: holder-1
  code: '0x64addb9c7af295f6f736c52c2daa0bc9913efb30'
  is: empty
  says: one of the three stakers has no code
  for:
  - notes
- id: holder-2
  code: '0x80227ce226a7bac9f57977818b256558e0a94659'
  is: empty
  says: one of the three stakers has no code
  for:
  - notes
- id: holder-3
  code: '0xe3980fc8220fa08a7c2e4ba1951ac6fd647353dd'
  is: empty
  says: one of the three stakers has no code
  for:
  - notes
- id: owner-rescue
  source: '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  file: GoldFarmFaaS.sol
  line: 709
  has: function recoverLostTokensAfterFarmExpired(IERC20 _token, uint256 amount) external onlyOwner {
  says: the owner can move tokens out with recoverLostTokensAfterFarmExpired
  for:
  - notes
- id: rescue-time
  source: '0xec5f62003080808fdf5e91149aa36828a0aaa9b7'
  file: GoldFarmFaaS.sol
  line: 711
  has: require(duration < block.timestamp, "Cannot use if farm is live");
  says: the owner's rescue waits until the farm's duration has passed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, the owner's timed rescue, the 336,059,988,193.28 FEAST held and the three holders' code re-run at the block; no other exit pays the stake."
  claims: "0448eb55459a9cd9bd9c3cdd8efa496d0abd1631479295467ef4b3c4cc45de85"
related: []
---

## What happens

This FEAST farm keeps the FEAST that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its FEAST back.

## Evidence

- [withdraw](https://etherscan.io/address/0xec5f62003080808fdf5e91149aa36828a0aaa9b7#code) refuses any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xec5f62003080808fdf5e91149aa36828a0aaa9b7#code) holds 336,059,988,193.28 FEAST. 0xe3980fc8 can take out 10,305,677,507.4 FEAST today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can take tokens out with recoverLostTokensAfterFarmExpired, so it could repay a refused user by hand; nothing obliges it to.

At the block, 3 accounts have a stake, 10,305,697,207.08 FEAST in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe3980fc8, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
