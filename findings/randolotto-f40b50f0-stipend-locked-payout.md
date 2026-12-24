---
id: randolotto-f40b50f0-stipend-locked-payout
format: 2
title: 'One leader''s code blocks every bid and all three pots of RandoLotto'
status: confirmed
severity: INFORMATIONAL
justification: 'Each bid first pays expired pots by transfer; one coded leader makes all bids and all three payouts revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf40b50f05c68779141632436b839566fea1db616"
  name: "RandoLotto"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf40b50f05c68779141632436b839566fea1db616#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 317
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Call claimWinnings before a pot leader''s account takes code that refuses 2,300 gas; nothing else moves a stuck pot.'
evidence_level: source
checks:
- id: record
  source: '0xf40b50f05c68779141632436b839566fea1db616'
  file: RandoLotto.sol
  line: 112
  has: 'hourPotLeader = msg.sender;'
  says: 'a bid that draws the highest number becomes the pot''s leader'
  for: [what, evidence-1, whose]
- id: push
  source: '0xf40b50f05c68779141632436b839566fea1db616'
  file: RandoLotto.sol
  line: 145
  has: 'hourPotLeader.transfer(hourToSend);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b732923ee156cd7a24dbdd2a8907c44c0953455258831611fe0527fb401faf100000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073f40b50f05c68779141632436b839566fea1db6165af161200052611fe051732923ee156cd7a24dbdd2a8907c44c095345525883103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000ff3ca0e2fa7'
  says: 'a third party''s claimWinnings pays the leader of the expired pots'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b732923ee156cd7a24dbdd2a8907c44c0953455258831611fe0527fb401faf100000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073f40b50f05c68779141632436b839566fea1db6165af161200052611fe051732923ee156cd7a24dbdd2a8907c44c095345525883103612020526040612000f3'
    '0x2923ee156cd7a24dbdd2a8907c44c09534552588':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: leader
  call: '0xf40b50f05c68779141632436b839566fea1db616'
  fn: hourPotLeader()(address)
  is: '0x2923ee156cd7a24dbdd2a8907c44c09534552588'
  says: '0x2923ee15 leads the hourly pot'
  for: [evidence-2, notes]
- id: leader-day
  call: '0xf40b50f05c68779141632436b839566fea1db616'
  fn: dayPotLeader()(address)
  is: '0x2923ee156cd7a24dbdd2a8907c44c09534552588'
  says: 'it leads the daily pot'
  for: [evidence-2, notes]
- id: leader-week
  call: '0xf40b50f05c68779141632436b839566fea1db616'
  fn: weekPotLeader()(address)
  is: '0x2923ee156cd7a24dbdd2a8907c44c09534552588'
  says: 'it leads the weekly pot'
  for: [evidence-2, notes]
- id: week-end
  call: '0xf40b50f05c68779141632436b839566fea1db616'
  fn: weekPotExpiration()(uint256)
  is: 1778603675
  says: 'the weekly pot expired before the block'
  for: [evidence-2, notes]
- id: leader-code
  code: '0x2923ee156cd7a24dbdd2a8907c44c09534552588'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf40b50f05c68779141632436b839566fea1db616']
  is: 211155079482793809
  says: 'the contract holds 0.2112 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: checkRoundEnd pays each expired pot's leader by transfer (145) in bid and claimWinnings; one refusal reverts all; leader set in bid (112)"
  claims: "20c8900dc3ce908099cf9052331cdfd69f06c1bed9e4e4db1cf9d85977fb6184"
related: []
---

## What happens

RandoLotto has an hourly, a daily and a weekly pot. Each new bid first pays the leaders of expired pots with transfer, and claimWinnings does the same for anyone. If one leader's account has code that can't take the 2,300-gas stipend, every bid and every pot's payout reverts.

## Evidence

- [bid and claimWinnings](https://etherscan.io/address/0xf40b50f05c68779141632436b839566fea1db616#code) pay all expired pots with transfer in one step, so one refusal reverts them for everyone.
- [The contract](https://etherscan.io/address/0xf40b50f05c68779141632436b839566fea1db616#code) holds 0.2112 ETH, most of it the operator's fees. All three pots have expired, and 0x2923ee15 leads each of them.

## Reviewer notes

### Mechanism

bid stores msg.sender as a pot's leader when it draws the highest number (line 112). checkRoundEnd, run by bid and claimWinnings, pays half of each expired pot to its leader (line 145 and the two like it), one after another. A refusal reverts the call, so the other pots' leaders can't be paid and nobody can bid. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out).

At the block: the three pots hold only 0.00004 ETH together, balance 0.2112 ETH; the rest is the operator's counted fee, which devWithdraw pays to the owner. The leader is 0x2923ee15 (no code). The game is in use from time to time: 233 bids so far.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue: devWithdraw pays the owner its fees alone.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-22: #4460: the record check now cites the bid's assignment (line 112), not the constructor's.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
