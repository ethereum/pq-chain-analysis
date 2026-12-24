---
id: yoobaico-5b7e1eb8-stipend-locked-payout
format: 2
title: 'YoobaICO refunds buyers only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner refunds a buyer, by transfer; a coded buyer''s refund reverts, and nothing obliges the owner to pay.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950"
  name: "YoobaICO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8a5dab3109e3508d08dd8ffe5ed650f3940f64af"
value:
  usd: 195
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Refund with call, or let buyers claim; until then the owner can repay a coded buyer at another address with withdrawTo.'
evidence_level: source
checks:
- id: record
  source: '0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950'
  file: YoobaICO.sol
  line: 304
  has: 'totalBuyerETHMap[msg.sender] = safeAdd(totalBuyerETHMap[msg.sender],msg.value);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950'
  file: YoobaICO.sol
  line: 250
  has: '_to[i].transfer(totalBuyerETHMap[_to[i]]);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xca7350d4af284cdf20c110639629990d40807a8f1b416a4ca2edd2b325a7771a'
  to: '0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950'
  ok: true
  says: 'the real payout, in block 6,310,107'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x8a5dab3109e3508d08dd8ffe5ed650f3940f64af'
  data: '0x00000000'
  from: '0x8a5dab3109e3508d08dd8ffe5ed650f3940f64af'
  at: 6310106
  override:
    '0x8a5dab3109e3508d08dd8ffe5ed650f3940f64af':
      code: '0x3415600657005b736b97e0bdc7a9b222f826df8d9c9f7e16b7b18a2031611fe0527fe02cec5100000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f000000010000000000000000000000006b97e0bdc7a9b222f826df8d9c9f7e16610040527fb7b18a2000000000000000000000000000000000000000000000000000000000610060526000600061006460007f0000000000000000000000000000000000000000000000000000000000000000735b7e1eb8623e7d71572254b92dff0c5ac5d219505af161200052611fe051736b97e0bdc7a9b222f826df8d9c9f7e16b7b18a203103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'the owner''s refund pays the stored buyer 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x8a5dab3109e3508d08dd8ffe5ed650f3940f64af'
  data: '0x00000000'
  from: '0x8a5dab3109e3508d08dd8ffe5ed650f3940f64af'
  at: 6310106
  override:
    '0x8a5dab3109e3508d08dd8ffe5ed650f3940f64af':
      code: '0x3415600657005b736b97e0bdc7a9b222f826df8d9c9f7e16b7b18a2031611fe0527fe02cec5100000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f000000010000000000000000000000006b97e0bdc7a9b222f826df8d9c9f7e16610040527fb7b18a2000000000000000000000000000000000000000000000000000000000610060526000600061006460007f0000000000000000000000000000000000000000000000000000000000000000735b7e1eb8623e7d71572254b92dff0c5ac5d219505af161200052611fe051736b97e0bdc7a9b222f826df8d9c9f7e16b7b18a203103612020526040612000f3'
    '0x6b97e0bdc7a9b222f826df8d9c9f7e16b7b18a20':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  call: '0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950'
  fn: owner()(address)
  is: '0x8a5dab3109e3508d08dd8ffe5ed650f3940f64af'
  says: 'the owner is 0x8a5dab31'
  for: [evidence-2, notes]
- id: end
  call: '0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950'
  fn: endICOTime()(uint256)
  is: 1538308800
  says: 'the sale ended on 30 September 2018'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950']
  is: 130000000000000000
  says: 'the contract holds 0.13 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund is owner-only and pays stored buyers by transfer; push pays 0.1 ETH and coded buyer reverts; sale ended, owner can withdrawTo; 0.13 ETH held."
  claims: "5dae46087ad62bcef5141da343680abbb76022f5ca5cb379288e638498257ed6"
related: []
---

## What happens

YoobaICO records what each buyer paid, and only its owner's refund call returns it, with transfer. If the buyer's account has code that can't take the 2,300-gas stipend, the refund reverts and the ETH stays in the contract. The buyer can't claim it.

## Evidence

- [refund](https://etherscan.io/address/0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950#code) is for the owner alone and pays each stored amount with transfer, so a refusal reverts the whole call.
- [The contract](https://etherscan.io/address/0x5b7e1eb8623e7d71572254b92dff0c5ac5d21950#code) holds 0.13 ETH. Its owner, 0x8a5dab31, can send the ETH to any address with withdrawTo, but nothing obliges it.

## Reviewer notes

### Mechanism

buyToken adds msg.value to totalBuyerETHMap for msg.sender (line 304). refund(addresses), only for the owner, pays each buyer whose tokens are still pending what it paid (line 250) and clears the records. A refusal reverts the call and leaves the record.

The owner's path: withdrawTo(to, amount), only the owner 0x8a5dab31, for any amount. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.13 ETH. The sale ended on 30 September 2018; the last refund was in block 6,310,107.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 6,310,107), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the buyer can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
