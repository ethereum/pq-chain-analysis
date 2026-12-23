---
id: transmutereth-45f81ef5-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their alETH back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b"
  name: "TransmuterEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2227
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
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: contracts/TransmuterEth.sol
  line: 228
  has: require(!address(msg.sender).isContract() && msg.sender == tx.origin, "no contract calls");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: contracts/TransmuterEth.sol
  lines:
  - 346
  - 346
  has: noContractAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-exit
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: contracts/TransmuterEth.sol
  lines:
  - 478
  - 478
  has: noContractAllowed
  says: exit carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: contracts/TransmuterEth.sol
  line: 352
  has: IERC20Burnable(alToken).safeTransfer(sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  data: '0x2e17de780000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x6c10bfcd97611c671a23752e8e48bf5af26049c3'
  is: 0x
  says: an account without code can call unstake for 1 alETH
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  data: '0x2e17de780000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x6c10bfcd97611c671a23752e8e48bf5af26049c3'
  override:
    '0x6c10bfcd97611c671a23752e8e48bf5af26049c3':
      code: '0x00'
  reverts_with: no contract calls
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x0100546f2cd4c9d97f798ffc9755e47865ff7ee6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  is: 1484956078260228809
  says: the contract holds 1.48496 alETH
  for:
  - whose
  - notes
  - evidence-2
- id: total
  call: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  fn: 'totalSupplyAltokens()(uint256)'
  is: 1484956078260228809
  says: 'the pool records 1.48496 alETH staked in all'
  for:
  - notes
  - whose
- id: their-code
  code: '0x6c10bfcd97611c671a23752e8e48bf5af26049c3'
  is: empty
  says: 'the staker named in Evidence has no code at the block'
  for:
  - notes
  - evidence-2
- id: claim
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: 'contracts/TransmuterEth.sol'
  line: 326
  has: 'function claim(bool asEth) public nonReentrant() noContractAllowed() {'
  says: 'claim carries the same check'
  for:
  - notes
- id: force-source
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: 'contracts/TransmuterEth.sol'
  line: 422
  has: 'function forceTransmute(address toTransmute)'
  says: 'forceTransmute pays an overfilled account its deposit in ETH'
  for:
  - notes
- id: force
  call: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  data: '0xbff170b90000000000000000000000006c10bfcd97611c671a23752e8e48bf5af26049c3'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  is: '0x'
  says: 'a no-code caller can forceTransmute the staker named in Evidence'
  for:
  - notes
- id: force-code
  call: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  data: '0xbff170b90000000000000000000000006c10bfcd97611c671a23752e8e48bf5af26049c3'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  override:
    '0x6c10bfcd97611c671a23752e8e48bf5af26049c3':
      code: '0x00'
  is: '0x'
  says: 'the same call succeeds when the staker''s account has one byte of code'
  for:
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

This Transmuter keeps the alETH that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its alETH back.

## Evidence

- [unstake and exit](https://etherscan.io/address/0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b#code) refuse a caller that has code. forceTransmute can pay an overfilled staker its deposit in ETH.
- [The contract](https://etherscan.io/address/0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b#code) holds 1.48496 alETH. 0x6c10bfcd can take out 1 alETH today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and exit carry a check that reads the caller's code size, and pay only the caller. claim, which pays out what a stake has been exchanged into, carries the check too. No admin function pays one account's stake for it. forceTransmute(toTransmute) has the same check on its caller and pays the stake to toTransmute: it succeeds for all nine stakers at the block, paying the deposited amount in WETH/ETH to the staker and the excess yield to the caller.

At the block, 9 accounts have a stake, 1.48496 alETH in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x6c10bfcd, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### Questions

- Is this entry affected? forceTransmute pays each of the nine stakers its deposited alETH as WETH and ETH when its pending yield exceeds the stake, and succeeds even when the staker's account has code; all nine are overfilled at the block. If that reaches the same balance, the entry is not affected.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
