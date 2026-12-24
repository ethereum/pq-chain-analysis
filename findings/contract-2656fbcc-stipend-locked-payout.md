---
id: contract-2656fbcc-stipend-locked-payout
format: 2
title: 'Referral payments go by unchecked send and stay here when they fail'
status: confirmed
severity: INFORMATIONAL
justification: 'Each entry pays a member above it by unchecked send; a coded member gets nothing and its ETH stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x2656fbccc4412287c0dbe6db539124ed29656c0f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2656fbccc4412287c0dbe6db539124ed29656c0f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 303
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a member''s account free of code that can''t take 2,300 gas; the contract has no way to pay it again.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x3415600657005b737076842cdefc55dad1f9e79f7d2bc97101f3abbb31611fe0527f7076842cdefc55dad1f9e79f7d2bc97101f3abbb000000000000000000000000610000525f5f6100145f7f000000000000000000000000000000000000000000000000016345785d8a0000732656fbccc4412287c0dbe6db539124ed29656c0f5af161200052611fe051737076842cdefc55dad1f9e79f7d2bc97101f3abbb3103612020526040612000f3'
    '0x2656fbccc4412287c0dbe6db539124ed29656c0f':
      stateDiff:
        '0x53ec537f2976e192d8f6bfc33d1e877132596ac81572cb5901932c5025d50002': '0x0000000000000000000000000000000000000000000000000000010000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'with the level of member 0x7076842c renewed in storage, a new 0.1 ETH entry that names it pays it 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x3415600657005b737076842cdefc55dad1f9e79f7d2bc97101f3abbb31611fe0527f7076842cdefc55dad1f9e79f7d2bc97101f3abbb000000000000000000000000610000525f5f6100145f7f000000000000000000000000000000000000000000000000016345785d8a0000732656fbccc4412287c0dbe6db539124ed29656c0f5af161200052611fe051737076842cdefc55dad1f9e79f7d2bc97101f3abbb3103612020526040612000f3'
    '0x2656fbccc4412287c0dbe6db539124ed29656c0f':
      stateDiff:
        '0x53ec537f2976e192d8f6bfc33d1e877132596ac81572cb5901932c5025d50002': '0x0000000000000000000000000000000000000000000000000000010000000000'
    '0x7076842cdefc55dad1f9e79f7d2bc97101f3abbb':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the entry still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: real-paid
  tx: '0xfdaec01f3a1fddcac1133b4741fa27866226d9cf6a68ba97b773c88f886e8a77'
  to: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  ok: true
  says: 'the entry of block 9,948,720'
  for: [notes]
- id: real-lost
  tx: '0xb56e9d5013551bdbfdebd97942a638f5e7086ad70fdc7a339e27ebbb094de83a'
  to: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  ok: true
  says: 'an entry that succeeded while its 0.1 ETH payment failed'
  for: [evidence-2, notes]
- id: users-fn
  selector: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  fn: users(address)
  says: 'the code has users(address), its member record'
  for: [notes]
- id: first-member
  code: '0x3100a2864003718993656380d597e0fd5234a2fa'
  is: contract
  says: 'the payee of the two failed payments is a contract'
  for: [evidence-2, whose, notes]
- id: owner-slot
  storage: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  slot: '0x0'
  is: '0x0000000000000000000000003100a2864003718993656380d597e0fd5234a2fa'
  says: 'slot 0 holds the address the two failed payments went to'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x2656fbccc4412287c0dbe6db539124ed29656c0f']
  is: 200000000000000000
  says: 'the contract holds 0.2 ETH'
  for: [evidence-2, whose, notes]
- id: replay-plain
  call: '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323'
  at: 9948719
  data: '0x3100a2864003718993656380d597e0fd5234a2fa'
  from: '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323'
  override:
    '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323':
      code: '0x737076842cdefc55dad1f9e79f7d2bc97101f3abbb31611fe0523660006000376000600036600067016345785d8a0000732656fbccc4412287c0dbe6db539124ed29656c0f6301c9c380f161200052611fe051737076842cdefc55dad1f9e79f7d2bc97101f3abbb3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'the real entry of block 9,948,720 run again from its sender on the state before it, at 30M gas: member 0x7076842c gets 0.1 ETH'
  for: [evidence-3, what, justification]
- id: replay-coded
  call: '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323'
  at: 9948719
  data: '0x3100a2864003718993656380d597e0fd5234a2fa'
  from: '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323'
  override:
    '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323':
      code: '0x737076842cdefc55dad1f9e79f7d2bc97101f3abbb31611fe0523660006000376000600036600067016345785d8a0000732656fbccc4412287c0dbe6db539124ed29656c0f6301c9c380f161200052611fe051737076842cdefc55dad1f9e79f7d2bc97101f3abbb3103612020526040612000f3'
    '0x7076842cdefc55dad1f9e79f7d2bc97101f3abbb':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that member that needs more than 2,300 gas: the entry succeeds and the member gets nothing'
  for: [evidence-3, what, justification, action]
- id: replay-stays
  call: '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323'
  at: 9948719
  data: '0x3100a2864003718993656380d597e0fd5234a2fa'
  from: '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323'
  override:
    '0xd407146e4a39aec55e83a9131ee2b1b3a25e2323':
      code: '0x732656fbccc4412287c0dbe6db539124ed29656c0f31611fe0523660006000376000600036600067016345785d8a0000732656fbccc4412287c0dbe6db539124ed29656c0f6301c9c380f161200052611fe051732656fbccc4412287c0dbe6db539124ed29656c0f3103612020526040612000f3'
    '0x7076842cdefc55dad1f9e79f7d2bc97101f3abbb':
      code: '0x60005460005560006000f3'
    '0x3100a2864003718993656380d597e0fd5234a2fa':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'then the contract keeps the 0.1 ETH, even with the code at the root removed: the failure is not passed up the line'
  for: [evidence-3, what, notes]
- id: expired-up
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x7076842cdefc55dad1f9e79f7d2bc97101f3abbb'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x733100a2864003718993656380d597e0fd5234a2fa31611fe0523660006000376000600036600067016345785d8a0000732656fbccc4412287c0dbe6db539124ed29656c0f6301c9c380f161200052611fe051733100a2864003718993656380d597e0fd5234a2fa3103612020526040612000f3'
    '0x3100a2864003718993656380d597e0fd5234a2fa':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'at the block, an entry naming 0x7076842c, whose level has expired, pays its upline, the root (here with its code removed)'
  for: [what, notes]
- id: placed
  call: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  fn: users(address)(bool,uint256,uint256,uint256)
  args: ['0xd407146e4a39aec55e83a9131ee2b1b3a25e2323']
  is: [true, 4, 2, 0]
  says: 'the entrant of block 9,948,720 is member 4, placed under member 2'
  for: [evidence-3, what, notes]
- id: member-2
  call: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  fn: userList(uint256)(address)
  args: [2]
  is: '0x7076842cdefc55dad1f9e79f7d2bc97101f3abbb'
  says: 'member 2 is 0x7076842c'
  for: [evidence-3, what, notes]
- id: stipend-call
  bytecode: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  has: '6108fc029184818181858888f1'
  says: 'the code''s only value-carrying CALL gets 2,300 gas when it sends ETH, the pattern of a send'
  for: [what, evidence-1, notes]
- id: counted
  call: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  fn: users(address)(bool,uint256,uint256,uint256)
  args: ['0x3100a2864003718993656380d597e0fd5234a2fa']
  is: [true, 1, 0, 200000000000000000]
  says: 'the root is member 1, and its record counts 0.2 ETH, the two payments it never got'
  for: [notes, whose]
- id: level-expired
  call: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  fn: viewUserLevelExpired(address,uint256)(uint256)
  args: ['0x7076842cdefc55dad1f9e79f7d2bc97101f3abbb', 1]
  is: 1593425120
  says: 'the level of 0x7076842c ran out in June 2020'
  for: [notes]
- id: real-payee-code
  code: '0x7076842cdefc55dad1f9e79f7d2bc97101f3abbb'
  at: 9948719
  is: empty
  says: 'that member had no code before the entry'
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-e1d3-7240-bbde-e7535988340e, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the only value CALL gets the 2,300 stipend and its result is unused; the replayed entry of block 9,948,720 pays a plain member and leaves the ETH in the contract for a coded one"
  claims: "f8964c32927c12b063c9e097c71c1bf7f97570d5651734128d67267894c15afe"
related: []
---

## What happens

In this referral game each paid entry is passed on to a member above the entrant, with a send whose failure is ignored. If that member's account has code that can't take the 2,300-gas stipend, the entry still counts and the ETH stays in the contract for good.

## Evidence

- [The fallback](https://etherscan.io/address/0x2656fbccc4412287c0dbe6db539124ed29656c0f#code) registers the entrant and pays the member it is placed under with an unchecked 2,300-gas send.
- [The contract](https://etherscan.io/address/0x2656fbccc4412287c0dbe6db539124ed29656c0f) holds 0.2 ETH at the block: two payments that the contract at 0x3100a286 could not take.
- [A real entry](https://etherscan.io/tx/0xfdaec01f3a1fddcac1133b4741fa27866226d9cf6a68ba97b773c88f886e8a77) paid member 0x7076842c 0.1 ETH. Run again with code there that needs more than 2,300 gas, it succeeds and the ETH stays.

## Reviewer notes

### Mechanism

An entry is a plain transfer of a level's price (0.1 ETH for level 1) whose data names a referrer. The entrant is placed under that member, or under a member below it when its places are full, and is stored. The payout goes to the member it is placed under if that member's level has not expired, else up the line. It is a CALL that gets 2,300 gas (pc 0xf84), and its result is not used. The amount is counted as paid either way (the root's record counts 0.2 ETH, both failed payments), and a failure is not passed on to the next member. That is the code's only CALL that carries ETH, and it has no SELFDESTRUCT: nothing takes ETH out of the contract, for the payee or for anyone else.

The entrant sends the transaction and loses nothing when the send fails. Dormant: the last entry was in block 9,948,720, and the level of every member but the root has expired, so such a member has to buy its level again before entries pay it. The root, 0x3100a286, is member 1 and already has code: its payments failed with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,690,000.
- Executed as read-only calls at the block, with a stand-in for the sender: with the level of 0x7076842c renewed in storage, an entry naming it pays it while it has no code, and nothing once it has code that writes storage (over 2,300 gas). Without the renewal the same entry pays the root.
- Replayed: the real entry of block 9,948,720, from its sender on the state of block 9,948,719, at 30M gas, as is and with storage-writing code at 0x7076842c. Paid as is; with code, nothing paid, and the contract keeps the 0.1 ETH even when the root could take it.
- Read at the block: four members; the root's two places hold 0x7076842c and 0x479babc9, and the last entrant is under 0x7076842c.
- Traces to block 26,690,000: three entries succeeded, two whose 0.1 ETH payment to the root failed and the one replayed above.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #5094: filed as a candidate under PQ-40 from a scan of failed sends whose result the code ignores.
- 2026-12-24: #5129: confirmed; a real entry replayed on the state before it, with and without code at the payee. The payee is the member the entrant is placed under, not the one named; impact is funds-locked, as nothing takes the ETH out.
