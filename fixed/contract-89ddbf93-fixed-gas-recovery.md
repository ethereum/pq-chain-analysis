---
id: contract-89ddbf93-fixed-gas-recovery
format: 2
title: Oraclize consumer's signature check fails for everyone under EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code with no proxy and no upgrade function; the check dies for good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89ddbf934890b6dfe6205f4ff93f4bbe678c4160'
  code: bytecode
  code_url: https://etherscan.io/address/0x89ddbf934890b6dfe6205f4ff93f4bbe678c4160#code
  copies: 2
  family: 84ff6843d70b8ad5f6b9b273cea3e8f0
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  name: null
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Retire this contract and deploy a version that forwards enough gas to the recovery; this code cannot be
  changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x89ddbf934890b6dfe6205f4ff93f4bbe678c4160'
  has: 60006001610bb8f1
  says: the code calls address 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x89ddbf934890b6dfe6205f4ff93f4bbe678c4160'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x89ddbf934890b6dfe6205f4ff93f4bbe678c4160'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: callback
  selector: '0x89ddbf934890b6dfe6205f4ff93f4bbe678c4160'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Oraclize callbacks with a proof
  for:
  - what
- id: oraclize-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender A's count at block 12,000,000
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: sender A has sent nothing since
  for:
  - what
- id: oraclize-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: Oraclize sender B's count in August 2021
  for:
  - what
- id: oraclize-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: sender B's count in January 2022
  for:
  - what
- id: oraclize-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: sender B has sent nothing since January 2022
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
- contract-1ae204d4-fixed-gas-recovery
---

## What happens

The contract checks a signature by calling the recovery precompile with a constant 3,000 gas. Under EIP-8151 a recovery costs more, so this check fails for every signature, and the code cannot change. It takes Oraclize callbacks, whose known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x89ddbf934890b6dfe6205f4ff93f4bbe678c4160#code) calls address 0x01 with 3,000 gas (PUSH1 0x01 PUSH2 0x0bb8 CALL).

## Reviewer notes

### Mechanism

The same code family as 0x1ae204d4e7e2d39dd93c3fcf7cb43b5389688106 (code hash 0x17bbe5ca7171c590ae26ce2f45cd32523d6b974a3f8bc12046a5ee0ebd2e2890), whose reviewed card (contract-1ae204d4-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-1ae204d4-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
