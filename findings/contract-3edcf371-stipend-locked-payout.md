---
id: contract-3edcf371-stipend-locked-payout
format: 2
title: 'Mining fund, open for deposits, pays back only by sends others trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may run the payout and loses nothing if it fails; a coded contributor''s share is marked paid and stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3edcf371c7cd31e90443e2a700d11aa608bdf397"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3edcf371c7cd31e90443e2a700d11aa608bdf397#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1499
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Contribute only from an account free of code that can''t take 2,300 gas; the operator should close contributions or let users claim.'
evidence_level: bytecode
checks:
- id: fn-triger
  selector: '0x3edcf371c7cd31e90443e2a700d11aa608bdf397'
  fn: Triger()
  says: 'the code has the payout function Triger()'
  for: [what, evidence-1, justification]
- id: push
  bytecode: '0x3edcf371c7cd31e90443e2a700d11aa608bdf397'
  has: '0x600160a060020a03169190839082818181858883f150505050'
  says: 'a CALL to a stored contributor with only the stipend, whose result is dropped'
  for: [what, evidence-1, justification, action]
- id: open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x733edcf371c7cd31e90443e2a700d11aa608bdf39731611fe0527f7e7307c500000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f0000000000000000000000000000000000000000000000000de0b6b3a7640000733edcf371c7cd31e90443e2a700d11aa608bdf3975af161200052611fe051733edcf371c7cd31e90443e2a700d11aa608bdf3973103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 'a third party can contribute 1 ETH now, and the contract keeps it'
  for: [what, evidence-2, notes]
- id: contributed
  call: '0x3edcf371c7cd31e90443e2a700d11aa608bdf397'
  fn: ContributedAmount()(uint256)
  is: 0
  says: 'no contribution is on record'
  for: [evidence-2, whose, notes]
- id: hardware
  call: '0x3edcf371c7cd31e90443e2a700d11aa608bdf397'
  fn: CashForHardwareReturn()(uint256)
  is: 1000000000000000000
  says: 'the 1 ETH held is the hardware pot'
  for: [evidence-2, whose, notes]
- id: operator
  storage: '0x3edcf371c7cd31e90443e2a700d11aa608bdf397'
  slot: '0x0'
  is: '0x0000000000000000000000005149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  says: 'the operator is 0x5149ebf2'
  for: [notes]
- id: op-nonce
  nonce: '0x5149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  is: 3615
  says: 'the operator has sent 3,615 transactions'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x3edcf371c7cd31e90443e2a700d11aa608bdf397']
  is: 1000000000000000000
  says: 'the contract holds 1 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Triger pays contributors by a stipend-only CALL whose result is dropped (bytecode check push); contributions are open (run) and none is on record: dormant until one (#4338 r5)"
  claims: "c80e535c89cefc25fb8b3022b3cb2572caa088110d9554bc290e376ba1930d09"
related: []
---

## What happens

This contract takes contributions to a mining venture and pays them back in 30 daily parts when someone calls Triger, with 2,300-gas sends. A contributor whose account has code that can't take that gas gets nothing, yet the part is marked paid. Contributions are open but none is on record.

## Evidence

- [Triger](https://etherscan.io/address/0x3edcf371c7cd31e90443e2a700d11aa608bdf397#code) sends each contributor its part, ignores a failure and records the part as paid; contributors have no claim of their own.
- [The contract](https://etherscan.io/address/0x3edcf371c7cd31e90443e2a700d11aa608bdf397#code) holds 1 ETH, the operator's pot for hardware returns. A third party's 1 ETH contribution is still accepted at the block.

## Reviewer notes

### Mechanism

A sibling contract with verified source, EthDig 0xa9e2320d, names the functions: Contribute and ContributeWithSender store the contributor, and Triger sends each one its daily part, and later the principal, with send, raising AlreadyPaid whatever the result. This one's code is a later version, read from its disassembly: the same CALL with gas 0 plus value, result popped. ETH left behind by a failed send counts as free balance.

What brings the next payout: a contribution, which anyone can make (limit 10 ETH), and a call to Triger a day later.

At the block: ContributedAmount 0, FreezedCash 0, CashForHardwareReturn 1 ETH, which the operator 0x5149ebf2 can withdraw. Nothing is owed to a contributor. The operator's nonce is 3,615 at the block and at block 20,000,000.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. The offsets are of the runtime code, read from its disassembly.
- Executed as a read-only call: a third party's Contribute with 1 ETH succeeds and the contract keeps the ETH. The payout itself was read, not run: none is due.
- Ruled out: a claim only the contributor can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed as dormant (#4338 ruling 5): contributions are open and none is on record.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
