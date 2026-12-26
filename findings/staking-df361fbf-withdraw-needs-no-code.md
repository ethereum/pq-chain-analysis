---
id: staking-df361fbf-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their BONES back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdf361fbfd69d63248795febb6b7075179e0c40c1"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf361fbfd69d63248795febb6b7075179e0c40c1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe31ec0a607cc2c6a85f9fa9d60455c3cc363413c"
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
  source: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  file: Staking.sol
  line: 527
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  file: Staking.sol
  line: 535
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  file: Staking.sol
  lines:
  - 672
  - 674
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  file: Staking.sol
  lines:
  - 696
  - 698
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  file: Staking.sol
  line: 683
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000009ed186fa62fe915c0000'
  from: '0x70dcec5c174d8d6b25ca7d2902381eab70e82cf7'
  is: 0x
  says: an account without code can call withdraw for 749,999 BONES
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000009ed186fa62fe915c0000'
  from: '0x70dcec5c174d8d6b25ca7d2902381eab70e82cf7'
  override:
    '0x70dcec5c174d8d6b25ca7d2902381eab70e82cf7':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  is: 1000000000000000000
  says: 0x3be2a072 has 1 BONES in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  override:
    '0x3be2a0727eb9dc377b62e5853f60d952667a1fea':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xe7c8537f92b4feefdc19bd6b4023dfe79400cb30'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  is: 1537562215347154305314904
  says: the contract holds 1,537,562.22 BONES
  for:
  - whose
  - notes
- id: total
  call: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  fn: 'totalSupply()(uint256)'
  is: 1250034000000000060000000
  says: 'the pool records 1,250,034 BONES staked in all'
  for:
  - notes
  - whose
- id: owner-take
  source: '0xdf361fbfd69d63248795febb6b7075179e0c40c1'
  file: 'Staking.sol'
  line: 779
  has: 'require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");'
  says: 'the owner can take tokens out after the reward period'
  for:
  - notes

- id: head-code
  code: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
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
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry notContract reading extcodesize(msg.sender), pay only msg.sender, and revert with 'contract not allowed' once the caller has code. The pool holds 1,537,562.22 BONES and records 1,250,034 staked; staker 0x3be2a072 holds 1 BONES with an EIP-7702 delegation, its withdrawal is refused today and passes once the delegation is cleared; the owner's removeTokens is locked until two hours after the reward period. No other card covers this address."
  claims: "a4ffc6f99ccd073e55794815c900b1a720f5ca9cbfb013bee3e1dcdb5976a2eb"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "4196008a018dd33cbe9b545dad4187fb396e6d328aa5f42bd644093bf4fb16b5"
related: []
---

## What happens

This BONES staking pool keeps the BONES that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its BONES back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xdf361fbfd69d63248795febb6b7075179e0c40c1#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x3be2a0727eb9dc377b62e5853f60d952667a1fea) with 1 BONES in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with removeTokens two hours after the reward period, so it could repay a refused user by hand; nothing obliges it to.

At the block, 39 accounts have a stake, 1,250,034 BONES in all; 1 of them has code, all of it EIP-7702 delegations, with 1 BONES. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x70dcec5c, which has no code, can call withdraw, and is refused once it has one byte of code. 0x3be2a072 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 39 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x3be2a0727eb9dc377b62e5853f60d952667a1fea.
