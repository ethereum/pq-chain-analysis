---
id: fckdice-42055510-stipend-locked-payout
format: 2
title: 'FckDice drops an expired bet''s refund when the bettor''s code refuses it'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet, by unchecked send; a coded bettor''s refund is only logged and becomes the house''s.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x42055510bd01364ec11b1daee53382d4d0291fd0"
  name: "FckDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x42055510bd01364ec11b1daee53382d4d0291fd0#code
  proxy_of:
  copies: 12
  family: '0x5e4eca665ded63e18354870ebe209be6b47780e5642d66b9418c313aac06656b'
  upgradeable: "no"
  admin:
value:
  usd: 30
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Bettors: refund an expired bet before the account takes code that can''t take 2,300 gas. Team: keep a failed refund owed.'
evidence_level: source
checks:
- id: record
  source: '0x42055510bd01364ec11b1daee53382d4d0291fd0'
  file: FckDice.sol
  line: 338
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x42055510bd01364ec11b1daee53382d4d0291fd0'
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
      code: '0x36600557005b73076a64f4b9625ebd8a602b457c050702362e156331611fe0527fe1fdb4b4a2dc5d549e1a78625eb4b5ec0c56b02e29db283d23eda3a37847bd3f610000527f3b677c7800000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007342055510bd01364ec11b1daee53382d4d0291fd05af161200052611fe05173076a64f4b9625ebd8a602b457c050702362e15633103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s refund pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73076a64f4b9625ebd8a602b457c050702362e156331611fe0527fe1fdb4b4a2dc5d549e1a78625eb4b5ec0c56b02e29db283d23eda3a37847bd3f610000527f3b677c7800000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007342055510bd01364ec11b1daee53382d4d0291fd05af161200052611fe05173076a64f4b9625ebd8a602b457c050702362e15633103612020526040612000f3'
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
  args: ['0x42055510bd01364ec11b1daee53382d4d0291fd0']
  is: 19999999000000000
  says: 'the contract holds 0.02 ETH'
  for: [evidence-2, whose, notes]
- id: parent-code
  code: '0x273567205659bc007124e228ed8505aa025bac00'
  is: contract
  bytes: 8978
  says: 'the carded FckDice contract has the same code size'
  for: [notes]
- id: frees
  source: '0x42055510bd01364ec11b1daee53382d4d0291fd0'
  file: FckDice.sol
  line: 461
  has: 'lockedInBets -= uint128(diceWinAmount);'
  says: 'a refund releases the bet''s locked amount before the send'
  for: [what, justification, notes]
- id: withdraw
  source: '0x42055510bd01364ec11b1daee53382d4d0291fd0'
  file: FckDice.sol
  line: 194
  has: 'jackpotSize + lockedInBets + withdrawAmount <= address(this).balance'
  says: 'withdrawFunds keeps back only the jackpot and the locked bets'
  for: [what, justification, notes]
- id: owner1
  call: '0x42055510bd01364ec11b1daee53382d4d0291fd0'
  fn: owner1()(address)
  is: '0x076a64f4b9625ebd8a602b457c050702362e1563'
  says: 'the owner1 is 0x076a64f4, the simulated bettor'
  for: [notes, whose]
- id: owner2
  call: '0x42055510bd01364ec11b1daee53382d4d0291fd0'
  fn: owner2()(address)
  is: '0x04f87645ca7ea324800bff5996361ac9060ecde8'
  says: 'the owner2 is 0x04f87645, not the bettor'
  for: [notes]
- id: withdrawer
  call: '0x42055510bd01364ec11b1daee53382d4d0291fd0'
  fn: withdrawer()(address)
  is: '0x64b3202ceb73cf195a48d7dc2567c6fe3ec1db52'
  says: 'the withdrawer is 0x64b3202c, not the bettor'
  for: [notes]
- id: same-size
  code: '0x42055510bd01364ec11b1daee53382d4d0291fd0'
  is: contract
  bytes: 8978
  says: 'the runtime code is 8,978 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0x273567205659bc007124e228ed8505aa025bac00'
  has: '5060405180910390fd5b600554608060020a90046001608060020a0316156111'
  says: 'the parent''s code has this contract''s 32 bytes at offset 4,513'
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundBet is open to anyone; it frees lockedInBets (461) and sends by unchecked send (489); withdrawFunds keeps back only jackpot and locked bets (194; bettor is owner1: operator"
  claims: "1dcfaa0f5b81ac16ac44d6844c62284e9cdefea89ea046c811838eefc3862242"
related: [fckdice-27356720-stipend-locked-payout]
---

## What happens

FckDice takes bets that the house settles. Once a bet has expired, anyone can call refundBet, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes, the stake is no longer owed, and the house can withdraw it.

## Evidence

- [refundBet](https://etherscan.io/address/0x42055510bd01364ec11b1daee53382d4d0291fd0#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0x42055510bd01364ec11b1daee53382d4d0291fd0#code) holds 0.02 ETH. An expired bet of 0.01 ETH by 0x076a64f4 can be refunded now.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 338). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 489) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. Refusing it frees the stake for the house: lockedInBets drops first (line 461), and withdrawFunds checks only the jackpot and the locked bets (line 194). settleBet pays a win the same way.

At the block: balance 0.02 ETH. The simulated bet is 0.01 ETH from 0x076a64f4b9625ebd8a602b457c050702362e1563 (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The refund needs nobody at the house. The bettor is the contract's owner1, so the open bets at the block are the house's own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Same code as 0x27356720, filed: both runtimes are 8,978 bytes and share the 32 bytes at offset 4,513; the full code hashes match at the block, and the verified source text is the same.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Read at the block: the bettor is the contract's owner1, so the open bets are the house's own and the value is the operator's.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4546: filed as a candidate under PQ-40: a copy in use of the code of fckdice-27356720-stipend-locked-payout, with refundable bets of its own.
- 2026-12-22: #4578: re-rated funds-loss on the lead's ruling (14:55 on #4578): a refused refund is freed for the house to withdraw (lines 461 and 194); the count of open bets is cut to the bet the push runs back.
- 2026-12-22: #4578: the lead ruled (16:30 on #4578) that funds-loss stands; value.whose set to operator, since the bettor is the contract's owner1 (call check).
- 2026-12-22: #4578: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
