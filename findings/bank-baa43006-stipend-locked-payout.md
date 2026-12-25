---
id: bank-baa43006-stipend-locked-payout
format: 2
title: 'Bank''s closing call wipes a depositor whose account refuses its payment'
status: confirmed
severity: INFORMATIONAL
justification: 'The manager''s call returns most deposits by unchecked send and clears them; a coded depositor loses its deposit.'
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
  copies: 2
  family: '0x61ce5a271ed060b0ac8e965a20b1a9961913e82c49f1508e1c74e58dd396ba74'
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
action: 'Depositors should withdraw before their account takes code that can''t take 2,300 gas; after decay nothing is owed to a depositor it reached.'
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
- id: loop
  source: '0xbaa43006db572fbe2d49439ee32f72723b3d0e88'
  file: Bank.sol
  line: 85
  has: 'for (uint i = 0; i < numDeposits; ++i) {'
  says: 'decay goes through slots 0 to numDeposits - 1, so it skips the latest depositor, stored at numDeposits'
  for: [what, evidence-1, notes]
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
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73baa43006db572fbe2d49439ee32f72723b3d0e883f736f3eb623960f61833cb42ec81455cf99fe76f7a83f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '1 other address has this contract''s code hash'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: decay is manager-only and pays by unchecked send (86), clearing records; its loop starts at slot 0 (85) so the latest depositor is skipped, as reworded; dormant"
  claims: "b701433df2ac8a33c34f202c1c4c55c9c0544262a78b6b0f2fa97d4dec4f728c"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0x6f3eb623 have the parent's code hash at block 26,660,000 (other-copies); decay, manager and balance checks still pass."
  claims: "658eab2a39187fdeba8b27b99f99872e3441e6a57e8710335a4a3c7d0e11c6bd"
related: []
---

## What happens

Bank is a 2016 savings game. Its manager can close it with decay, which sends every depositor but the latest its balance with send and clears their balances. If a depositor's account has code that can't take the 2,300-gas stipend, the send fails unnoticed, its record is cleared, and the ETH stays.

## Evidence

- [decay](https://etherscan.io/address/0xbaa43006db572fbe2d49439ee32f72723b3d0e88#code) is for the manager alone; it sends each stored depositor but the latest its balance and clears the record without checking the result.
- [The contract](https://etherscan.io/address/0xbaa43006db572fbe2d49439ee32f72723b3d0e88#code) holds 0.0002 ETH. A depositor can take its money out itself with withdraw while its record exists.

## Reviewer notes

### Mechanism

deposit stores msg.sender (line 60). decay, only for the manager and only 90 seconds after the last deposit, goes through depositor slots 0 to numDeposits - 1 (line 85), sends each its balance (line 86) and sets balance and profit to 0. A failed send is not noticed. Depositors are stored from slot 1 (line 60), so the latest depositor is skipped and keeps its record.

A depositor's own path, withdraw, pays its caller by send and keeps the record if that fails, so it works as long as the account's code takes a 2,300-gas transfer once warm. The manager can run decay first.

At the block: balance 0.0002 ETH. Dormant: the manager has to act.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code (`other-copies`).
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: a claim after decay: none for a depositor decay reaches; its record is cleared.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: reworded: decay's loop runs from slot 0 (line 85) but depositors are stored from slot 1 (line 60), so it skips the latest depositor, whose record stays.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-23: #4478: `copies` is 2: 0x6f3eb623 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
