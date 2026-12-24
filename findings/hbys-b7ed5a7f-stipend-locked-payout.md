---
id: hbys-b7ed5a7f-stipend-locked-payout
format: 2
title: 'Ticket game''s draw reverts when the drawn holder refuses ETH'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner''s draw pays, by transfer; a coded holder makes that draw revert, and the owner draws again.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb7ed5a7fb4be122a82ec98aef0b377849f0b4c52"
  name: "hbys"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7ed5a7fb4be122a82ec98aef0b377849f0b4c52#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 30
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Pay the drawn holder with call; a holder should keep its account free of code that can''t take 2,300 gas.'
evidence_level: source
checks:
- id: record
  source: '0xb7ed5a7fb4be122a82ec98aef0b377849f0b4c52'
  file: hbys.sol
  line: 41
  has: 'addr[_startfrom+i]=msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xb7ed5a7fb4be122a82ec98aef0b377849f0b4c52'
  file: hbys.sol
  line: 62
  has: 'addr[bingo].transfer(address(this).balance/50);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x27ec2656eb160ba9f133cdc4a36a73befc41dbfc03cffda1177c77529d4e3aed'
  to: '0xb7ed5a7fb4be122a82ec98aef0b377849f0b4c52'
  ok: true
  says: 'the real payout, in block 26,578,311'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xbec587ae8118c7c7908bca89966c18eef41f4867'
  data: '0x00000000'
  from: '0xbec587ae8118c7c7908bca89966c18eef41f4867'
  at: 26578310
  override:
    '0xbec587ae8118c7c7908bca89966c18eef41f4867':
      code: '0x36600557005b73f9e1e32e4942a5db9c4509ae65e1a6a4d224fd5431611fe0527fc3d9c4b400000000000000000000000000000000000000000000000000000000610000527f0000000300000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073b7ed5a7fb4be122a82ec98aef0b377849f0b4c525af161200052611fe05173f9e1e32e4942a5db9c4509ae65e1a6a4d224fd543103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000001747d93ee526d'
  says: 'the owner''s draw pays the ticket holder 0.0004 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xbec587ae8118c7c7908bca89966c18eef41f4867'
  data: '0x00000000'
  from: '0xbec587ae8118c7c7908bca89966c18eef41f4867'
  at: 26578310
  override:
    '0xbec587ae8118c7c7908bca89966c18eef41f4867':
      code: '0x36600557005b73f9e1e32e4942a5db9c4509ae65e1a6a4d224fd5431611fe0527fc3d9c4b400000000000000000000000000000000000000000000000000000000610000527f0000000300000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073b7ed5a7fb4be122a82ec98aef0b377849f0b4c525af161200052611fe05173f9e1e32e4942a5db9c4509ae65e1a6a4d224fd543103612020526040612000f3'
    '0xf9e1e32e4942a5db9c4509ae65e1a6a4d224fd54':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0xf9e1e32e4942a5db9c4509ae65e1a6a4d224fd54'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb7ed5a7fb4be122a82ec98aef0b377849f0b4c52']
  is: 20068326237390598
  says: 'the contract holds 0.0201 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: share is onlyowner and pays the drawn holder 1/50 by transfer (62); the owner can redraw with any number; nothing held for the holder: liveness, per the ruling"
  claims: "e3460f7abcff0de1f440b3d147ac1f796c9f6e41e40892bb1a9d83a8a3ea1aad"
related: []
---

## What happens

People buy numbered tickets from this contract, and its owner then draws one at a time and sends its holder 2 percent of the balance with transfer. If the holder's account has code that can't take the 2,300-gas stipend, the draw reverts; the owner can draw again with another number.

## Evidence

- [share](https://etherscan.io/address/0xb7ed5a7fb4be122a82ec98aef0b377849f0b4c52#code) is for the owner alone; it picks a ticket and pays its stored holder with transfer.
- [The contract](https://etherscan.io/address/0xb7ed5a7fb4be122a82ec98aef0b377849f0b4c52#code) holds 0.0201 ETH, which leaves only through such draws. The owner last paid a holder in block 26,578,311.

## Reviewer notes

### Mechanism

The fallback sells tickets at 0.1 ETH, stores msg.sender for each (line 41) and sends the owner 10%. share(dji), onlyowner, hashes the number the owner gives, picks a ticket and pays its holder 1/50 of the balance (line 62). A refusal reverts that draw only: the owner can draw again with another number, so other holders are still paid.

At the block: balance 0.0201 ETH; the replayed draw was in block 26,578,311.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 26,578,311), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the holder can make: none.
- Ruled out: held ETH that locks: none for a drawn holder; its share stays in the balance and the owner draws again, so the impact is liveness.
- Ruled out: an owner withdrawal: none; the owner's own tickets can be drawn too.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes in the 90 days to the block and hold less than 0.1 ETH.
- 2026-12-22: #4529: re-rated liveness: a refused draw holds nothing for the holder and the owner draws again, as for decentral-art (the lead, 07:08 on #4460).
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
