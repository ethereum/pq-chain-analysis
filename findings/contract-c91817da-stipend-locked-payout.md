---
id: contract-c91817da-stipend-locked-payout
format: 2
title: 'Card game pays its players only by a transfer its operator sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the operator deals and pays, by transfer; a coded player''s win reverts, and the next deal is drawn again.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc91817da3c7566e275c01af7bb23f4dbe3e805ed"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc91817da3c7566e275c01af7bb23f4dbe3e805ed#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 478
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep the account you play with free of code that can''t take 2,300 gas until your bet is settled; a win can''t be paid to it.'
evidence_level: bytecode
checks:
- id: fn-7818e9ef
  bytecode: '0xc91817da3c7566e275c01af7bb23f4dbe3e805ed'
  has: '0x637818e9ef'
  says: 'the operator''s settlement function 0x7818e9ef'
  for: [what, evidence-1, justification]
- id: fn-fc223410
  bytecode: '0xc91817da3c7566e275c01af7bb23f4dbe3e805ed'
  has: '0x63fc223410'
  says: 'the betting function 0xfc223410'
  for: [what]
- id: real
  tx: '0x6bd565d45f7c11f49606edd4a7adaf4fc76a38849a5d38b6ae616945ead4035d'
  to: '0xc91817da3c7566e275c01af7bb23f4dbe3e805ed'
  ok: true
  says: 'the real payout, in block 7,656,021'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xd2dfe6d4ef4933c436fe6bba81479c0de7089ebd'
  data: '0x00000000'
  from: '0xd2dfe6d4ef4933c436fe6bba81479c0de7089ebd'
  at: 7656020
  override:
    '0xd2dfe6d4ef4933c436fe6bba81479c0de7089ebd':
      code: '0x3415600657005b7363a6467948d73e18052ed38cea817e586367e90d31611fe0527f7818e9ef448227cc7f2d064da0558ff928c33c3ab9326e20cccbfb464a8294bb610000527fc518bd9800000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073c91817da3c7566e275c01af7bb23f4dbe3e805ed5af161200052611fe0517363a6467948d73e18052ed38cea817e586367e90d3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000015181ff25a98000'
  says: 'the operator''s call pays the stored player 0.095 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xd2dfe6d4ef4933c436fe6bba81479c0de7089ebd'
  data: '0x00000000'
  from: '0xd2dfe6d4ef4933c436fe6bba81479c0de7089ebd'
  at: 7656020
  override:
    '0xd2dfe6d4ef4933c436fe6bba81479c0de7089ebd':
      code: '0x3415600657005b7363a6467948d73e18052ed38cea817e586367e90d31611fe0527f7818e9ef448227cc7f2d064da0558ff928c33c3ab9326e20cccbfb464a8294bb610000527fc518bd9800000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073c91817da3c7566e275c01af7bb23f4dbe3e805ed5af161200052611fe0517363a6467948d73e18052ed38cea817e586367e90d3103612020526040612000f3'
    '0x63a6467948d73e18052ed38cea817e586367e90d':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0xc91817da3c7566e275c01af7bb23f4dbe3e805ed'
  slot: '0x5'
  is: '0x000000000000000000000000d2dfe6d4ef4933c436fe6bba81479c0de7089ebd'
  says: 'the operator is 0xd2dfe6d4'
  for: [evidence-2, justification, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc91817da3c7566e275c01af7bb23f4dbe3e805ed']
  is: 319000000000000000
  says: 'the contract holds 0.319 ETH'
  for: [evidence-2, whose, notes]
- id: block-data
  bytecode: '0xc91817da3c7566e275c01af7bb23f4dbe3e805ed'
  has: '600143034042'
  says: 'the deal hashes the previous block''s hash and the timestamp, so it changes from block to block'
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
  note: "tools/verify_card.py, another model, from --prepare: only the operator settles, by reverting transfer; the deal hashes the block's data (bytecode check), so a reverted win is re-dealt: liveness, per the ruling"
  claims: "e706bd309375fe8b9291f34cb50f9ef6ee1967e81f7b30f8f4da5d69169e00e5"
related: []
---

## What happens

Players bet on a card game here; its operator's call deals a hand from the block's data and pays a win with transfer. If a player's account has code that can't take the 2,300-gas stipend, a winning deal reverts and the next deal, in a later block, draws again. The player loses only its chance.

## Evidence

- [The settlement function](https://etherscan.io/address/0xc91817da3c7566e275c01af7bb23f4dbe3e805ed#code) is for the operator alone; it pays the stored player with transfer, so a refusal reverts the deal.
- [The contract](https://etherscan.io/address/0xc91817da3c7566e275c01af7bb23f4dbe3e805ed#code) holds 0.319 ETH. Its operator is 0xd2dfe6d4; the replayed payout was in block 7,656,021.

## Reviewer notes

### Mechanism

doBet (0xfc223410) stores msg.sender's bet. 0x7818e9ef(bet), only for the operator, draws the cards from the block's data, works out the result and pays the player with a CALL that carries the 2,300-gas stipend; a failure reverts all of it. The operator can call again in another block and get another hand.

At the block: balance 0.319 ETH, operator 0xd2dfe6d4. The replayed payout was in block 7,656,021 (April 2019). Dormant: a player has to bet and the operator to settle.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 7,656,021), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the player can make: none seen in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: impact funds-locked to liveness, by the lead's ruling of 07:08 on #4460 for decentral-art: a deal that reverts is drawn again in another block, so nothing is held for the coded player's win.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
