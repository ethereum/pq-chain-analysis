---
id: kingofthehill-fc67bd30-stipend-locked-payout
format: 2
title: 'KingOfTheHill pays its winners only by sends the next caller triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The next call pays the kings by unchecked send; a coded king is cleared unpaid and its share stays in the pot.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xfc67bd301a4c698b461e5e9f26eab60d230b77a4"
  name: "KingOfTheHill"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc67bd301a4c698b461e5e9f26eab60d230b77a4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 600
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before you play, keep your account free of code that can''t take 2,300 gas; the game has no other way to pay you.'
evidence_level: source
checks:
- id: record
  source: '0xfc67bd301a4c698b461e5e9f26eab60d230b77a4'
  file: KingOfTheHill.sol
  line: 23
  has: 'king = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xfc67bd301a4c698b461e5e9f26eab60d230b77a4'
  file: KingOfTheHill.sol
  line: 12
  has: 'if (king != 0) king.send(pot * 6 / 10);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7371744de37e18561c508082ea27aee707190c429b31611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073fc67bd301a4c698b461e5e9f26eab60d230b77a45af161200052611fe0517371744de37e18561c508082ea27aee707190c429b3103612020526040612000f3'
    '0xfc67bd301a4c698b461e5e9f26eab60d230b77a4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000071744de37e18561c508082ea27aee707190c429b'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000000000000000000000000000000000006b230607'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000354a6ba7a180000'
  says: 'with a finished game in storage, a third party''s call pays the king 0.24 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7371744de37e18561c508082ea27aee707190c429b31611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073fc67bd301a4c698b461e5e9f26eab60d230b77a45af161200052611fe0517371744de37e18561c508082ea27aee707190c429b3103612020526040612000f3'
    '0xfc67bd301a4c698b461e5e9f26eab60d230b77a4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000071744de37e18561c508082ea27aee707190c429b'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000000000000000000000000000000000006b230607'
    '0x71744de37e18561c508082ea27aee707190c429b':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: king
  storage: '0xfc67bd301a4c698b461e5e9f26eab60d230b77a4'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'nobody is king'
  for: [evidence-2, notes]
- id: clock
  storage: '0xfc67bd301a4c698b461e5e9f26eab60d230b77a4'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no game is running'
  for: [evidence-2, notes]
- id: price
  storage: '0xfc67bd301a4c698b461e5e9f26eab60d230b77a4'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 'the next game starts at 1 ETH'
  for: [evidence-2, notes]
- id: player-code
  code: '0x71744de37e18561c508082ea27aee707190c429b'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xfc67bd301a4c698b461e5e9f26eab60d230b77a4']
  is: 400000000000000000
  says: 'the contract holds 0.4 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fallback pays king and previous king by unchecked send and clears them; nobody is king now and the pot is 0.4 ETH; checks pass at block 26,660,000."
  claims: "c2096f7f0230287817c22761cbbc448b824584eeabc7b34aeb1ce1418db9bddc"
related: []
---

## What happens

KingOfTheHill takes rising payments for the title of king. A day after the last one, the next call by anyone sends the king 60% of the pot and the previous king 20%. A king whose account has code that can't take the 2,300-gas stipend is cleared unpaid and its share stays.

## Evidence

- [The fallback](https://etherscan.io/address/0xfc67bd301a4c698b461e5e9f26eab60d230b77a4#code) pays both kings with unchecked sends in the next caller's transaction and clears them either way.
- [The contract](https://etherscan.io/address/0xfc67bd301a4c698b461e5e9f26eab60d230b77a4#code) holds 0.4 ETH from its last game. Nobody is king now; the next payment of 1 ETH starts a new game.

## Reviewer notes

### Mechanism

the fallback stores msg.sender as king when it pays at least the price (line 23). Once a day has passed since the last payment, the next call sends the king 60% of the pot (line 12) and the previous king 20%, checks neither result, and clears both. A send to an account whose code needs more than 2,300 gas fails and that king is forgotten; its share stays for the next game.

At the block: king, previous king and lastTime are 0, price 1 ETH, balance 0.4 ETH. Dormant: nothing is owed to anyone until someone pays 1 ETH, which is open to all. The only player so far was 0x71744de3 (no code), the deployer.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the caller and storage set as two days after a payment by the last real player: the call pays the king while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a withdraw or an owner rescue: neither exists.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
