---
id: transmuterb-ee69bd81-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their alUSD back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xee69bd81bd056339368c97c4b2837b4dc4b796e7"
  name: "TransmuterB"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee69bd81bd056339368c97c4b2837b4dc4b796e7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 5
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
  source: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  file: contracts/TransmuterB.sol
  line: 241
  has: require(!address(msg.sender).isContract() && msg.sender == tx.origin, "no contract calls");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  file: contracts/TransmuterB.sol
  lines:
  - 365
  - 367
  has: noContractAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-exit
  source: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  file: contracts/TransmuterB.sol
  lines:
  - 505
  - 505
  has: noContractAllowed
  says: exit carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  file: contracts/TransmuterB.sol
  line: 375
  has: IERC20Burnable(alToken).safeTransfer(sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: their-stake
  call: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  fn: depositedAlTokens(address)(uint256)
  args:
  - '0x3b15cec2d922ab0ef74688bcc1056461049f89cb'
  is: 4966099164957869761
  says: 0x3b15cec2 has 4.9661 alUSD in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x3b15cec2d922ab0ef74688bcc1056461049f89cb'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  data: '0x2e17de7800000000000000000000000000000000000000000000000044eb20e106ad86c1'
  from: '0x3b15cec2d922ab0ef74688bcc1056461049f89cb'
  reverts_with: no contract calls
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  data: '0x2e17de7800000000000000000000000000000000000000000000000044eb20e106ad86c1'
  from: '0x3b15cec2d922ab0ef74688bcc1056461049f89cb'
  override:
    '0x3b15cec2d922ab0ef74688bcc1056461049f89cb':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xbc6da0fe9ad5f3b0d58160288917aa56653660e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  is: 4966099164957869761
  says: the contract holds 4.9661 alUSD
  for:
  - whose
  - notes
- id: total
  call: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  fn: 'totalSupplyAltokens()(uint256)'
  is: 4966099164957869761
  says: 'the pool records 4.9661 alUSD staked in all'
  for:
  - notes
  - whose
- id: claim
  source: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  file: 'contracts/TransmuterB.sol'
  lines:
  - 347
  - 349
  has: 'noContractAllowed()'
  says: 'claim carries the same check'
  for:
  - notes
- id: force-source
  source: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  file: 'contracts/TransmuterB.sol'
  line: 451
  has: 'function forceTransmute(address toTransmute)'
  says: 'forceTransmute pays an overfilled account its deposit in DAI'
  for:
  - notes
- id: force
  call: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  data: '0xbff170b90000000000000000000000003b15cec2d922ab0ef74688bcc1056461049f89cb'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  is: '0x'
  says: 'a no-code caller can forceTransmute the sole staker'
  for:
  - notes
- id: force-code
  call: '0xee69bd81bd056339368c97c4b2837b4dc4b796e7'
  data: '0xbff170b90000000000000000000000003b15cec2d922ab0ef74688bcc1056461049f89cb'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  override:
    '0x3b15cec2d922ab0ef74688bcc1056461049f89cb':
      code: '0x00'
  is: '0x'
  says: 'the same call succeeds when the staker''s account has one byte of code'
  for:
  - notes

- id: head-code
  code: '0x3b15cec2d922ab0ef74688bcc1056461049f89cb'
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
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "ad4724aefa23cb5d448fbf9530d905abcb7ceeb27ffd348529afd88467001322"
related: []
---

## What happens

This Transmuter keeps the alUSD that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its alUSD back. One account with a stake already has code.

## Evidence

- [unstake and exit](https://etherscan.io/address/0xee69bd81bd056339368c97c4b2837b4dc4b796e7#code) refuse a caller that has code. forceTransmute can pay an overfilled staker its deposit in DAI.
- [An account](https://etherscan.io/address/0x3b15cec2d922ab0ef74688bcc1056461049f89cb) with 4.9661 alUSD in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

unstake and exit carry a check that reads the caller's code size, and pay only the caller. claim, which pays out what a stake has been exchanged into, carries the check too. No admin function pays one account's stake for it. forceTransmute(toTransmute) has the same check on its caller and pays the stake to toTransmute: it succeeds for the sole staker at the block, paying the deposited amount in DAI to the staker and the excess yield to the caller.

At the block, 1 account has a stake, 4.9661 alUSD in all; 1 of them has code, all of it EIP-7702 delegations, with 4.9661 alUSD. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: unstake goes through once the account's delegation is cleared. 0x3b15cec2 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### Questions

- Is this entry affected? forceTransmute pays the sole staker its 4.9661 alUSD as 4.9661 DAI when its pending yield exceeds the stake, and succeeds even when the staker's account has code. If that reaches the same balance, the entry is not affected.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
