---
id: etherdrop-5a017952-stipend-locked-payout
format: 2
title: 'EtherDrop pays its winner only by a transfer inside the next entry'
status: confirmed
severity: INFORMATIONAL
justification: 'The next entrant''s call pays the winner by transfer; a coded winner makes every new entry revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5a01795212695629e3cc71521363e57ca537d41e"
  name: "EtherDrop"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5a01795212695629e3cc71521363e57ca537d41e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xa33e65c78820c7ba9e398a7253776411806171b3"
value:
  usd: 336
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
  source: '0x5a01795212695629e3cc71521363e57ca537d41e'
  file: EtherDrop.sol
  line: 225
  has: '_queue.push(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x5a01795212695629e3cc71521363e57ca537d41e'
  file: EtherDrop.sol
  line: 183
  has: '_queue[_winpos].transfer(_reward);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xb454fde38c8458f3b645f621bc481ee6deb7f2250f75fe9c659f952b79f6c234'
  to: '0x5a01795212695629e3cc71521363e57ca537d41e'
  ok: true
  says: 'the real payout, in block 6,979,804'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x6c71ed03fbf34850330908f3cf66bd3263b5ccf6'
  data: '0x00000000'
  from: '0x6c71ed03fbf34850330908f3cf66bd3263b5ccf6'
  at: 6979803
  override:
    '0x6c71ed03fbf34850330908f3cf66bd3263b5ccf6':
      code: '0x3415600657005b73c18c574cbb6db1699788953396ff4a9beccce13731611fe0526000600061000060007f000000000000000000000000000000000000000000000000018f84ea0219a300735a01795212695629e3cc71521363e57ca537d41e5af161200052611fe05173c18c574cbb6db1699788953396ff4a9beccce1373103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000dfd22a8cd980000'
  says: 'the next entrant''s call pays the winner 1.008 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x6c71ed03fbf34850330908f3cf66bd3263b5ccf6'
  data: '0x00000000'
  from: '0x6c71ed03fbf34850330908f3cf66bd3263b5ccf6'
  at: 6979803
  override:
    '0x6c71ed03fbf34850330908f3cf66bd3263b5ccf6':
      code: '0x3415600657005b73c18c574cbb6db1699788953396ff4a9beccce13731611fe0526000600061000060007f000000000000000000000000000000000000000000000000018f84ea0219a300735a01795212695629e3cc71521363e57ca537d41e5af161200052611fe05173c18c574cbb6db1699788953396ff4a9beccce1373103612020526040612000f3'
    '0xc18c574cbb6db1699788953396ff4a9beccce137':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: price
  storage: '0x5a01795212695629e3cc71521363e57ca537d41e'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000018de76816d80000'
  says: 'an entry costs 0.112 ETH'
  for: [evidence-2, notes]
- id: size
  storage: '0x5a01795212695629e3cc71521363e57ca537d41e'
  slot: '0x2'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: 'a round has 10 entries'
  for: [evidence-2, notes]
- id: lock
  storage: '0x5a01795212695629e3cc71521363e57ca537d41e'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no round is locked'
  for: [notes]
- id: entries
  storage: '0x5a01795212695629e3cc71521363e57ca537d41e'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 'the round has 3 entries'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5a01795212695629e3cc71521363e57ca537d41e']
  is: 224000000000000000
  says: 'the contract holds 0.224 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: next entry pays the round winner 90% by transfer; push pays 1.008 ETH, coded winner reverts; price 0.112, 10 per round, 3 entries, 0.224 ETH held, no round locked."
  claims: "6b84ca9c1ac897b61093e411660b3716b25cd70c77cee60f177f30a30ca392a9"
related: []
---

## What happens

EtherDrop is a lottery: once a round is full, the next entry draws the winner and sends it 90% of the round with transfer. If the winner's account has code that can't take the 2,300-gas stipend, every later entry reverts and the prize stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x5a01795212695629e3cc71521363e57ca537d41e#code) pays the last round's winner with transfer inside the next entrant's transaction, so a refusal reverts the entry.
- [The contract](https://etherscan.io/address/0x5a01795212695629e3cc71521363e57ca537d41e#code) holds 0.224 ETH. Its round has 3 of 10 entries of 0.112 ETH, and any account can enter.

## Reviewer notes

### Mechanism

The fallback stores msg.sender in the round's queue (line 225) and, when the queue is full, locks the round. The first entry after that picks the winner from the lock block's hash and sends it 90% of ten entries (line 183). A refusal reverts that entry; once the lock block is more than 256 blocks old its hash reads as zero, the pick is always the same, and no entry can go through. The owner can take only the counted fees and pause the game.

At the block: 3 entries of 0.112 ETH in the round, no round locked, balance 0.224 ETH. Dormant: seven more entries must fill the round and one more pays the winner. The last draw was in block 6,979,804 (December 2018).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 6,979,804), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none.
- Ruled out: an owner rescue: support() pays the owner the counted fees alone.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 3 accounts are owed or hold value; no refused account is established at 26,699,774.
