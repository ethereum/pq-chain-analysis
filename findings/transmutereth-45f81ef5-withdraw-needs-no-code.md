---
id: transmutereth-45f81ef5-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their alETH back'
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a staker's account takes code: its own calls are refused, and a forced payout has only 2,300 gas."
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
- id: exit-transmute
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: contracts/TransmuterEth.sol
  line: 380
  has: 'function transmute() public noContractAllowed()'
  says: transmute carries that check
  for:
  - evidence-1
  - notes
- id: force-pay
  source: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  file: contracts/TransmuterEth.sol
  line: 470
  has: 'payable(toTransmute).transfer(value);'
  says: forceTransmute pays the staker in ETH with transfer, which carries 2,300 gas
  for:
  - what
  - evidence-1
  - justification
- id: force-sstore
  call: '0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b'
  data: '0xbff170b90000000000000000000000006c10bfcd97611c671a23752e8e48bf5af26049c3'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  override:
    '0x6c10bfcd97611c671a23752e8e48bf5af26049c3':
      code: '0x600060005500'
  reverts: true
  says: forceTransmute reverts once the staker's code writes storage, over the 2,300-gas stipend
  for:
  - what
  - evidence-1
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unstake, exit, claim and transmute refuse a caller with code and pay only the caller. forceTransmute, which any plain account can call, pays an overfilled staker its deposit in ETH, but with transfer: it passes with one byte of code at the staker and reverts once that code writes storage. So a staker whose account takes code that needs more than 2,300 gas to receive ETH has no way out, as in the confirmed twin transmutereth-8d513e65."
  claims: "3b2a0c13e622d3c2f1d09da6cf6b3f0b91790b0c07b73090c6a258da5e2a4630"
related: []
---

## What happens

This Transmuter keeps the alETH that users put in and returns it only to the account itself, in calls that refuse an
account with code. Any plain account can force an overfilled staker's payout in ETH, but the 2,300-gas transfer fails
if the staker's code needs more gas.

## Evidence

- [unstake, exit, claim and transmute](https://etherscan.io/address/0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b#code) refuse a caller that has code. forceTransmute pays an overfilled staker in ETH with a 2,300-gas transfer.
- [The contract](https://etherscan.io/address/0x45f81ef5f2ae78f49851f7a62e4061ff54ff674b#code) holds 1.48496 alETH. 0x6c10bfcd can take out 1 alETH today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and exit carry a check that reads the caller's code size, and pay only the caller. claim, which pays out what a stake has been exchanged into, carries the check too. No admin function pays one account's stake for it. forceTransmute(toTransmute) has the same check on its caller and pays the stake to toTransmute: it succeeds for all nine stakers at the block, paying the deposited amount in ETH to the staker and the excess yield to the caller. The transfer carries 2,300 gas: it passes with one byte of code at the staker and reverts once the staker's code writes storage.

At the block, 9 accounts have a stake, 1.48496 alETH in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x6c10bfcd, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #4660: confirmed, with the wording of its twin transmutereth-8d513e65; a second reader showed that the forced payout fails for code that needs more than the stipend (#4997).
- 2026-12-24: #5097: at 26,690,000, 9 accounts; none has code at 26,699,774.
