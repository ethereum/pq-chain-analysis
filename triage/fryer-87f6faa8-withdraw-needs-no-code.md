---
id: fryer-87f6faa8-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their DAI back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x87f6faa87358b628498e8dcd4e30b0378feafd07"
  name: "Fryer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x87f6faa87358b628498e8dcd4e30b0378feafd07#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1016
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
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: chfry-mainnet/Fryer.sol
  line: 2119
  has: '!address(msg.sender).isContract() && msg.sender == tx.origin,'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: chfry-mainnet/Fryer.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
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
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: chfry-mainnet/Fryer.sol
  line: 1933
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000138400eca364a0000'
  from: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  is: '0x00000000000000000000000000000000000000000000000138400eca364a000000000000000000000000000000000000000000000000000138400eca364a0000'
  says: an account without code can call withdraw for 22.5 DAI
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000138400eca364a0000'
  from: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  override:
    '0x2380cf674acefbc515891f1e47339f4179dcd163':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Fryer keeps the DAI that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DAI back.

## Evidence

- [withdraw](https://etherscan.io/address/0x87f6faa87358b628498e8dcd4e30b0378feafd07#code) refuses any caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x87f6faa87358b628498e8dcd4e30b0378feafd07#code) lets 0x2380cf67 take out 22.5 DAI today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. Governance can change settings, but no function pays one account's deposit for it.

At the block, 7 accounts have a deposit, 1,015.98 DAI in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. repay and liquidate, which pay down a loan against the deposit, refuse an account with code too.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2380cf67, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### Questions

- Is the contract upgradeable? The scaffold left it open because a DELEGATECALL byte (0xf4) appears at offset 16,287. It sits inside the compiler metadata, which starts at offset 16,274 and is never executed, so the answer looks like no.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
