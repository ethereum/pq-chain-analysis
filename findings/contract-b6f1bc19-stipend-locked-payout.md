---
id: contract-b6f1bc19-stipend-locked-payout
format: 2
title: 'Dice game pays winners only by sends its operator''s accounts make'
status: confirmed
severity: INFORMATIONAL
justification: 'Two operator accounts close a round and pay winners by unchecked send; a coded winner''s prize stays in the bankroll.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb6f1bc192a99e7e1130dd675288ad94160bf549e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb6f1bc192a99e7e1130dd675288ad94160bf549e#code
  proxy_of:
  copies: 2
  family: '0xf65f58d0d460e66fbd8d7fa114e57310e19aef8e8e36f061a388ed7db808594f'
  upgradeable: "no"
  admin: "0xcb937c7823f98f1d6bbc6da845bde5b91b4fc597"
value:
  usd: 1649
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before taking bets again, let winners claim, or pay with call and keep a failed prize owed.'
evidence_level: bytecode
checks:
- id: push
  bytecode: '0xb6f1bc192a99e7e1130dd675288ad94160bf549e'
  has: '0x54600160a060020a03169190869082818181858883f15050505050'
  says: 'a CALL to the stored bettor with only the stipend, whose result is dropped'
  for: [what, evidence-1, justification, action]
- id: sender1
  storage: '0xb6f1bc192a99e7e1130dd675288ad94160bf549e'
  slot: '0xc'
  is: '0x000000000000000000000000b00b5ae337c969f45a91959a9e59f53db1a83e9e'
  says: 'one of the two accounts that may close a round'
  for: [what, evidence-1, justification, notes]
- id: sender2
  storage: '0xb6f1bc192a99e7e1130dd675288ad94160bf549e'
  slot: '0xd'
  is: '0x000000000000000000000000b00b56dbe1bbf918f7c3c3c6fc58fca34974471e'
  says: 'the other account that may close a round'
  for: [what, evidence-1, justification, notes]
- id: bankroll
  storage: '0xb6f1bc192a99e7e1130dd675288ad94160bf549e'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000f43fc2c04ee0000'
  says: 'the owner''s bankroll counter is 1.1 ETH'
  for: [evidence-2, whose, notes]
- id: investor
  storage: '0xb6f1bc192a99e7e1130dd675288ad94160bf549e'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'there is no outside investor'
  for: [evidence-2, whose, notes]
- id: nonce1
  nonce: '0xb00b5ae337c969f45a91959a9e59f53db1a83e9e'
  is: 1299
  says: 'the first sender has sent 1,299 transactions'
  for: [notes]
- id: nonce2
  nonce: '0xb00b56dbe1bbf918f7c3c3c6fc58fca34974471e'
  is: 196
  says: 'the second sender has sent 196 transactions'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb6f1bc192a99e7e1130dd675288ad94160bf549e']
  is: 1100100000000000000
  says: 'the contract holds 1.1001 ETH'
  for: [evidence-2, whose, notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73b6f1bc192a99e7e1130dd675288ad94160bf549e3f7371ca2024400e091b21f31ac9d9bb24b1ff67799c3f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '1 other address has this contract''s code hash'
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
  note: "tools/verify_card.py, another model, from --prepare: only slot 12/13 callers reach the winners' unchecked send at 0x1967 (guards at 0x3ee, 0xc51); no bet now and the card says new bets need the owner"
  claims: "2fedf5ee3f65fb48d3faa33ea46350a32e9f62c396f3506c22a74c8878c4ea0b"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0x71ca2024 have the parent's code hash at block 26,660,000 (other-copies); senders, bankroll and the stipend send still pass."
  claims: "63984374fca6ad3e6a3f500c9db50fdfd6cc03e5c619ab462b8ded6c2a4896ef"
related: []
---

## What happens

This dice game records bets in rounds, and only two operator accounts can close a round and pay its winners, with send. A winner whose account has code that can't take the 2,300-gas stipend gets nothing: the round closes anyway and the prize stays in the bankroll.

## Evidence

- [Closing a round](https://etherscan.io/address/0xb6f1bc192a99e7e1130dd675288ad94160bf549e#code) is for two fixed operator accounts; it sends each winning bet's stored player its prize and ignores a failure.
- [The contract](https://etherscan.io/address/0xb6f1bc192a99e7e1130dd675288ad94160bf549e#code) holds 1.1001 ETH, all counted as the owner's bankroll; no bet or outside investor waits now.

## Reviewer notes

### Mechanism

Closing a round (funeral, or funeralAndBirth) goes through the bets of the oldest round and pays each winner with a CALL at offset 0x1967 that carries only the 2,300-gas stipend; the result is popped at 0x1968 and the round is closed. The payee is the player stored when the bet was made. The senders are checked first: only the addresses in slots 12 and 13 may close a round. An outside investor's bankroll is paid the same way (0x2333).

At the block no round has bets and there is no investor, so nothing is owed. An investor can deposit now. Bets come back after a larger bankroll or a lower minimum bet, which the owner sets, and a new round by the two accounts; both are quiet since before block 20,000,000 (nonces 1299 and 196 then and now) and are presumed live.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code (`other-copies`).
- Source: none verified. The offsets are of the runtime code, read from its disassembly.
- Read from the disassembly, not executed: no bet is waiting at the block.
- Guards read in the disassembly: both functions that reach the winners' payout (selectors 0x10ec5d2c and 0xe5e123f1) first compare the caller with the addresses in slots 12 and 13 and do nothing for anyone else; emergencyFuneral (0x0fa9ced4) reaches only the investor payout, not the winners'.
- Ruled out: the winner's own path: emergencyFuneral, open to anyone 3,600 blocks after a round ends, returns the stake but not the prize.
- Ruled out: an owner path that pays a named player: not found among the owner's functions.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: the lead's ruling on #4338 (02:09 UTC) answers the open question: the dice game owes nothing now and new bets need the owner and the two accounts first; as a payout a live key can reopen, it stays a dormant notice.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-23: #4478: `copies` is 2: 0x71ca2024 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
