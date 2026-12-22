---
id: fckdice-ddf47937-stipend-locked-payout
format: 2
title: 'FckDice drops an expired bet''s refund when the bettor''s code refuses it'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet, by unchecked send; if the bettor has code, the refund is only logged and it is lost.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xddf4793712e33cea8c44d8648b40d845869a53bf"
  name: "FckDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xddf4793712e33cea8c44d8648b40d845869a53bf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 247
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Bettors: refund an expired bet before the account takes code that can''t take 2,300 gas. Team: keep a failed refund owed.'
evidence_level: source
checks:
- id: record
  source: '0xddf4793712e33cea8c44d8648b40d845869a53bf'
  file: FckDice.sol
  line: 338
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xddf4793712e33cea8c44d8648b40d845869a53bf'
  file: FckDice.sol
  line: 489
  has: 'if (beneficiary.send(amount)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73076a64f4b9625ebd8a602b457c050702362e156331611fe0527fe1fdb4b41ab8f103d90bb2cc6906a043cdbb7622151d02783f5b44ea3954e473610000527f1df90b2400000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073ddf4793712e33cea8c44d8648b40d845869a53bf5af161200052611fe05173076a64f4b9625ebd8a602b457c050702362e15633103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000f8b0a10e470000'
  says: 'a third party''s refund pays the stored bettor 0.07 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73076a64f4b9625ebd8a602b457c050702362e156331611fe0527fe1fdb4b41ab8f103d90bb2cc6906a043cdbb7622151d02783f5b44ea3954e473610000527f1df90b2400000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073ddf4793712e33cea8c44d8648b40d845869a53bf5af161200052611fe05173076a64f4b9625ebd8a602b457c050702362e15633103612020526040612000f3'
    '0x076a64f4b9625ebd8a602b457c050702362e1563':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x076a64f4b9625ebd8a602b457c050702362e1563'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xddf4793712e33cea8c44d8648b40d845869a53bf']
  is: 164434309756385225
  says: 'the contract holds 0.1644 ETH'
  for: [evidence-2, whose, notes]
- id: parent-code
  code: '0x273567205659bc007124e228ed8505aa025bac00'
  is: contract
  bytes: 8978
  says: 'the carded FckDice contract has the same code size'
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: [fckdice-27356720-stipend-locked-payout]
---

## What happens

FckDice takes bets that the house settles. Once a bet has expired, anyone can call refundBet, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes and the stake is no longer owed.

## Evidence

- [refundBet](https://etherscan.io/address/0xddf4793712e33cea8c44d8648b40d845869a53bf#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0xddf4793712e33cea8c44d8648b40d845869a53bf#code) holds 0.1644 ETH. 2 expired bets, 0.08 ETH in all, can be refunded now; the simulated one is 0.07 ETH to 0x076a64f4.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 338). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 489) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. settleBet pays a win the same way.

At the block: balance 0.1644 ETH. The refundable bets are what is left of every bet in the contract's Commit events after the settled and refunded ones, each read with getBetInfo and refunded in a simulation at the block: 0.08 ETH in 2 bets. The simulated bet was placed in block 8,907,134 by 0x076a64f4b9625ebd8a602b457c050702362e1563 (no code). Both open bets are from 0x076a64f4, which also deployed the copy 0x42055510, so they look like the makers' own tests. The contract's last transaction was in block 9,596,368: dormant, but the refund needs nobody at the house.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Same runtime code hash as the carded FckDice contract 0x27356720, read from the node at the block, and the same verified source text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Ruled out: an owner path: withdrawFunds lets the house pay any address from ETH not set aside for bets, but nothing obliges it, so this does not take the contract out (the lead on #4338, 2026-12-22).

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4546: filed as a candidate under PQ-40: a copy in use of the code of fckdice-27356720-stipend-locked-payout, with refundable bets of its own.
