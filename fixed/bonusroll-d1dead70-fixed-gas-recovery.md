---
id: bonusroll-d1dead70-fixed-gas-recovery
format: 2
title: Bonus roll game can never settle a roll once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The random-number proof check gives signature recovery a fixed 3,000 gas, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  name: BONUSROLL
  code: verified
  code_url: https://etherscan.io/address/0xd1dead7078d01cc84059614e03c19dba2e8d18db#code
  copies: 2
  family: ed3fae7663c765ee37ed68310ace6d65
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Stop offering rolls in this game before EIP-8151 activates; its code cannot be changed.
evidence_level: source
checks:
- id: fixed-gas
  bytecode: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  has: 6001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - justification
  - what
- id: fixed-gas-src
  source: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  file: BONUSROLL.sol
  line: 1137
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the recovery 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: roll
  source: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  file: BONUSROLL.sol
  lines:
  - 1391
  - 1401
  has: getRandom();
  says: roll queues the player and asks for a random number
  for:
  - what
- id: callback
  source: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  file: BONUSROLL.sol
  lines:
  - 1408
  - 1410
  has: oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0
  says: the roll settles only when the proof verifies
  for:
  - what
- id: stop
  source: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  file: BONUSROLL.sol
  line: 1418
  has: LedgerFailed("Stopping");
  says: after repeated proof failures the callback stops
  for:
  - evidence-1
  - what
- id: payout
  source: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  file: BONUSROLL.sol
  line: 1442
  has: tempPlayer.transfer((address(this).balance).div(2));
  says: a winning roll pays half the balance
  for:
  - what
- id: no-proxy
  storage: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the address is not an EIP-1967 proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1dead7078d01cc84059614e03c19dba2e8d18db'
  is: 0
  says: it holds no ETH at the block
  for:
  - what
- id: oracle-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: oracle sender count at block 12,000,000
  for:
  - what
- id: oracle-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oracle-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: second oracle sender at block 13,000,000
  for:
  - what
- id: oracle-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: second oracle sender by January 2022
  for:
  - what
- id: oracle-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews: []
related:
- bonusroll-06c2eec9-fixed-gas-recovery
---

## What happens

A roll pays half the ETH to the player when a proof-checked Oraclize random number wins. The proof check gives signature recovery a fixed 3,000 gas, so after EIP-8151 every proof fails and no roll settles. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [proof check](https://etherscan.io/address/0xd1dead7078d01cc84059614e03c19dba2e8d18db#code) calls the recovery with a constant 3,000 gas; a failed proof only emits LedgerFailed and asks again.

## Reviewer notes

### Mechanism

The same code family as 0x06c2eec9ce3188301757531aee971fdbb9a7f0b1 (code hash 0x3e858c7ddd460c7fb7af1e616f1c003829f19d31bbd3855182d2a94ee8b45640), whose reviewed card (bonusroll-06c2eec9-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (eth) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (bonusroll-06c2eec9-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
