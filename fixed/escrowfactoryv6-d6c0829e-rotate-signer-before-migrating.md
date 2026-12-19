---
id: escrowfactoryv6-d6c0829e-rotate-signer-before-migrating
format: 2
title: 'EscrowFactoryV6: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'createEscrow is operator-only and operator() is the dead address. The live owner can reopen it with setOperator.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  name: EscrowFactoryV6
  code: verified
  code_url: https://etherscan.io/address/0xd6c0829e2cdb458f755d9d3ab44e934729750f58#code
  copies: 1
  upgradeable: 'no'
  admin: '0x781551402fba10bb3df20a3391da5aa43d5e65d7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4241
impact: liveness
action: Before a signer's account moves to real code, use setApprovers so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  file: contracts/ApproverRegistry.sol
  line: 133
  has: address signer = _recover(digest, approvals[i]);
  says: _checkApprovals recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  file: contracts/EscrowFactoryV6.sol
  line: 345
  has: function setApprovers
  says: setApprovers changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator-gate
  source: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  file: contracts/EscrowFactoryV6.sol
  lines:
  - 277
  - 280
  has: 'modifier onlyOperator() { if (msg.sender != operator) revert NotOperator();'
  says: createEscrow, the only function that reaches _checkApprovals, runs only when msg.sender is operator
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: operator-dead
  call: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  fn: operator()(address)
  is: '0x000000000000000000000000000000000000dEaD'
  says: operator is the dead address, so no account can call createEscrow
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: operator-setter
  source: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  file: contracts/EscrowFactoryV6.sol
  line: 322
  has: function setOperator(address _operator) external onlyOwner
  says: The owner can replace the dead operator with a live one
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xd6c0829e2cdb458f755d9d3ab44e934729750f58'
  fn: owner()(address)
  is: '0x781551402FBa10Bb3dF20A3391DA5AA43d5E65D7'
  says: The owner can reopen createEscrow and replace the signer list
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x781551402fba10bb3df20a3391da5aa43d5e65d7'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x781551402fba10bb3df20a3391da5aa43d5e65d7'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: operator() is 0xdead at the block and gates createEscrow (EscrowFactoryV6.sol:277); setOperator and setApprovers are onlyOwner, owner a codeless EOA"
  claims: "50702cf9438e0dd212f309c82e4dbeed993e82774f5c4d54cebb4e3a64b51d62"
related: []
---

## What happens

EscrowFactoryV6's createEscrow is dormant: operator() is the dead address and createEscrow is onlyOperator. The owner can set a live operator; then createEscrow checks an ECDSA signature against the approver list, failing if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [createEscrow](https://etherscan.io/address/0xd6c0829e2cdb458f755d9d3ab44e934729750f58#code) runs only for msg.sender == operator, then recovers the approvers' signatures with ECDSA.
- [setOperator and setApprovers](https://etherscan.io/address/0xd6c0829e2cdb458f755d9d3ab44e934729750f58#code) replace the operator and the signer list; only the owner can call them.
- operator() is the dead address; the owner is [0x7815…65D7](https://etherscan.io/address/0x781551402fba10bb3df20a3391da5aa43d5e65d7), an account without code.

## Reviewer notes

### Mechanism

_checkApprovals (contracts/ApproverRegistry.sol, line 114) recovers a signer on line 133 and tests it on line 133 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _setApprovers (contracts/ApproverRegistry.sol, line 156) writes it, called by setApprovers. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: createEscrow (line 299) is onlyOperator (line 277) and operator() is the dead address. The owner, an account without code that has sent transactions, can reopen it with setOperator (line 322); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the dead operator and the owner's setOperator that reopens createEscrow; migration notice and rating stand.
