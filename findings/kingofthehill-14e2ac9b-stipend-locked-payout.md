---
id: kingofthehill-14e2ac9b-stipend-locked-payout
format: 2
title: 'KingOfTheHill pays its winner only by a transfer in the next entry'
status: confirmed
severity: INFORMATIONAL
justification: 'The next entry pays the last king by transfer; a coded king can''t be paid, and it stops the game with the pot inside.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f"
  name: "KingOfTheHill"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9f3ae1d603320980bd7fd79eb6df981d8a2a0e24"
value:
  usd: 150
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the last king''s account free of code that can''t take 2,300 gas until it is paid; no other function pays the pot.'
evidence_level: source
checks:
- id: record
  source: '0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f'
  file: KingOfTheHill.sol
  line: 35
  has: 'currentKing = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f'
  file: KingOfTheHill.sol
  line: 41
  has: 'currentKing.transfer(winnings);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73ff190c5f451b218456db6272952236b6c29f703331611fe0525f5f6100005f7f000000000000000000000000000000000000000000000000016345785d8a00007314e2ac9b6ca7bade21afdfa31b63708fc0b08d8f5af161200052611fe05173ff190c5f451b218456db6272952236b6c29f70333103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'a third party''s entry pays the last king 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73ff190c5f451b218456db6272952236b6c29f703331611fe0525f5f6100005f7f000000000000000000000000000000000000000000000000016345785d8a00007314e2ac9b6ca7bade21afdfa31b63708fc0b08d8f5af161200052611fe05173ff190c5f451b218456db6272952236b6c29f70333103612020526040612000f3'
    '0xff190c5f451b218456db6272952236b6c29f7033':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: king
  call: '0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f'
  fn: currentKing()(address)
  is: '0xff190c5f451b218456db6272952236b6c29f7033'
  says: 'the last king is 0xff190c5f'
  for: [evidence-2, notes]
- id: clock
  call: '0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f'
  fn: lastKing()(uint256)
  is: 1510845739
  says: 'the last entry was on 16 November 2017'
  for: [evidence-2, notes]
- id: king-code
  code: '0xff190c5f451b218456db6272952236b6c29f7033'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f']
  is: 100000000000000000
  says: 'the contract holds 0.1 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the fallback pays the last king the pot by transfer, so a coded king reverts every later entry; checks pass at block 26,660,000."
  claims: "aa9bf38bf367733991bd88c74bbbda2122c6e35faec3cae786316a89caa246c7"
related: []
---

## What happens

KingOfTheHill takes entries of 0.1 ETH. If nobody enters for an hour the last entrant has won the pot, which the next entry pays with transfer. If the winner's account has code that can't take the 2,300-gas stipend, every later entry fails and the pot stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f#code) pays the last king the whole pot with transfer inside the next entrant's transaction; a refusal reverts the entry.
- [The contract](https://etherscan.io/address/0x14e2ac9b6ca7bade21afdfa31b63708fc0b08d8f#code) holds 0.1 ETH, won by 0xff190c5f after the last entry in November 2017 and unpaid since.

## Reviewer notes

### Mechanism

The fallback takes exactly 0.1 ETH. When lastKing + timeLimit has passed it first calls winner(), which sends the balance less the new entry to currentKing by transfer (line 41), and then makes msg.sender the king (line 35). If the king's code needs more than 2,300 gas the transfer reverts, and so does every later entry. The owner's seed() only adds ETH and restarts the clock.

At the block: currentKing 0xff190c5f (no code), lastKing 1510845739, balance 0.1 ETH. The king could enter once itself to be paid, but anyone else can enter first. Entry is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and the entry fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a withdraw or an owner rescue: neither exists.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
