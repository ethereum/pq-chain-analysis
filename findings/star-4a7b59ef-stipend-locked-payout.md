---
id: star-4a7b59ef-stipend-locked-payout
format: 2
title: 'Star pays its investors'' lottery only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner draws and pays the lottery, by transfer; a coded winner makes the draw revert and can''t claim.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4a7b59efa94626b5ce4842ced3303ca8afd789ac"
  name: "Star"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4a7b59efa94626b5ce4842ced3303ca8afd789ac#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 192
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0x4a7b59efa94626b5ce4842ced3303ca8afd789ac'
  file: Star.sol
  line: 253
  has: 'addresses.push(addr);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x4a7b59efa94626b5ce4842ced3303ca8afd789ac'
  file: Star.sol
  line: 306
  has: 'winnerAddress.transfer(getLotteryBalance());'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xfccea463709352717efa73fc71a83b9da3dc676309177da7f3f73ac732ec2b95'
  to: '0x4a7b59efa94626b5ce4842ced3303ca8afd789ac'
  ok: true
  says: 'the real payout, in block 6,615,019'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x2f4e909609834f98d310184431bc40aabda30502'
  data: '0x00000000'
  from: '0x2f4e909609834f98d310184431bc40aabda30502'
  at: 6615018
  override:
    '0x2f4e909609834f98d310184431bc40aabda30502':
      code: '0x3415600657005b735ef22b04c15594f3f25116322531e945fe9aaa0131611fe0527f5674a3ed00000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000734a7b59efa94626b5ce4842ced3303ca8afd789ac5af161200052611fe051735ef22b04c15594f3f25116322531e945fe9aaa013103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002b1da0b0fe8000'
  says: 'the owner''s runLottery pays the winner 0.0121 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x2f4e909609834f98d310184431bc40aabda30502'
  data: '0x00000000'
  from: '0x2f4e909609834f98d310184431bc40aabda30502'
  at: 6615018
  override:
    '0x2f4e909609834f98d310184431bc40aabda30502':
      code: '0x3415600657005b735ef22b04c15594f3f25116322531e945fe9aaa0131611fe0527f5674a3ed00000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000734a7b59efa94626b5ce4842ced3303ca8afd789ac5af161200052611fe051735ef22b04c15594f3f25116322531e945fe9aaa013103612020526040612000f3'
    '0x5ef22b04c15594f3f25116322531e945fe9aaa01':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: cycle
  call: '0x4a7b59efa94626b5ce4842ced3303ca8afd789ac'
  fn: isCycleFinish()(bool)
  is: true
  says: 'the cycle is finished'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4a7b59efa94626b5ce4842ced3303ca8afd789ac']
  is: 128097527980884518
  says: 'the contract holds 0.1281 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: runLottery is owner-only and pays the drawn investor by transfer; push pays 0.0121 ETH and coded winner reverts; cycle finished, owner can restartCycle; 0.1281 ETH held."
  claims: "53fbdb91c3ac295026b5eefdc779c9eafa6812d6d0391f5711bd415d58d3a9a1"
related: []
---

## What happens

Star, a 2018 investment scheme, sets aside part of each deposit for a lottery among its investors, and only its owner's runLottery call pays the winner with transfer. If the winner's account has code that can't take the 2,300-gas stipend, the draw reverts and it can't claim the prize.

## Evidence

- [runLottery](https://etherscan.io/address/0x4a7b59efa94626b5ce4842ced3303ca8afd789ac#code) is for the owner alone; it draws a stored investor and pays it with transfer, so a refusal reverts the draw.
- [The contract](https://etherscan.io/address/0x4a7b59efa94626b5ce4842ced3303ca8afd789ac#code) holds 0.1281 ETH. Its cycle is finished; the owner can start a new one with restartCycle.

## Reviewer notes

### Mechanism

Investors are stored when they deposit (line 253). runLottery, only for the owner, draws one and sends it the lottery pot (line 306); giveStellarReward pays the largest investor the same way. A refusal reverts the call; the owner can draw again and may hit another investor. Daily dividends are separate: an investor can also take its own by a transaction of its own.

At the block: the cycle is finished, which stops deposits and payouts, balance 0.1281 ETH. Dormant until the owner calls restartCycle. The replayed draw was in block 6,615,019 (October 2018).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 6,615,019), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none for the lottery.
- Ruled out: an owner rescue by hand: no function pays an address the owner names.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
