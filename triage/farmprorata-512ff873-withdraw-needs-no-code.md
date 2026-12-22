---
id: farmprorata-512ff873-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 2 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x512ff8739d39e55d75d80046921e7de20c3e9bff"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x512ff8739d39e55d75d80046921e7de20c3e9bff#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 1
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
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  lines:
  - 941
  - 941
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  lines:
  - 960
  - 960
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000022c22237d3985ad14'
  from: '0x2a3dde331267856a917ff27483af5128aa1360de'
  is: 0x
  says: an account without code can call withdraw for 40.0736 LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000022c22237d3985ad14'
  from: '0x2a3dde331267856a917ff27483af5128aa1360de'
  override:
    '0x2a3dde331267856a917ff27483af5128aa1360de':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  is: 2998411010769592406
  says: 0x2b91ea7b has 2.99841 LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000299c7eed938aa056'
  from: '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: held
  call: '0xba7872534a6c9097d805d8bee97e030f4e372e54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  is: 532194557928831997154
  says: the contract holds 532.195 LP tokens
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

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back. 2 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x512ff8739d39e55d75d80046921e7de20c3e9bff#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941) with 2.99841 LP tokens in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 46 accounts have a stake, 532.195 LP tokens in all; 2 of them have code, all of it EIP-7702 delegations, with 5.8127 LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2a3dde33, which has no code, can call withdraw, and is refused once it has one byte of code. 0x2b91ea7b is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
