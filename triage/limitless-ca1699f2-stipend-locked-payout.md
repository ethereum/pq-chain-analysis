---
id: limitless-ca1699f2-stipend-locked-payout
format: 2
title: 'Limitless drops an expired bet''s refund when the bettor''s code refuses it'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet, by unchecked send; if the bettor has code, the refund is only logged and it is lost.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xca1699f27e47cc577ed24a7cdc54676350e08510"
  name: "Limitless"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xca1699f27e47cc577ed24a7cdc54676350e08510#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfe683a4156b0480b2a37fc404bc4154c08152e4d"
value:
  usd: 371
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
  source: '0xca1699f27e47cc577ed24a7cdc54676350e08510'
  file: Limitless.sol
  line: 261
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xca1699f27e47cc577ed24a7cdc54676350e08510'
  file: Limitless.sol
  line: 427
  has: 'if (beneficiary.send(amount)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73bd36f1987e2d43eac385fe5c361679cfa607d84d31611fe0527fe1fdb4b49b4cadfe60474aa355eb3a53ba615819cdaec869a511dce1827cc02a610000527ffa3cdc1a00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073ca1699f27e47cc577ed24a7cdc54676350e085105af161200052611fe05173bd36f1987e2d43eac385fe5c361679cfa607d84d3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s refund pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73bd36f1987e2d43eac385fe5c361679cfa607d84d31611fe0527fe1fdb4b49b4cadfe60474aa355eb3a53ba615819cdaec869a511dce1827cc02a610000527ffa3cdc1a00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073ca1699f27e47cc577ed24a7cdc54676350e085105af161200052611fe05173bd36f1987e2d43eac385fe5c361679cfa607d84d3103612020526040612000f3'
    '0xbd36f1987e2d43eac385fe5c361679cfa607d84d':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0xbd36f1987e2d43eac385fe5c361679cfa607d84d'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xca1699f27e47cc577ed24a7cdc54676350e08510']
  is: 247410659771665694
  says: 'the contract holds 0.2474 ETH'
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

Limitless takes bets that the house settles. Once a bet has expired, anyone can call refundBet, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes and the stake is no longer owed.

## Evidence

- [refundBet](https://etherscan.io/address/0xca1699f27e47cc577ed24a7cdc54676350e08510#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0xca1699f27e47cc577ed24a7cdc54676350e08510#code) holds 0.2474 ETH. 10 expired bets, 0.1 ETH in all, can be refunded now; the simulated one is 0.01 ETH to 0xbd36f198.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 261). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 427) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. settleBet pays a win the same way.

At the block: balance 0.2474 ETH. The refundable bets were found by listing every bet in the contract's transactions that was neither settled nor refunded, and running the refund of each at the block: 0.1 ETH in 10 bets of 4 bettors. The simulated bet was placed in block 8,016,024 by 0xbd36f1987e2d43eac385fe5c361679cfa607d84d (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The contract's last transaction before the scan was in block 13,396,715: dormant, but the refund needs nobody at the house.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Ruled out: an owner path: withdrawFunds lets the house pay any address from ETH not set aside for bets, but nothing obliges it, so this does not take the contract out (the lead on #4338, 2026-12-22).

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: anyone can refund its expired bets, and a refused refund is not kept.
