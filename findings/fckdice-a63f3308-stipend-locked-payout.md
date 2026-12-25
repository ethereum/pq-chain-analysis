---
id: fckdice-a63f3308-stipend-locked-payout
format: 2
title: FckDice drops an expired bet's refund when the bettor's code refuses it
status: confirmed
severity: INFORMATIONAL
justification: Anyone may refund an expired bet, by unchecked send; a coded bettor's refund is only logged and becomes
  the house's.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  name: FckDice
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff#code
  proxy_of: null
  copies: 12
  family: '0x5e4eca665ded63e18354870ebe209be6b47780e5642d66b9418c313aac06656b'
  upgradeable: 'no'
  admin: null
value:
  usd: 44
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: 'Bettors: refund an expired bet before the account takes code that can''t take 2,300 gas. Team: keep a failed
  refund owed.'
evidence_level: source
checks:
- id: record
  source: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  file: FckDice.sol
  line: 338
  has: bet.gambler = msg.sender;
  says: the payee is stored when it pays in
  for:
  - what
  - evidence-1
  - whose
- id: push
  source: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  file: FckDice.sol
  line: 489
  has: if (beneficiary.send(amount)) {
  says: the payout is a send whose result is not checked
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b734f8397904a3f3d6976ecd2dece2010d17e29561331611fe0527fe1fdb4b400000000000000000000000000000000000000000000000000000000610000527f0000303900000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073a63f3308aac19fa7cc2c826ff35ce31d1f897bff5af161200052611fe051734f8397904a3f3d6976ecd2dece2010d17e2956133103612020526040612000f3'
    '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff':
      stateDiff:
        '0xf159df4bdbdc93ef5344811baac240fe99a696109fe325fa95f1f19a2008c139': '0x4f8397904a3f3d6976ecd2dece2010d17e29561361640000002386f26fc10000'
        '0xf159df4bdbdc93ef5344811baac240fe99a696109fe325fa95f1f19a2008c13a': '0x000000000000000000000000000000000000000000000000000000000195e240'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000002386f26fc1000000000000000000000058d15e17628000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: with one expired 0.01 ETH bet in storage, a third party's refund pays that bettor 0.01 ETH
  for:
  - evidence-1
  - justification
  - what
  - action
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b734f8397904a3f3d6976ecd2dece2010d17e29561331611fe0527fe1fdb4b400000000000000000000000000000000000000000000000000000000610000527f0000303900000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073a63f3308aac19fa7cc2c826ff35ce31d1f897bff5af161200052611fe051734f8397904a3f3d6976ecd2dece2010d17e2956133103612020526040612000f3'
    '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff':
      stateDiff:
        '0xf159df4bdbdc93ef5344811baac240fe99a696109fe325fa95f1f19a2008c139': '0x4f8397904a3f3d6976ecd2dece2010d17e29561361640000002386f26fc10000'
        '0xf159df4bdbdc93ef5344811baac240fe99a696109fe325fa95f1f19a2008c13a': '0x000000000000000000000000000000000000000000000000000000000195e240'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000002386f26fc1000000000000000000000058d15e17628000'
    '0x4f8397904a3f3d6976ecd2dece2010d17e295613':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing
    reaches it'
  for:
  - evidence-1
  - justification
  - what
  - action
- id: payee-code
  code: '0x4f8397904a3f3d6976ecd2dece2010d17e295613'
  is: empty
  says: the account that stands in for the bettor has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  is: 29232694737682070
  says: the contract holds 0.0292 ETH
  for:
  - evidence-2
  - whose
  - notes
- id: frees
  source: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  file: FckDice.sol
  line: 461
  has: lockedInBets -= uint128(diceWinAmount);
  says: a refund releases the bet's locked amount before the send
  for:
  - what
  - justification
  - notes
- id: withdraw
  source: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  file: FckDice.sol
  line: 194
  has: jackpotSize + lockedInBets + withdrawAmount <= address(this).balance
  says: withdrawFunds keeps back only the jackpot and the locked bets
  for:
  - what
  - justification
  - notes
- id: owner1
  call: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  fn: owner1()(address)
  is: '0x0242e8d23dec46f1e46296e236f09efe0a075ffd'
  says: the owner1 is 0x0242e8d2, not the stand-in bettor
  for:
  - notes
- id: owner2
  call: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  fn: owner2()(address)
  is: '0xac99216647c75820272a1fde3b2f647a72dffb0a'
  says: the owner2 is 0xac992166, not the stand-in bettor
  for:
  - notes
- id: withdrawer
  call: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  fn: withdrawer()(address)
  is: '0x4cd8b0f22ec4672476504f80934ab01ce444d19f'
  says: the withdrawer is 0x4cd8b0f2, not the stand-in bettor
  for:
  - notes
- id: bet-open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x403a0a7800000000000000000000000000000000000000000000000000000000000000610000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000196cd040000000000000000000000000000000000000000000000000000000000003039257c356a0e89ed304063effb94e3c2feafeac00e17faa0e8977fa185bfc7e5cb439deff56c4905f38a2db363adbca658e43d134902a2c7210c7db4c551227e6b0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x365f5f375f5f365f7f000000000000000000000000000000000000000000000000002386f26fc1000073a63f3308aac19fa7cc2c826ff35ce31d1f897bff5af15f5260205ff3'
    '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000deb96680ee74a9453717148843d19f70a896c523'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a test key as the house's bet signer, placeBet accepts a 0.01 ETH bet at the block
  for:
  - evidence-2
  - what
- id: bet-signed
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x403a0a7800000000000000000000000000000000000000000000000000000000000000610000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000196cd040000000000000000000000000000000000000000000000000000000000003039257c356a0e89ed304063effb94e3c2feafeac00e17faa0e8977fa185bfc7e5cb439deff56c4905f38a2db363adbca658e43d134902a2c7210c7db4c551227e6b0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x365f5f375f5f365f7f000000000000000000000000000000000000000000000000002386f26fc1000073a63f3308aac19fa7cc2c826ff35ce31d1f897bff5af15f5260205ff3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same bet fails with the house''s own signer stored: that key must sign each bet'
  for:
  - notes
- id: locked
  call: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  fn: lockedInBets()(uint256)
  is: 0
  says: no bet is locked in the contract at the block
  for:
  - evidence-2
  - whose
  - notes
- id: jackpot
  call: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  fn: jackpotSize()(uint128)
  is: 25000000000000000
  says: the jackpot pot is 0.025 ETH
  for:
  - whose
  - notes
- id: running
  call: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  fn: stopped()(bool)
  is: false
  says: the owners have not stopped the game
  for:
  - evidence-2
  - notes
- id: parent-code
  code: '0x273567205659bc007124e228ed8505aa025bac00'
  is: contract
  bytes: 8978
  says: the carded FckDice contract has the same code size
  for:
  - notes
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a3fd-0734-717c-921a-8160f8a4b3ef, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundBet is open to anyone, closes an expired bet and sends the stake by an unchecked 2,300-gas send that a coded bettor misses; stopped is false and a test key in slot 4 gets a bet in."
  claims: "9146f7fd8f2ddeaf4837075a97f18623c66329dd504f8f85f27ed134a14cf787"
related:
- fckdice-27356720-stipend-locked-payout
---

## What happens

FckDice takes bets that the house settles. Once a bet has expired, refundBet is open to anyone: it closes the bet and sends the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes, the stake is no longer owed, and the house can withdraw it.

## Evidence

- [refundBet](https://etherscan.io/address/0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff#code) holds 0.0292 ETH and has no open bet. The game is not stopped: it still accepts a bet that the house's key signs.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 338). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 489) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. Refusing it frees the stake for the house: lockedInBets drops first (line 461), and withdrawFunds checks only the jackpot and the locked bets (line 194). settleBet pays a win the same way.

At the block: balance 0.0292 ETH, of which 0.025 ETH is the jackpot; no bet is open. The game is dormant, not closed: stopped is false, and with a test key in the signer's slot (slot 4) and its signature, a 0.01 ETH bet is accepted. With the stored signer the same bet is refused, so a new bet needs the house's key. The simulated refund puts one expired 0.01 ETH bet in storage (slot 6's mapping) for 0x4f8397904a3f3d6976ecd2dece2010d17e295613, an account with no code. The bettor can call refundBet itself, but anyone else can call it first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the refund pays the stand-in bettor while it has no code, and nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Read at the block: the stand-in bettor is none of owner1 and owner2 and withdrawer, so a refused refund goes to someone else.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4574: filed as a dormant copy of fckdice-27356720 on the lead's ruling (#209, 16:32): it still takes bets.
- 2026-12-23: #4874: confirmed: a bet goes in with the house's key and a coded bettor's refund fails on the stipend; rating and copies follow the parent card.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
