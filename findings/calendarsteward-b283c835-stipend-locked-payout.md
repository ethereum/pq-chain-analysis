---
id: calendarsteward-b283c835-stipend-locked-payout
format: 2
title: 'CalendarSteward pays a bought-out patron only by a send the buyer triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'A buyer takes a token out and the patron is paid by unchecked send; a coded patron loses price and deposit.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb283c835410dc2c8429fbb38a410ce021e263c78"
  name: "CalendarSteward"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb283c835410dc2c8429fbb38a410ce021e263c78#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x613ea163982868decef2d9c1a1cbe23e43186549"
value:
  usd: 8439
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay a bought-out patron by a claimable balance in a new deployment; a patron with costly receive code loses the sale.'
evidence_level: source
checks:
- id: buy
  source: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  file: contracts/CalendarSteward.sol
  line: 101
  has: 'function buyOrMint(address to, uint8 month, uint8 dayOfMonth, uint256 _newPrice, uint256 _deposit, string memory dayName) public payable  {'
  says: 'anyone may buy a calendar day out'
  for: [what, evidence-1, justification]
- id: zero
  source: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  file: contracts/CalendarSteward.sol
  lines: [389, 390]
  has: 'totalToPayBack = totalToPayBack.add(deposit[tokenPatron]);'
  says: 'the patron''s deposit is added to the payback and zeroed first'
  for: [what, justification]
- id: push
  source: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  file: contracts/CalendarSteward.sol
  line: 396
  has: 'bool transferSuccess = payableCurrentPatron.send(totalToPayBack);'
  says: 'the patron is paid by a send whose result is not used'
  for: [what, evidence-1, justification, action]
- id: patron
  source: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  file: contracts/CalendarSteward.sol
  line: 510
  has: 'currentPatron[tokenId] = _newOwner;'
  says: 'the buyer becomes the patron whatever the send did'
  for: [what, evidence-1]
- id: price
  call: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  fn: price(uint256)(uint256)
  args: [211]
  is: 5000000000000000000
  says: 'day 211 (November 2) is priced at 5 ETH'
  for: [evidence-2, notes]
- id: holder
  call: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  fn: currentPatron(uint256)(address)
  args: [211]
  is: '0x33ed481f752f05a292346c71e16afbb0fe548656'
  says: 'its patron is 0x33ed481f'
  for: [evidence-2, notes]
- id: owned
  call: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  fn: foreclosed(uint256)(bool)
  args: [211]
  is: false
  says: 'the token is not foreclosed, so it can be bought now'
  for: [evidence-2, notes]
- id: deposit
  call: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  fn: deposit(address)(uint256)
  args: ['0x33ed481f752f05a292346c71e16afbb0fe548656']
  is: 2508893734560502290
  says: 'the patron''s deposit is 2.50889 ETH'
  for: [evidence-2, whose, notes]
- id: patron-code
  code: '0x33ed481f752f05a292346c71e16afbb0fe548656'
  is: empty
  says: 'the patron''s account has no code at the block'
  for: [notes]
- id: benefactor
  call: '0xb283c835410dc2c8429fbb38a410ce021e263c78'
  fn: benefactorFunds(address)(uint256)
  args: ['0x613ea163982868decef2d9c1a1cbe23e43186549']
  is: 231760619003678318
  says: 'the benefactor''s collected patronage is 0.23176 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb283c835410dc2c8429fbb38a410ce021e263c78']
  is: 5627935530377980840
  says: 'the contract holds 5.62793553037798084 ETH'
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyOrMint/_buy pays the stored patron price and deposit by send in the buyer's transaction; no patron exit; day 211 live at 5 ETH; 0.23 ETH benefactor patronage makes whose mixed."
  claims: "8dca58d16559d737e7bd579a83ce95082243103cf644422d354f0e3e48b8a8c1"
related: []
---

## What happens

CalendarSteward sells calendar days under a Harberger rule: anyone may buy a day at its price, and the patron is paid price and deposit by send. If the patron's account has code that can't take the 2,300-gas stipend, the buyer still gets the day and the patron's ETH stays here.

## Evidence

- [buyOrMint](https://etherscan.io/address/0xb283c835410dc2c8429fbb38a410ce021e263c78#code) is public; on a buyout it pays the stored patron price plus deposit with a send whose result is not used, then hands the day to the buyer.
- [Day 211](https://etherscan.io/address/0xb283c835410dc2c8429fbb38a410ce021e263c78#code) is held at 5 ETH by a patron with a 2.51 ETH deposit and is not foreclosed, so a buyer can take it now.

## Reviewer notes

### Mechanism

buyOrMint (lines 101-115) is public and payable; for an existing day it calls _buy (lines 356-402), which takes the price, adds the patron's deposit when the day is its only token and zeroes it (lines 389-390), and pays the stored currentPatron with send (line 396), ignoring the result. transferAssetTokenTo then makes the buyer the patron (line 510). A send to an account whose code needs more than 2,300 gas fails, the buyer's transaction succeeds, and the patron's price and deposit stay in the contract with nothing recording them. The patron cannot refuse a buyout; it can only withdraw its deposit beforehand, and the sale price exists only in this push. At the block, day 211 is priced at 5 ETH, held by 0x33ed481f (no code) with a 2.5089 ETH deposit, not foreclosed; the contract holds 5.628 ETH: 0.23176 ETH is benefactorFunds, the benefactor's collected patronage (withdrawBenefactorFundsTo, line 449), and the rest patrons' deposits and sale prices, so whose is mixed.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Ruled out: an admin rescue: the admin can change the benefactor, the admin and the legacy token, not pay a patron.
- The benefactor's 0.23176 ETH is its own patronage, not a patron's deposit; the benefactor is also the admin.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
