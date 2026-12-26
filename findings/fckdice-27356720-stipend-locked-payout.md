---
id: fckdice-27356720-stipend-locked-payout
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
  address: "0x273567205659bc007124e228ed8505aa025bac00"
  name: "FckDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x273567205659bc007124e228ed8505aa025bac00#code
  proxy_of:
  copies: 12
  family: '0x5e4eca665ded63e18354870ebe209be6b47780e5642d66b9418c313aac06656b'
  upgradeable: "no"
  admin:
value:
  usd: 2425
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
  source: '0x273567205659bc007124e228ed8505aa025bac00'
  file: FckDice.sol
  line: 338
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x273567205659bc007124e228ed8505aa025bac00'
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
      code: '0x36600557005b734f8397904a3f3d6976ecd2dece2010d17e29561331611fe0527fe1fdb4b4cc744daf0edc331c51663d8570c2d39ccf544f890da89bd44e4bc70d610000527f5a223e7200000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073273567205659bc007124e228ed8505aa025bac005af161200052611fe051734f8397904a3f3d6976ecd2dece2010d17e2956133103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'a third party''s refund pays the stored bettor 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b734f8397904a3f3d6976ecd2dece2010d17e29561331611fe0527fe1fdb4b4cc744daf0edc331c51663d8570c2d39ccf544f890da89bd44e4bc70d610000527f5a223e7200000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073273567205659bc007124e228ed8505aa025bac005af161200052611fe051734f8397904a3f3d6976ecd2dece2010d17e2956133103612020526040612000f3'
    '0x4f8397904a3f3d6976ecd2dece2010d17e295613':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x4f8397904a3f3d6976ecd2dece2010d17e295613'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x273567205659bc007124e228ed8505aa025bac00']
  is: 1617243834134793822
  says: 'the contract holds 1.6172 ETH'
  for: [evidence-2, whose, notes]
- id: frees
  source: '0x273567205659bc007124e228ed8505aa025bac00'
  file: FckDice.sol
  line: 461
  has: 'lockedInBets -= uint128(diceWinAmount);'
  says: 'a refund releases the bet''s locked amount before the send'
  for: [what, justification, notes]
- id: withdraw
  source: '0x273567205659bc007124e228ed8505aa025bac00'
  file: FckDice.sol
  line: 194
  has: 'jackpotSize + lockedInBets + withdrawAmount <= address(this).balance'
  says: 'withdrawFunds keeps back only the jackpot and the locked bets'
  for: [what, justification, notes]
- id: owner1
  call: '0x273567205659bc007124e228ed8505aa025bac00'
  fn: owner1()(address)
  is: '0x04f87645ca7ea324800bff5996361ac9060ecde8'
  says: 'the owner1 is 0x04f87645, not the bettor'
  for: [notes]
- id: owner2
  call: '0x273567205659bc007124e228ed8505aa025bac00'
  fn: owner2()(address)
  is: '0x3362a2d61ec7a4a90d0c0af9a56def3992f295c8'
  says: 'the owner2 is 0x3362a2d6, not the bettor'
  for: [notes]
- id: withdrawer
  call: '0x273567205659bc007124e228ed8505aa025bac00'
  fn: withdrawer()(address)
  is: '0x64b3202ceb73cf195a48d7dc2567c6fe3ec1db52'
  says: 'the withdrawer is 0x64b3202c, not the bettor'
  for: [notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000000000000000000014044a40646e872fed563911acc7076f3a4a9ad40000000000000000000000003afd629c1ba654674eba9fa782267cb58fe0e19d00000000000000000000000042055510bd01364ec11b1daee53382d4d0291fd000000000000000000000000059c0317bc19d0d582928724491d928dfbbcf68f70000000000000000000000007bd3b5215a55b97dc6e37e9df37d943c17e419450000000000000000000000008485f2d819cdb9e710c48e67fb27313cf207e41d000000000000000000000000a63f3308aac19fa7cc2c826ff35ce31d1f897bff000000000000000000000000ca6627a87f01b9f3f61c8d0cf693fed6586d3885000000000000000000000000ddf4793712e33cea8c44d8648b40d845869a53bf000000000000000000000000e969b08a8e63f7707f365b5340fd9ba9b18d7e7b000000000000000000000000ebcd4939199a42da699a936a8fa7619bc667d0be'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x5f5f5b80361460385780353f7f5e4eca665ded63e18354870ebe209be6b47780e5642d66b9418c313aac06656b14909101906020016002565b505f5260205ff3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: 'the 11 other listed addresses have this contract''s code hash'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: refundBet is open to anyone; it frees lockedInBets (461) and sends by unchecked send (489); withdrawFunds keeps back only jackpot and locked bets (194): funds-loss per the lead"
  claims: "b53e44834d8a28fca7e2b608bdadc0c41c6d6f01b1c893ef4396654f346a7e43"
- who: "skylenet:T-01a2a44f-9036-71a9-b286-436f61132fd2, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundBet clears an expired bet, releases its locked amount and sends the stake with an unchecked 2,300-gas send; the coded-recipient and house-withdrawal paths hold, and the 11-address check backs the family count."
  claims: "07da817f1ab9285f37f3d21729716392bf82d2bfcb3fa905d05ba448d2864593"
related: []
---

## What happens

FckDice takes bets that the house settles. Once a bet has expired, anyone can call refundBet, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes, the stake is no longer owed, and the house can withdraw it.

## Evidence

- [refundBet](https://etherscan.io/address/0x273567205659bc007124e228ed8505aa025bac00#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0x273567205659bc007124e228ed8505aa025bac00#code) holds 1.6172 ETH. An expired bet of 0.1 ETH by 0x4f839790 can be refunded now.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 338). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 489) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. Refusing it frees the stake for the house: lockedInBets drops first (line 461), and withdrawFunds checks only the jackpot and the locked bets (line 194). settleBet pays a win the same way.

At the block: balance 1.6172 ETH. The simulated bet is 0.1 ETH from 0x4f8397904a3f3d6976ecd2dece2010d17e295613 (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The refund needs nobody at the house.

### Checks

- Header facts: this address alone, at block 26,660,000. Eleven other addresses run this code (`other-copies`).
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Read at the block: the bettor is none of owner1 and owner2 and withdrawer, so a refused refund goes to someone else.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: anyone can refund its expired bets, and a refused refund is not kept.
- 2026-12-22: #4578: re-rated funds-loss on the lead's ruling (14:55 on #4578): a refused refund is freed for the house to withdraw (lines 461 and 194); the count of open bets is cut to the bet the push runs back.
- 2026-12-22: #4578: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-23: #4546: `copies` is 12, and the family has a list; three stopped copies have no card.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
