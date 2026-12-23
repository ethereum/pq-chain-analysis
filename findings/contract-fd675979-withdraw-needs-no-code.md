---
id: contract-fd675979-withdraw-needs-no-code
format: 2
title: "Depositors who move their account to code cannot withdraw their ETH"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a depositor moves its account to code; then both payouts, withdraw and the fallback, refuse it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfd6759790d94ca60dc3cbf635e06eac681f1807d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 469
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell depositors to withdraw their ETH before they move their accounts to code."
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gate shown by caller-with-code and caller-code-override; fallback-gated shows the fallback gated too; the 471-byte code's one ETH-sending CALL (0x17c) pays the caller."
  claims: "93e9ecb4849732ba114d90c221cd18e5046c9f305308311387e49f64fb4f5575"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: the only depositor is the contract's deployer; whose users to operator."
  claims: "ea8dac54609589406474556122c4b2bf488cab996dcb33a057a6a8dc66df9e21"
related: []
checks:
- id: "withdraw-selector"
  bytecode: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "balance-selector"
  bytecode: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  has: "636ca34ea2"
  says: "the dispatcher carries the selector of balances_"
  for:
  - "evidence-1"
  - "notes"
- id: "gate-reason"
  bytecode: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "depositor-balance"
  call: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  fn: "balances_(address)(uint256)"
  args:
  - "0x06959f59dba49a81c98ac17bc77193d720180808"
  is: 300000000000000000
  says: "the depositor has 0.3 ETH in the vault"
  for:
  - "evidence-2"
  - "whose"
  - "notes"
- id: "caller-without-code"
  call: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  data: "0x3ccfd60b"
  from: "0x06959f59dba49a81c98ac17bc77193d720180808"
  is: "0x"
  says: "withdraw called from the depositor, which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0x06959f59dba49a81c98ac17bc77193d720180808"
  is: "empty"
  says: "the depositor has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0x06959f59dba49a81c98ac17bc77193d720180808"
  is: 56
  says: "the depositor's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "weth-code"
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - "evidence-2"
- id: "caller-code-override"
  call: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  data: "0x3ccfd60b"
  from: "0x06959f59dba49a81c98ac17bc77193d720180808"
  override:
    "0x06959f59dba49a81c98ac17bc77193d720180808":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the depositor's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "code-size"
  bytecode: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  has: "5b50803b801561013e57"
  says: "the withdraw path reads the caller's code size and jumps on whether it is zero"
  for:
  - "what"
  - "evidence-1"
- id: "contract-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  is: 300000000000000000
  says: "the contract holds 0.3 ETH"
  for:
  - "notes"
- id: "fallback-gated"
  call: "0xfd6759790d94ca60dc3cbf635e06eac681f1807d"
  data: "0xdeadbeef"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "the fallback, called with data that matches no function from an address with code, reverts at the same check"
  for:
  - "what"
  - "justification"
- id: deployer
  tx: '0x25c2fd94bc365ef4b32e744caec3ded7302d9bf9c864fb857c8e73992ca54306'
  ok: true
  says: 0x06959f59 deployed the contract in this transaction
  for:
  - whose
  - notes
- id: deployer-balance
  call: '0xfd6759790d94ca60dc3cbf635e06eac681f1807d'
  fn: balances_(address)(uint256)
  args:
  - '0x06959f59dba49a81c98ac17bc77193d720180808'
  is: '300000000000000000'
  says: the deployer's recorded balance is 0.3 ETH, all the contract holds
  for:
  - whose
  - notes
---


## What happens

This unverified vault keeps each depositor's ETH and pays it only through withdraw and its fallback, both of which refuse a caller that has code. A depositor whose account moves to code can no longer withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0xfd6759790d94ca60dc3cbf635e06eac681f1807d#code) carries the selector of withdraw, a balances_ getter and the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [depositor 0x0695...](https://etherscan.io/address/0x06959f59dba49a81c98ac17bc77193d720180808), owed 0.3 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code keeps balances in a mapping read by balances_(address) (selector 0x6ca34ea2); its payable fallback first pays out the caller's stored balance through the same gated routine, then stores msg.value as the caller's balance. withdraw (selector 0x3ccfd60b) requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero; it then pays the caller's stored balance and clears it. No other entry reaches the payout routine. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: balances_(0x0695...) gives 0.3 ETH, equal to the contract balance; withdraw from 0x0695... (no code, 56 transactions) succeeds; from WETH it reverts with "sorry humans only"; with a state override that gives 0x0695... one byte of code it reverts with the same reason; the fallback called from WETH reverts with the same reason. The contract holds 0.3 ETH.
- Whose: the one depositor, 0x06959f59, is the account that deployed the contract; its 0.3 ETH is the whole balance and nobody else is recorded, so it is the operator's.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): the fallback found to reach the same gated payout; What, justification and Mechanism corrected; code-size, balance and fallback checks added.
- 2026-12-20: #3960 read at block 26,670,000 (all transaction senders): 1 depositor owed 0.30000000 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
- 2026-12-23: #4849: the only depositor is the contract's deployer; `whose` users to operator.
