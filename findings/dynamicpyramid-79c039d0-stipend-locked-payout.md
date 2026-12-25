---
id: dynamicpyramid-79c039d0-stipend-locked-payout
format: 2
title: 'DynamicPyramid pays queued participants only by sends later entrants trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x79c039d075bc3b86a7df63ebbe55fbc642b5220f"
  name: "DynamicPyramid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79c039d075bc3b86a7df63ebbe55fbc642b5220f#code
  proxy_of:
  copies: 5
  family: '0x6291d69f86f62322716234e4ab2d3449eca5bf0c3a31d6b69e332c708d5e6940'
  upgradeable: "no"
  admin:
value:
  usd: 406
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: source
checks:
- id: record
  source: '0x79c039d075bc3b86a7df63ebbe55fbc642b5220f'
  file: DynamicPyramid.sol
  line: 49
  has: 'participants.push(Participant(msg.sender, (msg.value * pyramidMultiplier) / 100));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x79c039d075bc3b86a7df63ebbe55fbc642b5220f'
  file: DynamicPyramid.sol
  line: 62
  has: 'participants[payoutOrder].etherAddress.send(payoutToSend);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x735c3f567faff7bad1b5120022e8cbcaa82b4917b331611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007379c039d075bc3b86a7df63ebbe55fbc642b5220f5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007379c039d075bc3b86a7df63ebbe55fbc642b5220f5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007379c039d075bc3b86a7df63ebbe55fbc642b5220f5af161200052611fe051735c3f567faff7bad1b5120022e8cbcaa82b4917b33103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000002438952befc50000'
  says: 'three entries of 1 ETH by a third party pay the next in line 2.61 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x735c3f567faff7bad1b5120022e8cbcaa82b4917b331611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007379c039d075bc3b86a7df63ebbe55fbc642b5220f5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007379c039d075bc3b86a7df63ebbe55fbc642b5220f5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007379c039d075bc3b86a7df63ebbe55fbc642b5220f5af161200052611fe051735c3f567faff7bad1b5120022e8cbcaa82b4917b33103612020526040612000f3'
    '0x5c3f567faff7bad1b5120022e8cbcaa82b4917b3':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: order
  storage: '0x79c039d075bc3b86a7df63ebbe55fbc642b5220f'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'entry 2, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x79c039d075bc3b86a7df63ebbe55fbc642b5220f'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: '4 entries have been made'
  for: [evidence-2, notes]
- id: head
  storage: '0x79c039d075bc3b86a7df63ebbe55fbc642b5220f'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d43'
  is: '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
  says: 'entry 2 is 0x5c3f567f'
  for: [evidence-2, notes]
- id: head-owed
  storage: '0x79c039d075bc3b86a7df63ebbe55fbc642b5220f'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d44'
  is: '0x0000000000000000000000000000000000000000000000002438952befc50000'
  says: 'it is owed 2.61 ETH'
  for: [evidence-2, notes]
- id: pot
  storage: '0x79c039d075bc3b86a7df63ebbe55fbc642b5220f'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000037bbb2b8e9f8000'
  says: 'the pot for payouts'
  for: [evidence-2, notes]
- id: head-code
  code: '0x5c3f567faff7bad1b5120022e8cbcaa82b4917b3'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: fees
  storage: '0x79c039d075bc3b86a7df63ebbe55fbc642b5220f'
  slot: '0x1'
  is: '0x00000000000000000000000000000000000000000000000000470de4df820000'
  says: 'the creator''s collected fees are 0.02 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x79c039d075bc3b86a7df63ebbe55fbc642b5220f']
  is: 271000000000000000
  says: 'the contract holds 0.271 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the fallback pays the queue head by unchecked send; pot 0.251 ETH plus 0.02 ETH creator fees; checks pass at block 26,660,000."
  claims: "c1d243b27a0b7de4ba640c4dacc2b6eb16b23a6fb76eb475b4af929f66d16ee0"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "f9fc305f7cf3450454bb002b1e1785b45d8b59fd4795f2b9e07047b829b8bd56"
related: []
---

## What happens

DynamicPyramid is a queue: each entry of 1 ETH or more lines its sender up for a multiple of what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x79c039d075bc3b86a7df63ebbe55fbc642b5220f#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x79c039d075bc3b86a7df63ebbe55fbc642b5220f#code) holds 0.271 ETH; 2 of 4 entries still wait, and the next one is owed 2.61 ETH, so new entries must come first.

## Reviewer notes

### Mechanism

The fallback stores msg.sender with a payout of its entry times the multiplier, now 1.8 (line 49), and, while the pot exceeds the head's payout, sends it (line 62) without checking the result; the pot is lowered and payoutOrder advances either way. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the payout stays in the contract.

At the block: 4 entries, payoutOrder 2; the next is 0x5c3f567f (no code), owed 2.61 ETH; pot 0.251 ETH, fees 0.02 ETH, balance 0.271 ETH. Entry is open to anyone: three entries of 1 ETH pay it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
