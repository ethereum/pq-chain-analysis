---
id: goldfarmfaas-73b2b6f6-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their FEAST back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x73b2b6f6ca421353bf19560d29b218d57974a58b"
  name: "GoldFarmFaaS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x73b2b6f6ca421353bf19560d29b218d57974a58b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  source: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  file: GoldFarmFaaS.sol
  line: 693
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  file: GoldFarmFaaS.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  file: GoldFarmFaaS.sol
  line: 817
  has: function withdraw(uint256 amount) public updateReward(msg.sender)
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  file: GoldFarmFaaS.sol
  line: 822
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000b5d0da9d63307a0f06'
  from: '0x0df8c69e9390c865cf1378fa0702795087530b33'
  is: 0x
  says: an account without code can call withdraw for 3.354 trillion FEAST
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000b5d0da9d63307a0f06'
  from: '0x0df8c69e9390c865cf1378fa0702795087530b33'
  override:
    '0x0df8c69e9390c865cf1378fa0702795087530b33':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
  is: 566777612
  says: 0x132db823 has 0.566778 FEAST in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000021c8570c'
  from: '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
  reverts_with: Contracts are not allowed to interact with the farm
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000021c8570c'
  from: '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
  override:
    '0x132db8234171cc9d8a65853cf03d5c0f46c8867e':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xf2df8458130f00c94bcde2dd3f288cf608187f87'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73b2b6f6ca421353bf19560d29b218d57974a58b'
  is: 61993110892628913771150
  says: the contract holds 61.99 trillion FEAST
  for:
  - whose
  - notes
- id: head-code
  code: '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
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
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and exit, the delegated staker's refusal and the FEAST balance re-run at the block; no other function returns the stake."
  claims: "ad881a48034bd31ee9f286f21e72b628d9c8a95251fd862e40c84183953b8907"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "a1827854a980dc564846bd8202e107445857292d7a74939f977ed363d0f23952"
related: []
---

## What happens

This FEAST farm keeps the FEAST that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its FEAST back. Some accounts with a stake already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x73b2b6f6ca421353bf19560d29b218d57974a58b#code) refuses a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x132db8234171cc9d8a65853cf03d5c0f46c8867e) with 0.566778 FEAST in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can take tokens out with emergencySaveLostTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 154 accounts have a stake, 59.04 trillion FEAST in all; 6 of them have code, all of it EIP-7702 delegations, with 1.52688 FEAST. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 6 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x0df8c69e, which has no code, can call withdraw, and is refused once it has one byte of code. 0x132db823 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 154 accounts; at 26,699,774, 6 have EIP-7702 delegations: 0x75d076f0a9d560654fcadcf6a78c212c38e60bf5, 0xbadd8aae03978b6d4771382bea523296fa72cc16, 0x483ca9370064ba03200fade3b37603eb8cf464c6, 0xcc739acdaca742ba8f1a67fcae2aa528137e1662, 0xdc4fd106500e9c2f2e6c56c0d1c61d0c31c3dbfa, 0x132db8234171cc9d8a65853cf03d5c0f46c8867e.
