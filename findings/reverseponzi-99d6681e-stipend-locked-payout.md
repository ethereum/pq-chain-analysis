---
id: reverseponzi-99d6681e-stipend-locked-payout
format: 2
title: 'One leader''s code ends the ReversePonzi game and locks its whole pot'
status: confirmed
severity: INFORMATIONAL
justification: 'A round is closed by paying its leader by transfer; a coded leader makes that fail, and no new round can start.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x99d6681e043c3d74de8ab61f81d5fb5413758ce0"
  name: "ReversePonzi"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x99d6681e043c3d74de8ab61f81d5fb5413758ce0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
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
  source: '0x99d6681e043c3d74de8ab61f81d5fb5413758ce0'
  file: browser/ponzi.sol
  line: 50
  has: 'leader = payable(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x99d6681e043c3d74de8ab61f81d5fb5413758ce0'
  file: browser/ponzi.sol
  line: 78
  has: 'leaderAddress.transfer(amountForLeader);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x886f145e2acd3437cf7d8456f4db2468f0d9d554077887e2cd6b312260518f5a'
  to: '0x99d6681e043c3d74de8ab61f81d5fb5413758ce0'
  ok: true
  says: 'the real payout, in block 11,680,400'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xb7db3c480474945abf5dd3758afb40fe2bdaa37e'
  data: '0x00000000'
  from: '0xb7db3c480474945abf5dd3758afb40fe2bdaa37e'
  at: 11680399
  override:
    '0xb7db3c480474945abf5dd3758afb40fe2bdaa37e':
      code: '0x36600557005b73ca7bc2e9f74f7950c12109e0cc5a57ffa0a8930f31611fe0527f9fecb69f00000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007399d6681e043c3d74de8ab61f81d5fb5413758ce05af161200052611fe05173ca7bc2e9f74f7950c12109e0cc5a57ffa0a8930f3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000cc0552e3d09861a'
  says: 'another account''s finishGame pays the leader 0.9188 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb7db3c480474945abf5dd3758afb40fe2bdaa37e'
  data: '0x00000000'
  from: '0xb7db3c480474945abf5dd3758afb40fe2bdaa37e'
  at: 11680399
  override:
    '0xb7db3c480474945abf5dd3758afb40fe2bdaa37e':
      code: '0x36600557005b73ca7bc2e9f74f7950c12109e0cc5a57ffa0a8930f31611fe0527f9fecb69f00000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007399d6681e043c3d74de8ab61f81d5fb5413758ce05af161200052611fe05173ca7bc2e9f74f7950c12109e0cc5a57ffa0a8930f3103612020526040612000f3'
    '0xca7bc2e9f74f7950c12109e0cc5a57ffa0a8930f':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: leader
  storage: '0x99d6681e043c3d74de8ab61f81d5fb5413758ce0'
  slot: '0x1'
  is: '0x0000000000000000000000007ebedad87cd97b156d1f1c017e117664ae14c652'
  says: 'the stored leader is 0x7ebedad8'
  for: [notes]
- id: payee-code
  code: '0xca7bc2e9f74f7950c12109e0cc5a57ffa0a8930f'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x99d6681e043c3d74de8ab61f81d5fb5413758ce0']
  is: 6386492543385
  says: 'the contract holds 0 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: receive stores the leader (50); finishGame pays it by transfer (78) before the clock resets, so a refusal ends the game; no owner rescue; push runs back it"
  claims: "5607fb170f23b1e38e14c2ba1ea32677d968aeb0f08c8cd360c8e689f8d0683e"
related: []
---

## What happens

In ReversePonzi the last player to pay before the clock runs out leads and wins 90 percent of the pot. Anyone can then close the round, which pays the leader with transfer. If the leader's account has code that can't take the 2,300-gas stipend, the round can't be closed and the pot stays.

## Evidence

- [finishGame](https://etherscan.io/address/0x99d6681e043c3d74de8ab61f81d5fb5413758ce0#code) is open to anyone; it pays the owner and the stored leader with transfer before the next round begins.
- [The contract](https://etherscan.io/address/0x99d6681e043c3d74de8ab61f81d5fb5413758ce0#code) holds 0 ETH. The replayed round, closed in block 11,680,400, paid its leader 0.9188 ETH.

## Reviewer notes

### Mechanism

receive stores msg.sender as leader (line 50) and refuses payments once the round's blocks have run out. finishGame pays 5% to the owner and 90% to the leader (line 78), then resets the clock. A refusal by either reverts it, so the clock never resets, no payment is accepted any more and the pot stays. The owner has no other function.

At the block: balance 0 ETH, leader 0x7ebedad8; the replayed round was closed in block 11,680,400 (January 2021).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 11,680,400), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue: none.
- Ruled out: a claim by the leader: it can only call finishGame itself.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
