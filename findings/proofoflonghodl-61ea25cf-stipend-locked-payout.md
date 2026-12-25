---
id: proofoflonghodl-61ea25cf-stipend-locked-payout
format: 2
title: 'ProofOfLongHodl pays lottery prizes only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner awards a round, by transfer; a coded winner makes the award revert and stops the lottery.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x61ea25cfd1509888211f9e58e82edde74acc59b1"
  name: "ProofOfLongHodl"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x61ea25cfd1509888211f9e58e82edde74acc59b1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 963
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0x61ea25cfd1509888211f9e58e82edde74acc59b1'
  file: ProofOfLongHodl.sol
  line: 70
  has: 'dailyLotteryPlayers[dailyLotteryRound].push(msg.sender); // Add user to lottery round'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x61ea25cfd1509888211f9e58e82edde74acc59b1'
  file: ProofOfLongHodl.sol
  line: 313
  has: 'player.transfer(dailyPool);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: owner
  storage: '0x61ea25cfd1509888211f9e58e82edde74acc59b1'
  slot: '0x0'
  is: '0x000000000000000000000000cf5e795078346e0ef02e93b38df74bf0c08c4476'
  says: 'the owner is 0xcf5e7950'
  for: [justification, evidence-1, evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x61ea25cfd1509888211f9e58e82edde74acc59b1']
  is: 642523329747805121
  says: 'the contract holds 0.6425 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: awards are onlyOwner and pay the drawn holder by transfer (313); the drawn ticket stays until paid; no owner withdrawal of the pots"
  claims: "9e493e09fcf120d6c658c2a885e341e7d8e1c287a45cd839fbe4fbfe525783a3"
related: []
---

## What happens

ProofOfLongHodl runs a daily and a weekly lottery beside its token. Only its owner can draw a ticket and pay the pot to the winner, with transfer. If the winner's account has code that can't take the 2,300-gas stipend, the award reverts, and the round can't be drawn again.

## Evidence

- [awardDailyLottery and awardWeeklyLottery](https://etherscan.io/address/0x61ea25cfd1509888211f9e58e82edde74acc59b1#code) are for the owner alone and pay the stored winner with transfer.
- [The contract](https://etherscan.io/address/0x61ea25cfd1509888211f9e58e82edde74acc59b1#code) holds 0.6425 ETH, part of it lottery pots. Its owner, 0xcf5e7950, has no function that withdraws them.

## Reviewer notes

### Mechanism

Buyers of tickets are stored with their ticket numbers (line 70). drawDailyWinner picks a ticket once; awardDailyLottery finds its holder and sends it the pot, up to a daily limit (line 313); the weekly pot works the same way. The drawn ticket stays set until the award succeeds, so a coded winner stops that lottery for good. Token holders' dividends are separate: they withdraw them themselves.

At the block: balance 0.6425 ETH, owner 0xcf5e7950. The last award was in block 5,555,182 (May 2018). Dormant: the owner has to draw the next round.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: replaying an award finds another winner, because the draw uses the block's data. The payout was read in the source.
- Ruled out: a claim only the winner can make: none.
- Ruled out: an owner rescue: none for the pots.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
