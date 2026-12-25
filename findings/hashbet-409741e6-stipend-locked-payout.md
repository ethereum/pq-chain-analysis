---
id: hashbet-409741e6-stipend-locked-payout
format: 2
title: "HashBet pays wins and refunds only by transfers a coded player can't take"
status: confirmed
severity: INFORMATIONAL
justification: "The oracle pays a win and any account can refund, by transfer; a coded player gets neither and its stake locks."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x409741e6a15c1b7f9f54ebf877a917296a635a06"
  name: "HashBet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x409741e6a15c1b7f9f54ebf877a917296a635a06#code
  proxy_of:
  copies: 2
  family: '0xf0df28664081fb0703e181227011ea4c318e7780c2a90e57987a38aa5fe6088a'
  upgradeable: "no"
  admin: "0xecccb43f75ec3acab285bbad5bab79a8d8e161c2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the account you play with free of code that can't take 2,300 gas until you are paid; no function lets you claim."
evidence_level: source
checks:
- id: entry
  selector: '0x409741e6a15c1b7f9f54ebf877a917296a635a06'
  fn: rawFulfillRandomWords(uint256,uint256[])
  says: the code has the oracle's callback
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b6020611fc060006000670de0b6b3a764000073409741e6a15c1b7f9f54ebf877a917296a635a065af16120005273409741e6a15c1b7f9f54ebf877a917296a635a066000527f1fe543e3000000000000000000000000000000000000000000000000000000006020527c01000000000000000000000000000000000000000000000000000000006040527c40000000000000000000000000000000000000000000000000000000006060527c01000000000000000000000000000000000000000000000000000000006080527c010000000000000000000000000000000000000000000000000000000060a05273121212121212121212121212121212121212121231611fe0526020611fc060a460006000735a861794b927983406fce1d062e00b9368d97df65af161200052611fe0517312121212121212121212121212121212121212123103612020526040612000f3'
    '0x5a861794b927983406fce1d062e00b9368d97df6':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x409741e6a15c1b7f9f54ebf877a917296a635a06':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000045a2189d990000'
        '0x7e7fa33969761a458e04f477e039a608702b4f924981d6653935a8319a08ad7b': '0x000000000000000000000000000000000000000000000000000000006b25a907'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6c': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6d': '0x0000000000000000000000000000000000000000000000000000000000010102'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6e': '0x000000000000000000000000000000000000000000000000000000000196cc96'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6f': '0x0000000000000000000000001212121212121212121212121212121212121212'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff71': '0x0000000000000000000000000000000000000000000000000045a2189d990000'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff74': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000045a2189d990000'
  says: 1 ETH funds the house, and with a winning bet stored the oracle's callback pays the player 0.0196 ETH
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b6020611fc060006000670de0b6b3a764000073409741e6a15c1b7f9f54ebf877a917296a635a065af16120005273409741e6a15c1b7f9f54ebf877a917296a635a066000527f1fe543e3000000000000000000000000000000000000000000000000000000006020527c01000000000000000000000000000000000000000000000000000000006040527c40000000000000000000000000000000000000000000000000000000006060527c01000000000000000000000000000000000000000000000000000000006080527c010000000000000000000000000000000000000000000000000000000060a05273121212121212121212121212121212121212121231611fe0526020611fc060a460006000735a861794b927983406fce1d062e00b9368d97df65af161200052611fe0517312121212121212121212121212121212121212123103612020526040612000f3'
    '0x5a861794b927983406fce1d062e00b9368d97df6':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x1212121212121212121212121212121212121212':
      code: '0x5f545f555f5ff3'
    '0x409741e6a15c1b7f9f54ebf877a917296a635a06':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000045a2189d990000'
        '0x7e7fa33969761a458e04f477e039a608702b4f924981d6653935a8319a08ad7b': '0x000000000000000000000000000000000000000000000000000000006b25a907'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6c': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6d': '0x0000000000000000000000000000000000000000000000000000000000010102'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6e': '0x000000000000000000000000000000000000000000000000000000000196cc96'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6f': '0x0000000000000000000000001212121212121212121212121212121212121212'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff71': '0x0000000000000000000000000000000000000000000000000045a2189d990000'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff74': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same once that account has code that needs more than 2,300 gas: the callback reverts and nothing reaches it'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: still-open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b602061200060006000670de0b6b3a764000073409741e6a15c1b7f9f54ebf877a917296a635a065af1507ff87aba30000000000000000000000000000000000000000000000000002386f26000527f6fc10000000000000000000000000000000000000000000000000000000000006020527c01000000000000000000000000000000000000000000000000000000006040527c0200000000000000000000000000000000000000000000000000000000606052600060805260206120206084600066470de4df82000073409741e6a15c1b7f9f54ebf877a917296a635a065af1507f973a814e00000000000000000000000000000000000000000000000000000000600052602061204060046000600073409741e6a15c1b7f9f54ebf877a917296a635a065af1506060612000f3'
    '0x514910771af9ca656af840dff83e8264ecf986ca':
      stateDiff:
        '0xc0ea459dd7da36ac3cb9d336bccddf03ba0548b841bded01fae8b4f15bbf3320': '0x0000000000000000000000000000000000000000000000001bc16d674ec80000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: 'once 1 ETH and 2 LINK are sent in, which any account can do, a bet is accepted: the bet count goes to 1'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x409741e6a15c1b7f9f54ebf877a917296a635a06'
  fn: owner()(address)
  is: '0xecccb43f75ec3acab285bbad5bab79a8d8e161c2'
  says: the owner is 0xecccb43f
  for:
  - evidence-2
  - notes
- id: count
  call: '0x409741e6a15c1b7f9f54ebf877a917296a635a06'
  fn: requestCounter()(uint256)
  is: 0
  says: no bet has been placed
  for:
  - evidence-2
  - notes
- id: locked
  call: '0x409741e6a15c1b7f9f54ebf877a917296a635a06'
  fn: lockedInBets()(uint256)
  is: 0
  says: nothing is set aside
  for:
  - notes
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x409741e6a15c1b7f9f54ebf877a917296a635a06'
  is: 0
  says: the contract holds no LINK
  for:
  - evidence-2
  - notes
- id: wrapper-sub
  call: '0x5a861794b927983406fce1d062e00b9368d97df6'
  fn: SUBSCRIPTION_ID()(uint64)
  is: 383
  says: the oracle's wrapper uses subscription 383
  for:
  - notes
- id: wrapper-state
  call: '0x5a861794b927983406fce1d062e00b9368d97df6'
  fn: s_configured()(bool)
  is: true
  says: the oracle's wrapper is configured
  for:
  - notes
- id: wrapper-enabled
  call: '0x5a861794b927983406fce1d062e00b9368d97df6'
  fn: s_disabled()(bool)
  is: false
  says: the oracle's wrapper is not disabled
  for:
  - notes
- id: wrapper-funds
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args:
  - 383
  is:
  - 40501935590478089160337
  - 1606
  - '0x5a861794b927983406fce1d062e00b9368d97df6'
  - - '0x5a861794b927983406fce1d062e00b9368d97df6'
  says: the wrapper's subscription holds 40,501.9 LINK
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x409741e6a15c1b7f9f54ebf877a917296a635a06'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7370300d32065534a0fa50134506bb232ab6db97e33f73409741e6a15c1b7f9f54ebf877a917296a635a063f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x70300d32, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a441-e0b1-73cb-98cd-e58d8befd9de, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks show no bet placed yet a bet is accepted once ETH and LINK are in, and the oracle's callback pays 0.0196 ETH by transfer while a coded player gets nothing; the code hash matches the confirmed card's."
  claims: "f2190b0ae84c21b6f4ef08bfe7c28d519fcc48c114bd6d4327d5400a618117ae"
related: []
---

## What happens

This unused HashBet takes bets once it holds ETH and LINK, which anyone can send. Chainlink's callback pays a win with transfer. If the player's account has code that can't take the 2,300-gas stipend, the callback reverts, and so does the refund an hour later. The stake stays locked.

## Evidence

- [settleBetCommon](https://etherscan.io/address/0x409741e6a15c1b7f9f54ebf877a917296a635a06#code) runs only in the callback from Chainlink's wrapper and pays the player stored for the bet with transfer.
- [The contract](https://etherscan.io/address/0x409741e6a15c1b7f9f54ebf877a917296a635a06#code) holds no ETH and no LINK at the block; any account can send both, and it then accepts a bet.

## Reviewer notes

### Mechanism

placeBet, open to any account, asks Chainlink VRF v2 for a number through its wrapper, stores the player and sets the possible win aside in lockedInBets. The callback, within an hour, pays a win. A refusal reverts it, and it is not repeated. After an hour refundBet is open to any account; it returns the stake with transfer too, so it reverts as well. withdrawFunds, for the owner, leaves lockedInBets in the contract.

Dormant: a bet needs ETH to cover the win and LINK to pay the oracle. Any account can send both; the owner has no switch that closes it. The contract runs the code of 0x70300d32065534a0fa50134506bb232ab6db97e3, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: verified; the path was read in it.
- Executed as read-only calls, with stand-ins for the accounts that act. 1 ETH is sent in, one winning bet of a stand-in player is stored, and the wrapper's callback runs. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: another payment of a refused bet: none; the owner can withdraw only what is not set aside.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
