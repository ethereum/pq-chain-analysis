---
id: contract-16a43b8a-stipend-locked-payout
format: 2
title: 'Betting game pays winners only by transfers its operator sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the operator settles a game, by transfer; a coded winner makes the run revert and can''t claim its win.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x6364368ff785b3054c464508015dad4e49ec8336"
value:
  usd: 150
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you bet with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: bytecode
checks:
- id: fn-274c144a
  bytecode: '0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7'
  has: '0x63274c144a'
  says: 'the operator''s payout function 0x274c144a'
  for: [what, evidence-1, justification]
- id: fn-6d3d3651
  bytecode: '0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7'
  has: '0x636d3d3651'
  says: 'the betting function 0x6d3d3651'
  for: [what]
- id: fn-withdraw
  selector: '0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7'
  fn: withdraw(address,uint256)
  says: 'the owner''s withdraw(address,uint256)'
  for: [evidence-2, notes]
- id: real
  tx: '0x4103a91af06e8d0199744184961d64ce4f1f9c4c721e9501a4fa30d1ff6c4cba'
  to: '0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7'
  ok: true
  says: 'the real payout, in block 6,894,211'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x6364368ff785b3054c464508015dad4e49ec8336'
  data: '0x00000000'
  from: '0x6364368ff785b3054c464508015dad4e49ec8336'
  at: 6894210
  override:
    '0x6364368ff785b3054c464508015dad4e49ec8336':
      code: '0x3415600657005b73374a62d07adcbeacca5d5a02a955638b5081063631611fe0527f274c144a00000000000000000000000000000000000000000000000000000000610000527f0000007600000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007316a43b8a0c73615f7ec7db1353e7abcb3a644ca75af161200052611fe05173374a62d07adcbeacca5d5a02a955638b508106363103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000006f05b59d3b20000'
  says: 'the operator''s payout pays a stored winner 0.5 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x6364368ff785b3054c464508015dad4e49ec8336'
  data: '0x00000000'
  from: '0x6364368ff785b3054c464508015dad4e49ec8336'
  at: 6894210
  override:
    '0x6364368ff785b3054c464508015dad4e49ec8336':
      code: '0x3415600657005b73374a62d07adcbeacca5d5a02a955638b5081063631611fe0527f274c144a00000000000000000000000000000000000000000000000000000000610000527f0000007600000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007316a43b8a0c73615f7ec7db1353e7abcb3a644ca75af161200052611fe05173374a62d07adcbeacca5d5a02a955638b508106363103612020526040612000f3'
    '0x374a62d07adcbeacca5d5a02a955638b50810636':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7'
  slot: '0x0'
  is: '0x0000000000000000000000006364368ff785b3054c464508015dad4e49ec8336'
  says: 'the owner is 0x6364368f'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7']
  is: 100000000000000000
  says: 'the contract holds 0.1 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: only operator accounts settle, by stipend transfers that revert; push runs back it; owner's withdraw obliges nothing, per the #4338 ruling"
  claims: "2d39824e9fbdf475bfc195fcb9138172727967ceb08062f3438ef1b6bfeb7260"
related: []
---

## What happens

Users bet on games in this contract, and its operator then settles each game and pays the winners with transfer. If a winner's account has code that can't take the 2,300-gas stipend, the settlement call reverts, and the winner can't claim its win itself.

## Evidence

- [The payout function](https://etherscan.io/address/0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7#code) is for the operator's accounts alone; it pays stored winners with transfer, so a refusal reverts the run.
- [The contract](https://etherscan.io/address/0x16a43b8a0c73615f7ec7db1353e7abcb3a644ca7#code) holds 0.1 ETH. Its owner, 0x6364368f, can also withdraw to any address, but nothing obliges it to pay.

## Reviewer notes

### Mechanism

0x6d3d3651(game, choices) stores a bet for msg.sender. 0x274c144a(game), only for listed operator accounts, pays the main prizes and then a batch of winners, each with a CALL that carries the 2,300-gas stipend; a failure reverts the run. Further functions of the operator pay the remaining batches the same way.

The owner's path: withdraw(address,uint256), only the owner 0x6364368f. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.1 ETH. The last payout was in block 6,894,211 (December 2018). Dormant: the operator has to open and settle the next game.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 6,894,211), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none seen in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
