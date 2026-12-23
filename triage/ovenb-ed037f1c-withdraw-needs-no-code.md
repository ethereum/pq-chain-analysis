---
id: ovenb-ed037f1c-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their fUSD back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xed037f1c609a7ba4bd12ef317ce599923203c0e9"
  name: "OvenB"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xed037f1c609a7ba4bd12ef317ce599923203c0e9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3045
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
  source: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  file: contracts/OvenB.sol
  line: 158
  has: require(!address(msg.sender).isContract() && msg.sender == tx.origin, 'no contract calls');
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  file: contracts/OvenB.sol
  lines:
  - 276
  - 276
  has: noContractAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-exit
  source: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  file: contracts/OvenB.sol
  lines:
  - 422
  - 422
  has: noContractAllowed
  says: exit carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  file: contracts/OvenB.sol
  line: 287
  has: IERC20Burnable(friesToken).safeTransfer(sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  data: '0x2e17de780000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x7b933624adb126ce3b0526f29b7d64f1e872d6a1'
  is: 0x
  says: an account without code can call unstake for 1 fUSD
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  data: '0x2e17de780000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x7b933624adb126ce3b0526f29b7d64f1e872d6a1'
  override:
    '0x7b933624adb126ce3b0526f29b7d64f1e872d6a1':
      code: '0x00'
  reverts_with: no contract calls
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x42ef9077d8e79689799673ae588e046f8832cb95'
  fn: balanceOf(address)(uint256)
  args:
  - '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  is: 1000000000000000000
  says: the contract holds 1 fUSD
  for:
  - whose
  - notes
  - evidence-2
- id: total
  call: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  fn: 'totalSupplyFriesTokens()(uint256)'
  is: 1000000000000000000
  says: 'the pool records 1 fUSD staked in all'
  for:
  - notes
  - whose
- id: their-code
  code: '0x7b933624adb126ce3b0526f29b7d64f1e872d6a1'
  is: empty
  says: 'the sole staker has no code at the block'
  for:
  - notes
  - evidence-2
- id: claim
  source: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  file: 'contracts/OvenB.sol'
  line: 261
  has: 'function claim() public noContractAllowed {'
  says: 'claim carries the same check'
  for:
  - notes
- id: force-source
  source: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  file: 'contracts/OvenB.sol'
  line: 365
  has: 'function forceExchange(address toTransmute)'
  says: 'forceExchange pays an overfilled account its deposit in the base token'
  for:
  - notes
- id: force
  call: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  data: '0x6ba478d20000000000000000000000007b933624adb126ce3b0526f29b7d64f1e872d6a1'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  is: '0x'
  says: 'a no-code caller can forceExchange the sole staker'
  for:
  - notes
- id: force-code
  call: '0xed037f1c609a7ba4bd12ef317ce599923203c0e9'
  data: '0x6ba478d20000000000000000000000007b933624adb126ce3b0526f29b7d64f1e872d6a1'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  override:
    '0x7b933624adb126ce3b0526f29b7d64f1e872d6a1':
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

This Oven keeps the fUSD that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its fUSD back.

## Evidence

- [unstake and exit](https://etherscan.io/address/0xed037f1c609a7ba4bd12ef317ce599923203c0e9#code) refuse a caller that has code. forceExchange can pay an overfilled staker its deposit in the base token.
- [The contract](https://etherscan.io/address/0xed037f1c609a7ba4bd12ef317ce599923203c0e9#code) holds 1 fUSD. 0x7b933624 can take out 1 fUSD today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and exit carry a check that reads the caller's code size, and pay only the caller. claim, which pays out what a stake has been exchanged into, carries the check too. No admin function pays one account's stake for it. forceExchange(toTransmute) has the same check on its caller and pays the stake to toTransmute: it succeeds for the sole staker at the block, paying the deposited amount in USDC to the staker and the excess yield to the caller.

At the block, 1 account has a stake, 1 fUSD in all; it has no code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x7b933624, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### Questions

- Is this entry affected? forceExchange pays the sole staker its 1 fUSD stake as 1 USDC when its pending yield exceeds the stake, and succeeds even when the staker's account has code. If that reaches the same balance, the entry is not affected.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
