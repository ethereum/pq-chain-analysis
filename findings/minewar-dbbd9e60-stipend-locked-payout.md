---
id: minewar-dbbd9e60-stipend-locked-payout
format: 2
title: 'Minewar pays its round''s top players by sends another player triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone''s call ends a round and pays the top ten by unchecked send; a coded player''s prize goes to the next leaders.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb"
  name: "Minewar"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep the account you play with free of code that can''t take 2,300 gas until the round is paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb'
  file: Minewar.sol
  line: 619
  has: 'function updateRankList(address addr) private returns(bool)'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb'
  file: Minewar.sol
  line: 207
  has: 'rankList[idx].send(SafeMath.div(SafeMath.mul(balance,profit[idx]),100));'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x65884a9878768724c75f9095e7ec05a044e690d52a963af9545ca81ec228b15d'
  to: '0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb'
  ok: true
  says: 'the real payout, in block 26,369,152'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x9b10d45bc28a73aa7ec7e1ed70a74e0a53361967'
  data: '0x00000000'
  from: '0x9b10d45bc28a73aa7ec7e1ed70a74e0a53361967'
  at: 26369151
  override:
    '0x9b10d45bc28a73aa7ec7e1ed70a74e0a53361967':
      code: '0x36600557005b73b6dd5a3735339f063a5feaddf6fe0afd3f2aad6d31611fe0527fba13a57200000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073dbbd9e60fb406521c3c7da7172e46dedf8d238cb5af161200052611fe05173b6dd5a3735339f063a5feaddf6fe0afd3f2aad6d3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000002c9e906e05406'
  says: 'another account''s lottery call pays a ranked player 0.0008 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x9b10d45bc28a73aa7ec7e1ed70a74e0a53361967'
  data: '0x00000000'
  from: '0x9b10d45bc28a73aa7ec7e1ed70a74e0a53361967'
  at: 26369151
  override:
    '0x9b10d45bc28a73aa7ec7e1ed70a74e0a53361967':
      code: '0x36600557005b73b6dd5a3735339f063a5feaddf6fe0afd3f2aad6d31611fe0527fba13a57200000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073dbbd9e60fb406521c3c7da7172e46dedf8d238cb5af161200052611fe05173b6dd5a3735339f063a5feaddf6fe0afd3f2aad6d3103612020526040612000f3'
    '0xb6dd5a3735339f063a5feaddf6fe0afd3f2aad6d':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0xb6dd5a3735339f063a5feaddf6fe0afd3f2aad6d'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb']
  is: 10675355813548120
  says: 'the contract holds 0.0107 ETH'
  for: [evidence-2, whose, notes]
- id: from-balance
  source: '0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb'
  file: Minewar.sol
  line: 202
  has: 'uint256 balance = SafeMath.div(SafeMath.mul(this.balance, 90), 100);'
  says: 'each lottery shares 90 percent of the whole balance'
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: lottery pays the top ten by unchecked send (207) from 90% of the balance (202); a refused prize stays for the next lottery's leaders: funds-loss per the ruling"
  claims: "f7b8b04ea0800805fc0a607f52f2e5c2af661ad4842fc54681fb1972f7bbbdf6"
related: []
---

## What happens

Minewar is a mining game whose rounds end when anyone calls lottery, which pays the ten best players with send. If a player's account has code that can't take the 2,300-gas stipend, its prize isn't paid. The round closes all the same, and the ETH goes to the next round's best players.

## Evidence

- [lottery](https://etherscan.io/address/0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb#code) is open to any account without code; it pays the ranked players with unchecked sends and starts a new round.
- [The contract](https://etherscan.io/address/0xdbbd9e60fb406521c3c7da7172e46dedf8d238cb#code) holds 0.0107 ETH for the current round. The last round was paid in block 26,369,152.

## Reviewer notes

### Mechanism

Players buy and sell game items, and updateRankList keeps the twenty with the highest rate (line 619). lottery, once the deadline has passed, sends 5% to the administrator and shares 90% of the balance among the first ten (line 207), then starts a new round, which clears the ranking. A refused send changes nothing else, so the prize is lost to the player. It stays in the balance, 90 percent of which the next lottery shares (line 202).

The player can call lottery itself as long as its account's code takes a 2,300-gas transfer once warm, but anyone else can call it first. The call requires the sender to be the transaction's origin.

At the block: balance 0.0107 ETH; the replayed round was paid in block 26,369,152.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 26,369,152), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the player can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: read again: left a candidate until the lead rules whether a prize that passes to other players is funds-loss (question added).
- 2026-12-22: #4529: re-rated funds-loss on the lead's ruling (08:29 on #4469, again at 10:55): a prize a coded winner can't take goes to other players.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
