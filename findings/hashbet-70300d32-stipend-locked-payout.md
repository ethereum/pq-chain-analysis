---
id: hashbet-70300d32-stipend-locked-payout
format: 2
title: 'HashBet pays wins and refunds only by transfers a coded player can''t take'
status: confirmed
severity: INFORMATIONAL
justification: 'The oracle pays a win and any account can refund, by transfer; a coded player gets neither and its stake locks.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x70300d32065534a0fa50134506bb232ab6db97e3"
  name: "HashBet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x70300d32065534a0fa50134506bb232ab6db97e3#code
  proxy_of:
  copies: 2
  family: '0xf0df28664081fb0703e181227011ea4c318e7780c2a90e57987a38aa5fe6088a'
  upgradeable: "no"
  admin: "0x1096e52027b92bc61f76a06a7272f8786a70dbb9"
value:
  usd: 195
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0x70300d32065534a0fa50134506bb232ab6db97e3'
  file: contracts/HashBet.sol
  line: 292
  has: 'gambler: payable(msgSender),'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x70300d32065534a0fa50134506bb232ab6db97e3'
  file: contracts/HashBet.sol
  line: 415
  has: 'gambler.transfer(bet.winAmount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x70300d32065534a0fa50134506bb232ab6db97e3'
  data: '0x1fe543e30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5a861794b927983406fce1d062e00b9368d97df6'
  override:
    '0x70300d32065534a0fa50134506bb232ab6db97e3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000045a2189d990000'
        '0x7e7fa33969761a458e04f477e039a608702b4f924981d6653935a8319a08ad7b': '0x000000000000000000000000000000000000000000000000000000006b25a907'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6c': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6d': '0x0000000000000000000000000000000000000000000000000000000000010102'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6e': '0x000000000000000000000000000000000000000000000000000000000196cc96'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6f': '0x0000000000000000000000001212121212121212121212121212121212121212'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff71': '0x0000000000000000000000000000000000000000000000000045a2189d990000'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff74': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'with a stored winning bet, the callback pays the player'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x70300d32065534a0fa50134506bb232ab6db97e3'
  data: '0x1fe543e30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5a861794b927983406fce1d062e00b9368d97df6'
  override:
    '0x70300d32065534a0fa50134506bb232ab6db97e3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000045a2189d990000'
        '0x7e7fa33969761a458e04f477e039a608702b4f924981d6653935a8319a08ad7b': '0x000000000000000000000000000000000000000000000000000000006b25a907'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6c': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6d': '0x0000000000000000000000000000000000000000000000000000000000010102'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6e': '0x000000000000000000000000000000000000000000000000000000000196cc96'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff6f': '0x0000000000000000000000001212121212121212121212121212121212121212'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff71': '0x0000000000000000000000000000000000000000000000000045a2189d990000'
        '0x8fa6efc3be94b5b348b21fea823fe8d100408cee9b7f90524494500445d8ff74': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x1212121212121212121212121212121212121212':
      code: '0x60005460005560006000f3'
  reverts: true
  says: 'the same with code at that account that needs more than 2,300 gas: the callback reverts'
  for: [evidence-1, justification, what, action]
- id: bets
  call: '0x70300d32065534a0fa50134506bb232ab6db97e3'
  fn: requestCounter()(uint256)
  is: 0
  says: 'no bet has been placed'
  for: [evidence-2, notes]
- id: locked
  call: '0x70300d32065534a0fa50134506bb232ab6db97e3'
  fn: lockedInBets()(uint256)
  is: 0
  says: 'nothing is set aside'
  for: [notes]
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args: ['0x70300d32065534a0fa50134506bb232ab6db97e3']
  is: 2001410000000000000
  says: 'the contract holds 2 LINK'
  for: [evidence-2]
- id: owner
  call: '0x70300d32065534a0fa50134506bb232ab6db97e3'
  fn: owner()(address)
  is: '0x1096e52027b92bc61f76a06a7272f8786a70dbb9'
  says: 'the owner is 0x1096e520'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x70300d32065534a0fa50134506bb232ab6db97e3']
  is: 120000000000000000
  says: 'the contract holds 0.12 ETH'
  for: [evidence-2, whose, notes]
- id: wrapper-sub
  call: '0x5a861794b927983406fce1d062e00b9368d97df6'
  fn: SUBSCRIPTION_ID()(uint64)
  is: 383
  says: 'the oracle''s wrapper uses subscription 383'
  for: [notes]
- id: wrapper-state
  call: '0x5a861794b927983406fce1d062e00b9368d97df6'
  fn: s_configured()(bool)
  is: true
  says: 'the oracle''s wrapper is configured'
  for: [notes]
- id: wrapper-enabled
  call: '0x5a861794b927983406fce1d062e00b9368d97df6'
  fn: s_disabled()(bool)
  is: false
  says: 'the oracle''s wrapper is not disabled'
  for: [notes]
- id: wrapper-funds
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [383]
  is: [40501935590478089160337, 1606, '0x5a861794b927983406fce1d062e00b9368d97df6', ['0x5a861794b927983406fce1d062e00b9368d97df6']]
  says: 'the wrapper''s subscription holds 40,501.9 LINK'
  for: [notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7370300d32065534a0fa50134506bb232ab6db97e33f73409741e6a15c1b7f9f54ebf877a917296a635a063f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '1 other address has this contract''s code hash'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e26-699c-76e3-beaf-c64f7d5f23fa, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the wrapper callback pays the stored player and reverts once it has code; refundBet uses the same transfer and withdrawFunds leaves lockedInBets."
  claims: "f10e62ecd9989e4d26f5952162bb188c1534c06cdaacd1f08f3bc13a7c46b8cc"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0x409741e6 have the parent's code hash at block 26,660,000 (other-copies); the push and wrapper checks still pass."
  claims: "d3fed7b8a22d100628a6d4725d931f939a47aa2478cddd210a2ffa0b3392fcd4"
related: []
---

## What happens

HashBet takes bets in ETH that Chainlink's callback settles and pays with transfer. If the player's account has code that can't take the 2,300-gas stipend, a winning bet can't be settled. The refund open an hour later uses the same transfer, so the stake and the win stay locked.

## Evidence

- [settleBetCommon](https://etherscan.io/address/0x70300d32065534a0fa50134506bb232ab6db97e3#code) runs only in the callback from Chainlink's wrapper and pays the player stored for the bet with transfer.
- [The contract](https://etherscan.io/address/0x70300d32065534a0fa50134506bb232ab6db97e3#code) holds 0.12 ETH and 2 LINK for the oracle, and placeBet is open to any account. No bet has been placed yet.

## Reviewer notes

### Mechanism

placeBet, open to any account, asks Chainlink VRF v2 for a number through its wrapper, stores the player (line 292) and sets the possible win aside in lockedInBets. The callback, within an hour, pays a win (line 415). A refusal reverts it, and it is not repeated. After an hour refundBet is open to any account; it returns the stake with transfer too, so it reverts as well. withdrawFunds, for the owner, leaves lockedInBets in the contract, so the stake and the win stay locked.

At the block: balance 0.12 ETH, no bet yet, owner 0x1096e520. A bet placed at the block in a simulation is accepted, so the oracle's wrapper still answers requests. The wrapper uses subscription 383, which holds 40,501.9 LINK, is configured and not disabled; the VRF v2 coordinator still answers (its last fulfilment was in block 26,428,818). The simulation stores a winning 0.01 ETH bet of a stand-in player and runs the wrapper's callback. The contract was created in September 2023 and has had no use since.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code (`other-copies`).
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block from the wrapper's address, with one winning bet of a stand-in player written into the contract's storage: the callback succeeds while the player has no code, and reverts once it has code that writes storage (over 2,300 gas).
- Ruled out: another payment of a refused bet: none; the owner can withdraw only what is not set aside.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-23: #4478: `copies` is 2: 0x409741e6 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
