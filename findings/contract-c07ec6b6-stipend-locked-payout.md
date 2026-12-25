---
id: contract-c07ec6b6-stipend-locked-payout
format: 2
title: 'Copy of Rubixi pays queued participants only by sends later entrants trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22#code
  proxy_of:
  copies: 2
  family: '0x5d300a40efbe8176b85ea632a0d3da8988e0256d9c3a36e87e40cc8884a9862f'
  upgradeable: "no"
  admin:
value:
  usd: 30
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22'
  fn: totalParticipants()
  says: 'the code has the queue''s counter, totalParticipants()'
  for: [what]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73c80007e504c43ed8bdf6a110f027cfc19519024c31611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073c07ec6b6e3783b6855d000e104e44b3f86bbfc225af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073c07ec6b6e3783b6855d000e104e44b3f86bbfc225af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073c07ec6b6e3783b6855d000e104e44b3f86bbfc225af161200052611fe05173c80007e504c43ed8bdf6a110f027cfc19519024c3103612020526040612000f3'
    '0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000c7d713b49da0000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f': '0x000000000000000000000000c80007e504c43ed8bdf6a110f027cfc19519024c'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000029a2241af62c0000'
  says: 'with one 1 ETH entry in storage, 3 more by a third party pay the first participant 3 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73c80007e504c43ed8bdf6a110f027cfc19519024c31611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073c07ec6b6e3783b6855d000e104e44b3f86bbfc225af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073c07ec6b6e3783b6855d000e104e44b3f86bbfc225af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073c07ec6b6e3783b6855d000e104e44b3f86bbfc225af161200052611fe05173c80007e504c43ed8bdf6a110f027cfc19519024c3103612020526040612000f3'
    '0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000c7d713b49da0000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f': '0x000000000000000000000000c80007e504c43ed8bdf6a110f027cfc19519024c'
        '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
    '0xc80007e504c43ed8bdf6a110f027cfc19519024c':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  call: '0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22'
  fn: totalParticipants()(uint256)
  is: 0
  says: 'nobody has entered'
  for: [evidence-2, notes]
- id: standin-code
  code: '0xc80007e504c43ed8bdf6a110f027cfc19519024c'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22']
  is: 20000000000000000
  says: 'the contract holds 0.02 ETH'
  for: [evidence-2, whose, notes]
- id: same-size
  code: '0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22'
  is: contract
  bytes: 2523
  says: 'the runtime code is 2,523 bytes'
  for: [notes]
- id: twin-size
  code: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  is: contract
  bytes: 2523
  says: 'the carded twin 0xe8271920''s runtime code is also 2,523 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0xe82719202e5965cf5d9b6673b7503a3b92de20be'
  has: 'c9565b600154600554604051600160a060020a03919091169160009182818181'
  says: 'the twin''s code has this contract''s 32 bytes at offset 1,261'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: runtime equals confirmed Rubixi 0xe8271920 (size and run checks, hashes match); push runs with a stand-in entry: plain head paid, coded head skipped; dormant"
  claims: "990e0a1f996a6d5b2d4596ce069d5e7aaf9d6de4fcf815e05c8fc5e8e88c7aea"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "a246ca75f98ca4a9b98382872e3e8e60f515a566e595a3c60e40c34ec7992f5b"
related: []
---

## What happens

This copy of Rubixi is a queue: each entry lines its sender up for up to 3 times what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xc07ec6b6e3783b6855d000e104e44b3f86bbfc22#code) holds 0.02 ETH, none of it owed to anyone: nobody is in the queue, and joining is open.

## Reviewer notes

### Mechanism

The code is the same as Rubixi's (0xe8271920, a card of its own), whose verified source reads: the fallback takes 1 ETH or more, queues msg.sender with a payout of three times its entry (line 51; the multiplier falls to 2 after 10 entries and 1.5 after 25) and, while the pot exceeds the head's payout, sends it (line 64) without checking the result; the pot is lowered and payoutOrder advances either way. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the payout stays in the contract.

At the block: no participants, balance 0.02 ETH. Dormant: nobody is owed anything until someone enters with 1 ETH, which is open to anyone. The stand-in participant in the simulated call is 0xc80007e5 (no code), the account stored as creator.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Its runtime code equals 0xe8271920's, byte for byte.
- Same code as 0xe8271920, already carded: both runtimes are 2,523 bytes and share the 32 bytes at offset 1,261; the full code hashes match at the block.
- Executed as a read-only call at the block, with a stand-in for the sender and storage set as after one 1 ETH entry by a stand-in participant: later entries pay it while it has no code, and pay nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
- 2026-12-22: #4529: same-code claim backed by checks: both runtimes' sizes and a 32-byte run of this code in the carded twin's; the full code hashes match at the block.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
