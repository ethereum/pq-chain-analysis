---
id: shroomheads-92594d0f-rotate-signer-before-migrating
format: 2
title: 'ShroomHeads: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is paused at the block. If the team reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  name: ShroomHeads
  code: verified
  code_url: https://etherscan.io/address/0x92594d0f692fc2b25a8030573f3ff10abf034bdb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b1e4a8cbb5509dc45ee7591d58dcf059ce8c828'
value:
  usd: 112
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  file: contracts/ShroomHeads.sol
  line: 235
  has: require(signerAddress == ECDSA.recover(digest, _signature), "Not authorized. You need to be whitelisted on
    Dis
  says: privateMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  file: contracts/ShroomHeads.sol
  line: 128
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x927b0aaf0f6d71ae2f952cfb489199af01e40e6c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  file: 'ShroomHeads.sol'
  line: 225
  has: 'require(state == 2, "Sale is paused");'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  fn: 'state()(uint256)'
  is: 0
  says: 'state at the block: privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  file: 'ShroomHeads.sol'
  lines: [135, 136]
  has: 'function setState(uint256 val) external onlyRole(TEAM) { state = val;'
  says: 'the team can set the private state with setState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  fn: 'owner()(address)'
  is: '0x5b1e4a8cbb5509dc45ee7591d58dcf059ce8c828'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-owner-team
  call: '0x92594d0f692fc2b25a8030573f3ff10abf034bdb'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x9b82d2f38fbdf13006bfa741767f793d917e063392737837b580c1c2b1e0bab3', '0x5b1e4a8cbb5509dc45ee7591d58dcf059ce8c828']
  is: true
  says: 'the owner holds the TEAM role'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (state() read; ShroomHeads.sol:225); the team can reopen it with setState (line 135); recovery against the signer, no 1271 selector."
  claims: "0aefb2294d1af3d33099d513f7e109e24d9da8bda0fcd2f8c7de86914efdcc86"
related: []
---

## What happens

ShroomHeads's privateMint checks the stored signer's ECDSA signature, and at the block privateMint is shut: the sale is paused. The team can set the private state; then a signer that takes real code breaks privateMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [privateMint](https://etherscan.io/address/0x92594d0f692fc2b25a8030573f3ff10abf034bdb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setState](https://etherscan.io/address/0x92594d0f692fc2b25a8030573f3ff10abf034bdb#code) change the signer and reopen privateMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x927b…0e6c](https://etherscan.io/address/0x927b0aaf0f6d71ae2f952cfb489199af01e40e6c), an account without code.

## Reviewer notes

### Mechanism

privateMint (contracts/ShroomHeads.sol, line 224) recovers a signer on line 235 and tests it on line 235 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSignerAddress (contracts/ShroomHeads.sol, line 121) writes it, called by setSignerAddress. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: state() is 0, so privateMint reverts at line 225. The owner, an account without code that has sent transactions, holds the TEAM role and can set state 2 with setState (line 135); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
