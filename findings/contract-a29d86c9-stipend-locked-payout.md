---
id: contract-a29d86c9-stipend-locked-payout
format: 2
title: 'Dice game drops an expired bet''s refund when the bettor''s code refuses it'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet by unchecked send; if the bettor has code, the house keeps the refused stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xad482f549affa8227b2659025c5faf999dd8f903"
value:
  usd: 106
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Bettors: refund an expired bet before the account takes code that can''t take 2,300 gas. Team: keep a failed refund owed.'
evidence_level: bytecode
checks:
- id: fn-e1fdb4b4
  bytecode: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  has: '0x63e1fdb4b4'
  says: 'the refund function refundBet(uint256)'
  for: [what, evidence-1, justification]
- id: fn-c1075329
  bytecode: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  has: '0x63c1075329'
  says: 'withdrawFunds(address,uint256)'
  for: [notes]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73e54afef02a769821aa40d60624d9cf815706122d31611fe0527fe1fdb4b4b505f8b19d31a47be0a03a1662271087562a5359764b14ee6ad79b2d610000527f35fc3fdd00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073a29d86c94d8a2025349a7ee2fc23eccd11b005b25af161200052611fe05173e54afef02a769821aa40d60624d9cf815706122d3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s refund pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73e54afef02a769821aa40d60624d9cf815706122d31611fe0527fe1fdb4b4b505f8b19d31a47be0a03a1662271087562a5359764b14ee6ad79b2d610000527f35fc3fdd00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073a29d86c94d8a2025349a7ee2fc23eccd11b005b25af161200052611fe05173e54afef02a769821aa40d60624d9cf815706122d3103612020526040612000f3'
    '0xe54afef02a769821aa40d60624d9cf815706122d':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: house-coded
  call: '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  data: '0x00000000'
  from: '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  override:
    '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a':
      code: '0x36600557005b7fe1fdb4b4b505f8b19d31a47be0a03a1662271087562a5359764b14ee6ad79b2d6000527f35fc3fdd000000000000000000000000000000000000000000000000000000006020526000600060246000600073a29d86c94d8a2025349a7ee2fc23eccd11b005b25af1612000527fc1075329000000000000000000000000000000000000000000000000000000006101005230610104527f000000000000000000000000000000000000000000000000004b2315d9489ff761012452600060006044610100600073a29d86c94d8a2025349a7ee2fc23eccd11b005b25af16120205247612040526060612000f3'
    '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
    '0xe54afef02a769821aa40d60624d9cf815706122d':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000004b2315d9489ff7'
  says: 'with the house role given to a stand-in: after a refused refund it withdraws 0.0211 ETH, the stake included'
  for: [what, justification, notes]
- id: house-plain
  call: '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  data: '0x00000000'
  from: '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  override:
    '0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a':
      code: '0x36600557005b7fe1fdb4b4b505f8b19d31a47be0a03a1662271087562a5359764b14ee6ad79b2d6000527f35fc3fdd000000000000000000000000000000000000000000000000000000006020526000600060246000600073a29d86c94d8a2025349a7ee2fc23eccd11b005b25af1612000527fc1075329000000000000000000000000000000000000000000000000000000006101005230610104527f000000000000000000000000000000000000000000000000004b2315d9489ff761012452600060006044610100600073a29d86c94d8a2025349a7ee2fc23eccd11b005b25af16120205247612040526060612000f3'
    '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same withdrawal fails when the bettor has no code and the refund is paid'
  for: [what, justification, notes]
- id: payee-code
  code: '0xe54afef02a769821aa40d60624d9cf815706122d'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2']
  is: 70549199999999991
  says: 'the contract holds 0.0705 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: house-coded and house-plain: after a refused refund the owner role withdraws free balance plus the stake; after a paid one the same withdrawal fails"
  claims: "42bc068485e486223d7c7109dae09e4e641d001b7f0a8dda6368f3356c3736b2"
related: []
---

## What happens

This dice game takes bets that the house settles. Once a bet has expired, refundBet, open to all, closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes, and the house can withdraw the stake.

## Evidence

- [refundBet](https://etherscan.io/address/0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2#code) holds 0.0705 ETH. An expired bet of 0.01 ETH by 0xe54afef0 can be refunded now.

## Reviewer notes

### Mechanism

The code follows the dice2.win game. refundBet(uint256) (0xe1fdb4b4) has no check of the caller in the decompiled code: for a stored bet more than 250 blocks old it sets the amount to 0, lowers the ETH set aside for bets and pays the stored bettor with a CALL that carries the 2,300-gas stipend. A failure is only logged; nothing keeps the debt. Refusing it frees the stake for the house: withdrawFunds (0xc1075329) keeps back only the jackpot and the set-aside, and the run at the block withdraws the stake after a refused refund.

At the block: balance 0.0705 ETH. The simulated bet was placed in block 9,961,554 by 0xe54afef02a769821aa40d60624d9cf815706122d (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The contract's last transaction before the scan was in block 10,180,688: dormant, but the refund needs nobody at the house.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Read at the block: the bettor is not the owner, so a refused refund goes to someone else.
- Ruled out: an owner path: withdrawFunds lets the house pay any address from ETH not set aside for bets, but nothing obliges it, so this does not take the contract out (the lead on #4338, 2026-12-22).

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: anyone can refund its expired bets, and a refused refund is not kept.
- 2026-12-24: #5021: re-rated funds-loss on the #4578 ruling: a refused refund is freed for the house; the count of open bets is cut to the bet the push runs back; confirmed by a second reader.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
