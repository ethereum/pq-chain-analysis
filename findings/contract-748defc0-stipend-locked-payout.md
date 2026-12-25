---
id: contract-748defc0-stipend-locked-payout
format: 2
title: 'One-ether lottery pays its winner only by a send another player triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The last ticket''s buyer triggers the prize by unchecked send; a coded winner gets nothing and the draw is cleared.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x748defc02aa6221ae4db129bbe7e6a97537a6f45"
  name: Lottery
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x748defc02aa6221ae4db129bbe7e6a97537a6f45#code
  proxy_of:
  copies: 2
  family: '0x79f36fd37af7553fe7583d02b66d3ad5cac4f38401beca1fda83fac0b37746ef'
  upgradeable: "no"
  admin:
value:
  usd: 1500
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Buy tickets only from an account free of code that can''t take 2,300 gas; nothing can pay the prize again.'
evidence_level: bytecode
checks:
- id: fn-buyticket
  selector: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  fn: buyTicket(uint256)
  says: 'the code has buyTicket(uint256), which also draws'
  for: [what, evidence-1, justification, action]
- id: prize
  bytecode: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  has: '0x674563918244f40000'
  says: 'the code carries the 5 ETH prize as a constant'
  for: [notes]
- id: limit
  storage: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: 'a draw runs at six tickets'
  for: [what, evidence-2, notes]
- id: count
  storage: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no ticket is waiting'
  for: [evidence-2, notes]
- id: senders
  storage: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the list of players is empty'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x748defc02aa6221ae4db129bbe7e6a97537a6f45']
  is: 1000100000000000000
  says: 'the contract holds 1.0001 ETH'
  for: [evidence-2, whose, notes]
- id: one-entry
  bytecode: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  has: '600035046367dd74ca811461001b575b00'
  says: 'the only entry is 0x67dd74ca (buyTicket); any other call stops'
  for: [what, evidence-1, notes]
- id: draw
  bytecode: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  has: '5b6000548210156102a757'
  says: 'once the ticket count reaches the limit in slot 0, the buyer''s call jumps to the draw'
  for: [what, evidence-1, notes]
- id: send-winner
  bytecode: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  has: '54600160a060020a03169190674563918244f400009082818181858883f15050'
  says: 'at 0x2f5 the drawn player gets 5 ETH by a CALL with gas 0 (the stipend only); the result is popped'
  for: [what, evidence-1, justification, notes]
- id: clear
  bytecode: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  has: '5b600060018190556003819055'
  says: 'the draw then clears the ticket count and the sum'
  for: [what, evidence-1, notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73748defc02aa6221ae4db129bbe7e6a97537a6f453f73d76e0e16f1c7d8202fdec13125cd0921973aa5643f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '1 other address has this contract''s code hash'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only entry buyTicket; at the limit (slot 0 = 6) the buyer's call draws and pays 5 ETH by a gas-0 CALL at 0x2f5, result popped, then clears; checked in the runtime code"
  claims: "566639ddbba26dd14f5e17a99243b6c79a41799082849a78b02cbfefc816c8ff"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0xd76e0e16 have the parent's code hash at block 26,660,000 (other-copies); the draw and 5 ETH stipend send still pass."
  claims: "e449b6910492c82994f4aa05d11c457a3f101855d98af5f48cf2ef2478677584"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "d3e9689906652175b2057d4ef409a147e5580a9847b94a739f2fc448c95a9954"
related: []
---

## What happens

This lottery sells tickets for 1 ETH and draws at the sixth one: the last buyer's own call pays the winner with send and clears the draw. A winner whose account has code that can't take the 2,300-gas stipend gets nothing, and the prize stays in the contract. No ticket is waiting now.

## Evidence

- [buyTicket](https://etherscan.io/address/0x748defc02aa6221ae4db129bbe7e6a97537a6f45#code) draws at the sixth ticket and pays the winner 5 ETH with an unchecked send in the last buyer's transaction, then clears the draw.
- [The contract](https://etherscan.io/address/0x748defc02aa6221ae4db129bbe7e6a97537a6f45#code) holds 1.0001 ETH, a reserve it never pays out. No ticket is waiting now; sales are open, and six tickets bring the next payout.

## Reviewer notes

### Mechanism

Read from the runtime code. Its only entry is 0x67dd74ca, buyTicket(uint256); any other call stops. A ticket costs 1 ETH and its buyer is stored in the list at slot 2. Once the count reaches the limit in slot 0 (six), the same call jumps to the draw at 0x2a7 (0x41d-0x427). The draw picks a player from the list and sends it 5 ETH with a CALL whose gas is 0, so it carries only the 2,300-gas stipend (0x2f5); then 0.2 ETH to the house (0x324), and in some draws the balance above 1 ETH to the same player (0x393). Each result is popped, and the draw then clears the count and the sum (0x399-0x3a5).

What brings the next payout: six tickets, which anyone can buy; there is no switch to close it.

At the block: no ticket; the balance is the reserve and no player's.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code (`other-copies`).
- Source: none on Sourcify. The offsets are of the runtime code, read from its disassembly at the block.
- Not executed: the contract's 1.0001 ETH can't cover the 5 ETH prize in a read-only call, and a check can't set a balance.
- Ruled out: another exit for a player: none; the contract has no owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; rebased on the runtime code (entry, draw, the 5 ETH stipend-only send at 0x2f5, the clear), replacing Etherscan line numbers.
- 2026-12-23: #4478: `copies` is 2: 0xd76e0e16 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
