---
id: fairhouse-9f91b5aa-stipend-locked-payout
format: 2
title: 'FairHouse drops an expired bet''s refund when the bettor''s code refuses it'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet by unchecked send; if the bettor has code, the house keeps the refused stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9f91b5aa41b9fbdae6877593910586484d291f05"
  name: "FairHouse"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f91b5aa41b9fbdae6877593910586484d291f05#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xec4393f81601e62e3abd0edb9e6f490810ac6914"
value:
  usd: 2162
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
  source: '0x9f91b5aa41b9fbdae6877593910586484d291f05'
  file: FairHouse.sol
  line: 306
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x9f91b5aa41b9fbdae6877593910586484d291f05'
  file: FairHouse.sol
  line: 557
  has: 'if (beneficiary.send(amount)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b737c2acf4f3fd3a21ee49a11971847b55c7667f59f31611fe0527fe1fdb4b43628f075ac5cf1e21604d753a114b5e2b028bd86fa4660af77786095610000527f9938453800000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000739f91b5aa41b9fbdae6877593910586484d291f055af161200052611fe051737c2acf4f3fd3a21ee49a11971847b55c7667f59f3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002c68af0bb140000'
  says: 'a third party''s refund pays the stored bettor 0.2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b737c2acf4f3fd3a21ee49a11971847b55c7667f59f31611fe0527fe1fdb4b43628f075ac5cf1e21604d753a114b5e2b028bd86fa4660af77786095610000527f9938453800000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000739f91b5aa41b9fbdae6877593910586484d291f055af161200052611fe051737c2acf4f3fd3a21ee49a11971847b55c7667f59f3103612020526040612000f3'
    '0x7c2acf4f3fd3a21ee49a11971847b55c7667f59f':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: freed
  source: '0x9f91b5aa41b9fbdae6877593910586484d291f05'
  file: FairHouse.sol
  line: 452
  has: 'lockedInBets = lockedInBets.sub(diceWinAmount);'
  says: 'a refund frees the bet''s set-aside before its send'
  for: [what, justification, notes]
- id: guard
  source: '0x9f91b5aa41b9fbdae6877593910586484d291f05'
  file: FairHouse.sol
  line: 206
  has: 'require (jackpotSize.add(lockedInBets).add(withdrawAmount) <= address(this).balance'
  says: 'the house may withdraw whatever is not the jackpot or set aside for bets'
  for: [what, justification, notes]
- id: house-coded
  call: '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  data: '0x00000000'
  from: '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  override:
    '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a':
      code: '0x36600557005b7fe1fdb4b43628f075ac5cf1e21604d753a114b5e2b028bd86fa4660af777860956000527f993845380000000000000000000000000000000000000000000000000000000060205260006000602460006000739f91b5aa41b9fbdae6877593910586484d291f055af1612000527fc1075329000000000000000000000000000000000000000000000000000000006101005230610104527f00000000000000000000000000000000000000000000000002c97d51653d0b6d610124526000600060446101006000739f91b5aa41b9fbdae6877593910586484d291f055af16120205247612040526060612000f3'
    '0x9f91b5aa41b9fbdae6877593910586484d291f05':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
    '0x7c2acf4f3fd3a21ee49a11971847b55c7667f59f':
      code: '0x60005460005560006000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002c97d51653d0b6d'
  says: 'with the house role given to a stand-in: after a refused refund it withdraws 0.2008 ETH, the stake included'
  for: [what, justification, notes]
- id: house-plain
  call: '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  data: '0x00000000'
  from: '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  override:
    '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a':
      code: '0x36600557005b7fe1fdb4b43628f075ac5cf1e21604d753a114b5e2b028bd86fa4660af777860956000527f993845380000000000000000000000000000000000000000000000000000000060205260006000602460006000739f91b5aa41b9fbdae6877593910586484d291f055af1612000527fc1075329000000000000000000000000000000000000000000000000000000006101005230610104527f00000000000000000000000000000000000000000000000002c97d51653d0b6d610124526000600060446101006000739f91b5aa41b9fbdae6877593910586484d291f055af16120205247612040526060612000f3'
    '0x9f91b5aa41b9fbdae6877593910586484d291f05':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same withdrawal fails when the bettor has no code and the refund is paid'
  for: [what, justification, notes]
- id: payee-code
  code: '0x7c2acf4f3fd3a21ee49a11971847b55c7667f59f'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x9f91b5aa41b9fbdae6877593910586484d291f05']
  is: 1442002418194359144
  says: 'the contract holds 1.442 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: freed (452) and guard (206), with house-coded/house-plain: a refused refund's stake becomes withdrawable by the owner"
  claims: "860345d982007f3b68ada437b543c2ac83b77e4cb709605a2cec99a63f774a8d"
related: []
---

## What happens

FairHouse takes bets that the house settles. Once a bet has expired, refundBet, open to all, closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes, and the house can withdraw the stake.

## Evidence

- [refundBet](https://etherscan.io/address/0x9f91b5aa41b9fbdae6877593910586484d291f05#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0x9f91b5aa41b9fbdae6877593910586484d291f05#code) holds 1.442 ETH. An expired bet of 0.2 ETH by 0x7c2acf4f can be refunded now.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 306). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 557) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. Refusing it frees the stake for the house: the set-aside drops first (line 452), and withdrawFunds checks only the jackpot and the set-aside (line 206). settleBet pays a win the same way.

At the block: balance 1.442 ETH. The simulated bet was placed in block 7,006,303 by 0x7c2acf4f3fd3a21ee49a11971847b55c7667f59f (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The contract's last transaction before the scan was in block 8,219,173: dormant, but the refund needs nobody at the house.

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
- 2026-12-24: #5021: re-rated funds-loss on the #4578 ruling: a refused refund is freed for the house; the count of open bets is cut to the bet the push runs back; confirmed by a second reader.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
