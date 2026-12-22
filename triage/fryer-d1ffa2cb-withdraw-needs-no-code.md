---
id: fryer-d1ffa2cb-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their USDT back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; 2 accounts with a deposit already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b"
  name: "Fryer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1260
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
  source: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  file: chfry-mainnet/Fryer.sol
  line: 2120
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  file: chfry-mainnet/Fryer.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  file: chfry-mainnet/Fryer.sol
  lines:
  - 1919
  - 1923
  has: noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  file: chfry-mainnet/Fryer.sol
  line: 1933
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x9f3f5dff80f25364e3b3e722dc6036285877a061'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e8'
  says: an account without code can call withdraw for 0.001 USDT
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x9f3f5dff80f25364e3b3e722dc6036285877a061'
  override:
    '0x9f3f5dff80f25364e3b3e722dc6036285877a061':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x61615d4da63854b9d4d4e651c92988651ae0a9ae'
  is: 4000000
  says: 0x61615d4d has 4 USDT in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x61615d4da63854b9d4d4e651c92988651ae0a9ae'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000000003d0900'
  from: '0x61615d4da63854b9d4d4e651c92988651ae0a9ae'
  reverts_with: Sorry we do not accept contract!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000000003d0900'
  from: '0x61615d4da63854b9d4d4e651c92988651ae0a9ae'
  override:
    '0x61615d4da63854b9d4d4e651c92988651ae0a9ae':
      code: 0x
  is: '0x00000000000000000000000000000000000000000000000000000000003d090000000000000000000000000000000000000000000000000000000000003d0900'
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b'
  is: 1261030442
  says: the contract holds 1,261.03 USDT
  for:
  - whose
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

This USDT vault keeps the USDT that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its USDT back. 2 accounts with a deposit already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0xd1ffa2cbae34ff85cefecdab0b33e7b1dc19024b#code) refuses any caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x61615d4da63854b9d4d4e651c92988651ae0a9ae) with 4 USDT in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. An implementation admin can change settings, but no function pays one account's deposit for it.

At the block, 14 accounts have a deposit, 1,260 USDT in all; 2 of them have code, EIP-7702 delegations, with 4.0001 USDT. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. repay and liquidate, which pay down a loan against the deposit, refuse an account with code too.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x9f3f5dff, which has no code, can call withdraw, and is refused once it has one byte of code. 0x61615d4d is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
