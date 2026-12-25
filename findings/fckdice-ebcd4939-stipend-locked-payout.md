---
id: fckdice-ebcd4939-stipend-locked-payout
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
  address: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  name: FckDice
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xebcd4939199a42da699a936a8fa7619bc667d0be#code
  proxy_of: null
  copies: 12
  family: '0x5e4eca665ded63e18354870ebe209be6b47780e5642d66b9418c313aac06656b'
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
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
  source: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  file: FckDice.sol
  line: 338
  has: bet.gambler = msg.sender;
  says: the payee is stored when it pays in
  for:
  - what
  - evidence-1
- id: push
  source: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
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
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0xe1fdb4b40000000000000000000000000000000000000000000000000000000000003039'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x5f5f5f5f7f000000000000000000000000000000000000000000000000002386f26fc1000073ebcd4939199a42da699a936a8fa7619bc667d0be5af150734f8397904a3f3d6976ecd2dece2010d17e29561331611fe052365f5f375f5f365f5f73ebcd4939199a42da699a936a8fa7619bc667d0be5af15f52611fe051734f8397904a3f3d6976ecd2dece2010d17e295613310360205260405ff3'
    '0xebcd4939199a42da699a936a8fa7619bc667d0be':
      stateDiff:
        '0xf159df4bdbdc93ef5344811baac240fe99a696109fe325fa95f1f19a2008c139': '0x4f8397904a3f3d6976ecd2dece2010d17e29561361640000002386f26fc10000'
        '0xf159df4bdbdc93ef5344811baac240fe99a696109fe325fa95f1f19a2008c13a': '0x000000000000000000000000000000000000000000000000000000000195e240'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000002386f26fc1000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: with 0.01 ETH sent in and one expired 0.01 ETH bet in storage, a third party's refund pays that bettor 0.01
    ETH
  for:
  - evidence-1
  - justification
  - what
  - action
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0xe1fdb4b40000000000000000000000000000000000000000000000000000000000003039'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x5f5f5f5f7f000000000000000000000000000000000000000000000000002386f26fc1000073ebcd4939199a42da699a936a8fa7619bc667d0be5af150734f8397904a3f3d6976ecd2dece2010d17e29561331611fe052365f5f375f5f365f5f73ebcd4939199a42da699a936a8fa7619bc667d0be5af15f52611fe051734f8397904a3f3d6976ecd2dece2010d17e295613310360205260405ff3'
    '0xebcd4939199a42da699a936a8fa7619bc667d0be':
      stateDiff:
        '0xf159df4bdbdc93ef5344811baac240fe99a696109fe325fa95f1f19a2008c139': '0x4f8397904a3f3d6976ecd2dece2010d17e29561361640000002386f26fc10000'
        '0xf159df4bdbdc93ef5344811baac240fe99a696109fe325fa95f1f19a2008c13a': '0x000000000000000000000000000000000000000000000000000000000195e240'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000002386f26fc1000000000000000000000000000000000000'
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
  - '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-2
  - notes
- id: frees
  source: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  file: FckDice.sol
  line: 461
  has: lockedInBets -= uint128(diceWinAmount);
  says: a refund releases the bet's locked amount before the send
  for:
  - what
  - justification
  - notes
- id: withdraw
  source: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  file: FckDice.sol
  line: 194
  has: jackpotSize + lockedInBets + withdrawAmount <= address(this).balance
  says: withdrawFunds keeps back only the jackpot and the locked bets
  for:
  - what
  - justification
  - notes
- id: owner1
  call: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  fn: owner1()(address)
  is: '0x04f87645ca7ea324800bff5996361ac9060ecde8'
  says: the owner1 is 0x04f87645, not the stand-in bettor
  for:
  - notes
- id: owner2
  call: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  fn: owner2()(address)
  is: '0x3362a2d61ec7a4a90d0c0af9a56def3992f295c8'
  says: the owner2 is 0x3362a2d6, not the stand-in bettor
  for:
  - notes
- id: withdrawer
  call: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  fn: withdrawer()(address)
  is: '0x64b3202ceb73cf195a48d7dc2567c6fe3ec1db52'
  says: the withdrawer is 0x64b3202c, not the stand-in bettor
  for:
  - notes
- id: bet-open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x403a0a7800000000000000000000000000000000000000000000000000000000000000610000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000196cd040000000000000000000000000000000000000000000000000000000000003039702e93bdc5f92933a50e850934660afd7bf062c96d33402ac44dea5baadf9b4150b76ed521f86e9a7f9c48c4da7c5a7ae1e421e58b7dccc3286946dbe1c36f380000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x365f5f375f5f365f7f000000000000000000000000000000000000000000000000002386f26fc1000073ebcd4939199a42da699a936a8fa7619bc667d0be5af15f5260205ff3'
    '0xebcd4939199a42da699a936a8fa7619bc667d0be':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000973025045aeddd82efe090506437a3118c7bcbfe'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a test key as the house's bet signer, placeBet accepts a 0.01 ETH bet at the block
  for:
  - evidence-2
  - what
- id: bet-signed
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x403a0a7800000000000000000000000000000000000000000000000000000000000000610000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000196cd040000000000000000000000000000000000000000000000000000000000003039702e93bdc5f92933a50e850934660afd7bf062c96d33402ac44dea5baadf9b4150b76ed521f86e9a7f9c48c4da7c5a7ae1e421e58b7dccc3286946dbe1c36f380000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x365f5f375f5f365f7f000000000000000000000000000000000000000000000000002386f26fc1000073ebcd4939199a42da699a936a8fa7619bc667d0be5af15f5260205ff3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same bet fails with the house''s own signer stored: that key must sign each bet'
  for:
  - notes
- id: locked
  call: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  fn: lockedInBets()(uint256)
  is: 0
  says: no bet is locked in the contract at the block
  for:
  - evidence-2
  - notes
- id: jackpot
  call: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
  fn: jackpotSize()(uint128)
  is: 0
  says: the jackpot pot is empty
  for:
  - notes
- id: running
  call: '0xebcd4939199a42da699a936a8fa7619bc667d0be'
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
- id: sibling-code
  code: '0xa63f3308aac19fa7cc2c826ff35ce31d1f897bff'
  is: contract
  bytes: 8978
  says: the other carded FckDice copy has the same code size
  for:
  - notes
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a427-3d30-70a0-86f1-a520dcc74300, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundBet is permissionless, clears the bet and pays by unchecked send; a test-key bet is accepted, and the refund pays a plain payee but nothing to code needing over 2,300 gas."
  claims: "5984324f1defd4a19f64aa8ac37ab78664bfff5f996d60952a3b595998ae449a"
related:
- fckdice-27356720-stipend-locked-payout
---

## What happens

FckDice takes bets that the house settles. Once a bet has expired, anyone can call refundBet, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes, the stake is no longer owed, and the house can withdraw it.

## Evidence

- [refundBet](https://etherscan.io/address/0xebcd4939199a42da699a936a8fa7619bc667d0be#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0xebcd4939199a42da699a936a8fa7619bc667d0be#code) holds no ETH and has no open bet. The game is not stopped: it still accepts a bet that the house's key signs.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 338). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 489) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. Refusing it frees the stake for the house: lockedInBets drops first (line 461), and withdrawFunds checks only the jackpot and the locked bets (line 194). settleBet pays a win the same way.

At the block: no ETH, an empty jackpot and no open bet. The game is dormant, not closed: stopped is false, and with a test key in the signer's slot (slot 4) and its signature, a 0.01 ETH bet is accepted. With the stored signer the same bet is refused, so a new bet needs the house's key. The simulated refund first sends the contract 0.01 ETH and puts one expired 0.01 ETH bet in storage (slot 6's mapping) for 0x4f8397904a3f3d6976ecd2dece2010d17e295613, an account with no code. The bettor can call refundBet itself, but anyone else can call it first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender, at 30M gas: the refund pays the stand-in bettor while it has no code, and nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Read at the block: the stand-in bettor is none of owner1 and owner2 and withdrawer, so a refused refund goes to someone else.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4546: filed as a dormant copy of fckdice-27356720 on the lead's ruling (#209, 16:32): it still takes bets.
- 2026-12-23: #4886: confirmed against fckdice-27356720 and fckdice-a63f3308: the same runtime code; at 30M gas a test-key bet is accepted, and a refund pays a plain payee but not a coded one.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
