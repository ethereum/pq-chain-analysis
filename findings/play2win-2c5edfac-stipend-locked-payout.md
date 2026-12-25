---
id: play2win-2c5edfac-stipend-locked-payout
format: 2
title: 'Play2Win drops an expired bet''s refund when the bettor''s code refuses it'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet by unchecked send; if the bettor has code, the owner can take the stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2c5edfac427588d93cbc7553e0b07de5c09d7563"
  name: "Play2Win"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2c5edfac427588d93cbc7553e0b07de5c09d7563#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x40964e0a00bc292cf905680347281f9f8cf6ff76"
value:
  usd: 51
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Bettors: refund an expired bet before the account takes code that can''t take 2,300 gas. Team: keep a failed refund owed.'
evidence_level: source
checks:
- id: record
  source: '0x2c5edfac427588d93cbc7553e0b07de5c09d7563'
  file: Play2Win.sol
  line: 281
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x2c5edfac427588d93cbc7553e0b07de5c09d7563'
  file: Play2Win.sol
  line: 473
  has: 'if (tmp.send(amount)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b733dc274d6dc3db51bbc8593ff8f291813748bdf7531611fe0527fe1fdb4b49139005563b784bf877550aa57ebb45a97325d0f61bf7495950403d7610000527f2f4069cd00000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000732c5edfac427588d93cbc7553e0b07de5c09d75635af161200052611fe051733dc274d6dc3db51bbc8593ff8f291813748bdf753103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s refund pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b733dc274d6dc3db51bbc8593ff8f291813748bdf7531611fe0527fe1fdb4b49139005563b784bf877550aa57ebb45a97325d0f61bf7495950403d7610000527f2f4069cd00000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000732c5edfac427588d93cbc7553e0b07de5c09d75635af161200052611fe051733dc274d6dc3db51bbc8593ff8f291813748bdf753103612020526040612000f3'
    '0x3dc274d6dc3db51bbc8593ff8f291813748bdf75':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: freed
  source: '0x2c5edfac427588d93cbc7553e0b07de5c09d7563'
  file: Play2Win.sol
  line: 426
  has: 'lockedInBets -= uint128(diceWinAmount);'
  says: 'a refund frees the bet''s set-aside before its send'
  for: [what, justification, notes]
- id: kill
  source: '0x2c5edfac427588d93cbc7553e0b07de5c09d7563'
  file: Play2Win.sol
  line: 190
  has: 'require (lockedInBets == 0,'
  says: 'kill() needs nothing set aside for bets'
  for: [what, justification, notes]
- id: kill-pays
  source: '0x2c5edfac427588d93cbc7553e0b07de5c09d7563'
  file: Play2Win.sol
  line: 193
  has: 'selfdestruct(tmp);'
  says: 'kill() sends the whole balance to the owner'
  for: [what, justification, notes]
- id: set-aside
  source: '0x2c5edfac427588d93cbc7553e0b07de5c09d7563'
  file: Play2Win.sol
  lines: [183, 184]
  has: 'lockedInBets = amount;'
  says: 'the owner sets the bets'' set-aside at will'
  for: [what, justification, notes]
- id: locked-zero
  call: '0x2c5edfac427588d93cbc7553e0b07de5c09d7563'
  fn: lockedInBets()(uint128)
  is: 0
  says: 'nothing is set aside for bets at the block'
  for: [what, justification, notes]
- id: kill-now
  call: '0x2c5edfac427588d93cbc7553e0b07de5c09d7563'
  data: '0x41c0e1b5'
  from: '0x40964e0a00bc292cf905680347281f9f8cf6ff76'
  is: '0x'
  says: 'the owner''s kill() succeeds at the block'
  for: [what, justification, notes]
- id: payee-code
  code: '0x3dc274d6dc3db51bbc8593ff8f291813748bdf75'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x2c5edfac427588d93cbc7553e0b07de5c09d7563']
  is: 34240172160173034
  says: 'the contract holds 0.0342 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a631-5b89-72d1-9867-e512c78ced02, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: locked-zero and kill-now: nothing is set aside at the block and the owner's kill() succeeds, paying the whole balance, a refused stake included"
  claims: "d22076394bbc72be7253227249f6ea8984e104b516100947433b53c5c5127d82"
related: []
---

## What happens

Play2Win takes bets that the house settles. Once a bet has expired, refundBet, open to all, closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes, and the stake stays in a balance the owner can take whole.

## Evidence

- [refundBet](https://etherscan.io/address/0x2c5edfac427588d93cbc7553e0b07de5c09d7563#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0x2c5edfac427588d93cbc7553e0b07de5c09d7563#code) holds 0.0342 ETH. An expired bet of 0.01 ETH by 0x3dc274d6 can be refunded now.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 281). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 473) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. A refused refund stays in the balance: the owner sets the bets' set-aside at will (lines 183-184), and kill() pays the whole balance to the owner once it is 0 (lines 190-193). It is 0 at the block, and kill() succeeds. settleBet pays a win the same way.

At the block: balance 0.0342 ETH. The simulated bet was placed in block 9,027,350 by 0x3dc274d6dc3db51bbc8593ff8f291813748bdf75 (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The contract's last transaction before the scan was in block 11,184,180: dormant, but the refund needs nobody at the house.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Read at the block: the bettor is not the owner, so a refused refund goes to someone else.
- Ruled out: an owner path: withdrawFunds lets the house pay any address from ETH not set aside for bets, but nothing obliges it, so this does not take the contract out (the lead on #4338, 2026-12-22).

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: anyone can refund its expired bets, and a refused refund is not kept.
- 2026-12-24: #5021: re-rated funds-loss on the #4578 ruling: a refused refund stays where the owner can take it; the count of open bets is cut to the bet the push runs back; confirmed by a second reader.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
