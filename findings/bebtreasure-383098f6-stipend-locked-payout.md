---
id: bebtreasure-383098f6-stipend-locked-payout
format: 2
title: 'BebTreasure pays its winner only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner draws and pays, by transfer; a coded winner makes the draw revert and can''t claim the prize.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x383098f60e9d91a4a8a408644e74f33ed9155239"
  name: "BebTreasure"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x383098f60e9d91a4a8a408644e74f33ed9155239#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfcbec1643a847e1fb0cdbb7673261e2b364d0d27"
value:
  usd: 150
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed payout owed; until then the owner can withdraw the ETH and repay a player by hand.'
evidence_level: source
checks:
- id: record
  source: '0x383098f60e9d91a4a8a408644e74f33ed9155239'
  file: BebTreasure.sol
  line: 64
  has: 'minersArray.push(_addr);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x383098f60e9d91a4a8a408644e74f33ed9155239'
  file: BebTreasure.sol
  line: 88
  has: 'winAddress.transfer(1 ether);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x15cd311cc375eb14828ffe73d3dbf95386009d530ac202eb7b4c909b05ec8416'
  to: '0x383098f60e9d91a4a8a408644e74f33ed9155239'
  ok: true
  says: 'the real payout, in block 8,610,470'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xfcbec1643a847e1fb0cdbb7673261e2b364d0d27'
  data: '0x00000000'
  from: '0xfcbec1643a847e1fb0cdbb7673261e2b364d0d27'
  at: 8610469
  override:
    '0xfcbec1643a847e1fb0cdbb7673261e2b364d0d27':
      code: '0x3415600657005b7386672b33ca6723d6da4a5cb69901f909824bdcfa31611fe0527f2c3b2ac500000000000000000000000000000000000000000000000000000000610000527f0000001a00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073383098f60e9d91a4a8a408644e74f33ed91552395af161200052611fe0517386672b33ca6723d6da4a5cb69901f909824bdcfa3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 'the owner''s openTreasure pays the winner 1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xfcbec1643a847e1fb0cdbb7673261e2b364d0d27'
  data: '0x00000000'
  from: '0xfcbec1643a847e1fb0cdbb7673261e2b364d0d27'
  at: 8610469
  override:
    '0xfcbec1643a847e1fb0cdbb7673261e2b364d0d27':
      code: '0x3415600657005b7386672b33ca6723d6da4a5cb69901f909824bdcfa31611fe0527f2c3b2ac500000000000000000000000000000000000000000000000000000000610000527f0000001a00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073383098f60e9d91a4a8a408644e74f33ed91552395af161200052611fe0517386672b33ca6723d6da4a5cb69901f909824bdcfa3103612020526040612000f3'
    '0x86672b33ca6723d6da4a5cb69901f909824bdcfa':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0x383098f60e9d91a4a8a408644e74f33ed9155239'
  slot: '0x0'
  is: '0x000000000000000000000000fcbec1643a847e1fb0cdbb7673261e2b364d0d27'
  says: 'the owner is 0xfcbec164'
  for: [justification, evidence-1, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x383098f60e9d91a4a8a408644e74f33ed9155239']
  is: 100000000000000000
  says: 'the contract holds 0.1 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openTreasure is owner-only and pays the stored winner 1 ETH by transfer; push pays, coded winner reverts; balance 0.1 ETH is the owner's prize pool; last draw 8,610,470."
  claims: "9cb9ec559824e9adcffe14e9134353e46603d59da13e6006d5b873ac63253344"
related: []
---

## What happens

Players buy shares of a draw in BebTreasure with a token, and its owner's openTreasure call picks a winner and sends it 1 ETH with transfer. If the winner's account has code that can't take the 2,300-gas stipend, the draw reverts, and the winner can't claim the prize.

## Evidence

- [openTreasure](https://etherscan.io/address/0x383098f60e9d91a4a8a408644e74f33ed9155239#code) is for the owner alone; it picks a stored player and pays it with transfer, so a refusal reverts the draw.
- [The contract](https://etherscan.io/address/0x383098f60e9d91a4a8a408644e74f33ed9155239#code) holds 0.1 ETH, less than one prize: the owner has to add ETH before the next draw. It can also withdraw the ETH.

## Reviewer notes

### Mechanism

treasure stores the caller for the shares it buys (line 64). Once all shares are sold, openTreasure, only for the owner, picks one from the block's difficulty and sends its holder 1 ETH (line 88). A refusal reverts the draw; the owner can draw again and may hit another player.

The owner's path: withdrawAmount, only the owner 0xfcbec164, sends ETH to the owner, who could repay a winner by hand. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.1 ETH. The last draw was in block 8,610,470. Dormant: the owner has to fund and open the next one.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 8,610,470), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
