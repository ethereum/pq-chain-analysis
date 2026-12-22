---
id: bank-baa43006-stipend-locked-payout
format: 2
title: 'Bank''s closing call wipes a depositor whose account refuses its payment'
status: candidate
severity: INFORMATIONAL
justification: 'The manager''s call returns deposits by unchecked send and clears every balance; a coded depositor loses its deposit.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbaa43006db572fbe2d49439ee32f72723b3d0e88"
  name: "Bank"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbaa43006db572fbe2d49439ee32f72723b3d0e88#code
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
action: 'Depositors should withdraw before their account takes code that can''t take 2,300 gas; after decay nothing is owed.'
evidence_level: source
checks:
- id: record
  source: '0xbaa43006db572fbe2d49439ee32f72723b3d0e88'
  file: Bank.sol
  line: 60
  has: 'depositors[numDeposits] = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xbaa43006db572fbe2d49439ee32f72723b3d0e88'
  file: Bank.sol
  line: 86
  has: 'depositors[i].send(balances[depositors[i]]);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: manager
  call: '0xbaa43006db572fbe2d49439ee32f72723b3d0e88'
  fn: manager()(address)
  is: '0xee291517c6290faf94dee71647c27b9737b2a2d2'
  says: 'the manager''s address'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbaa43006db572fbe2d49439ee32f72723b3d0e88']
  is: 180000000000001
  says: 'the contract holds 0.0002 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Bank is a 2016 savings game. Its manager can close it with decay, which sends every depositor its balance with send and then clears all balances. If a depositor's account has code that can't take the 2,300-gas stipend, the send fails unnoticed, its record is cleared, and the ETH stays.

## Evidence

- [decay](https://etherscan.io/address/0xbaa43006db572fbe2d49439ee32f72723b3d0e88#code) is for the manager alone; it sends each stored depositor its balance and clears the record without checking the result.
- [The contract](https://etherscan.io/address/0xbaa43006db572fbe2d49439ee32f72723b3d0e88#code) holds 0.0002 ETH. A depositor can take its money out itself with withdraw while its record exists.

## Reviewer notes

### Mechanism

deposit stores msg.sender (line 60). decay, only for the manager and only 90 seconds after the last deposit, goes through the depositors, sends each its balance (line 86) and sets balance and profit to 0. A failed send is not noticed.

A depositor's own path, withdraw, pays its caller by send and keeps the record if that fails, so it works as long as the account's code takes a 2,300-gas transfer once warm. The manager can run decay first.

At the block: balance 0.0002 ETH. Dormant: the manager has to act.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: a claim after decay: none, the record is cleared.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
