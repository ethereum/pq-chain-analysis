---
id: contract-be92e39a-fixed-gas-recovery
format: 2
title: A cosigner wallet's signed sends use a fixed 3,000-gas ecrecover
status: candidate
severity: LOW
justification: Signed sends and cosigner changes stop for good; three cosigners can still approve a disband by direct
  call.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  code: bytecode
  code_url: https://etherscan.io/address/0xbe92e39a249affaa13f80508c730cca3759e596e#code
  copies: 2
  family: 589554c0c35c54510ebbef0eb65ffcf7
  upgradeable: 'no'
  name: null
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Move funds by the disband path (three cosigner approvals by direct call, then disbandTo); signed sends will
  fail.
evidence_level: bytecode
checks:
- id: gasbc
  bytecode: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: sendsel
  bytecode: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  has: 6391f34dbd14
  says: the signed send function 0x91f34dbd is in the dispatcher
  for:
  - what
- id: setsel
  bytecode: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  has: 63a0175b9614
  says: the signed cosigner-replacement function 0xa0175b96 is in the dispatcher
  for:
  - what
- id: sendgate
  bytecode: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  has: 5b60025460009033600160a060020a039081169116146106cb5760006000fd
  says: a signed function requires CALLER == the owner in slot 2
  for:
  - whose
- id: owner
  storage: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  slot: '0x2'
  is: '0x0000000000000000000000004a1d6f9bb9a1ad869b9f60873897e524820951c9'
  says: slot 2, the owner, is 0x4a1d...51c9
  for:
  - whose
- id: ownercode
  code: '0x4a1d6f9bb9a1ad869b9f60873897e524820951c9'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: cosigners
  storage: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the cosigner array holds 8 accounts
  for:
  - what
- id: approvals
  storage: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no disband approval is recorded at the block
  for:
  - notes
- id: c0code
  code: '0xa893ac1487b04d2f8baf875d06cd6f5c0b4e87af'
  is: empty
  says: cosigner 0 has no code
  for:
  - notes
- id: approvebody
  bytecode: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  has: 5b6003548110156103875733600160a060020a031660038281
  says: approveDisband compares CALLER with each cosigner in slot 3, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disbandreq
  bytecode: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  has: 5b600254600090819033600160a060020a039081169116146108cc5760006000fd
  says: disbandTo requires CALLER == the owner in slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disbandpay
  bytecode: '0xbe92e39a249affaa13f80508c730cca3759e596e'
  has: 604051600160a060020a0380851691309091163180156108fc02916000818181858888f1
  says: disbandTo then transfers address(this).balance to its argument
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbe92e39a249affaa13f80508c730cca3759e596e'
  is: '0'
  says: it holds no ETH at the block
  for:
  - notes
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
- contract-5ba98b65-fixed-gas-recovery
---

## What happens

This wallet sends ETH or replaces its 8 cosigners only with cosigner signatures checked by a 3,000-gas ecrecover. Under EIP-8151 those checks fail for every signature. The owner can still pay out the whole balance by disband once more than 2 cosigners approve by direct call.

## Evidence

- [Runtime code](https://etherscan.io/address/0xbe92e39a249affaa13f80508c730cca3759e596e#code) calls address 1 with a constant 3,000 gas (0x0bb8).
- [Runtime code](https://etherscan.io/address/0xbe92e39a249affaa13f80508c730cca3759e596e#code): disbandTo pays the whole balance to the owner's choice once more than 2 cosigners approve.

## Reviewer notes

### Mechanism

The same code family as 0x5ba98b652a2fae619f173fe680eacf7358cd1eda (the same code), whose reviewed card (contract-5ba98b65-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner, bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-5ba98b65-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
