---
id: hotleads-e9313720-rotate-signer-before-migrating
format: 2
title: 'Hotleads: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is closed and empty at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  name: Hotleads
  code: verified
  code_url: https://etherscan.io/address/0xe93137209d3cee26b5eca4b406798cdcd4b1f180#code
  copies: 1
  admin: '0x95cc8265edf5ab14427f027c4be0746e513b3468'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAddresses before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  file: contracts/Hotleads.sol
  line: 65
  has: require(_recoverSigner(msg.sender, _sig) == SIGNER, "Not on allowlist");
  says: commitACrime recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  file: contracts/Hotleads.sol
  line: 104
  has: function setAddresses
  says: setAddresses changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  file: 'Hotleads.sol'
  line: 62
  has: 'require(opened || msg.sender == owner(), "Not opened");'
  says: 'commitACrime reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  fn: 'opened()(bool)'
  is: false
  says: 'opened at the block: commitACrime is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  file: 'Hotleads.sol'
  lines: [118, 119]
  has: 'function setOpened(bool _flag) external onlyOwner { opened = _flag;'
  says: 'the owner can open it and stock it with setOpened'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  fn: 'owner()(address)'
  is: '0x95cc8265edf5ab14427f027c4be0746e513b3468'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-empty
  call: '0xe93137209d3cee26b5eca4b406798cdcd4b1f180'
  data: '0xf3e290d200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x95cc8265edf5ab14427f027c4be0746e513b3468'
  reverts_with: 'No more...'
  says: 'a simulated commitACrime from the owner fails at line 63: no crime report is left'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: commitACrime requires ECDSA recovery == stored SIGNER (Hotleads.sol:65), no 1271 selector; owner-only setAddresses (line 111) replaces it and the owner is a live EOA"
  claims: "cd9d0f02998ca71fdc3524d4465375820e7276784beb77596eb4be593d560e3b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: commitACrime is shut at the block (opened() read; Hotleads.sol:62); the owner can reopen it with setOpened (line 118); recovery against the signer, no 1271 selector."
  claims: "10676e95c4579eea9cb1988e7c5c58300db9bf474ded5b522f1fd55ed10d7210"
related: []
---

## What happens

Hotleads's commitACrime checks the stored signer's ECDSA signature and is shut at the block: the sale is not opened and no crime report is left. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [commitACrime](https://etherscan.io/address/0xe93137209d3cee26b5eca4b406798cdcd4b1f180#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAddresses](https://etherscan.io/address/0xe93137209d3cee26b5eca4b406798cdcd4b1f180#code) changes the signer; only the owner can call it.
- At the block the sale is not opened and no crime report is left; the owner can open it and stock it with [setOpened](https://etherscan.io/address/0xe93137209d3cee26b5eca4b406798cdcd4b1f180#code).

## Reviewer notes

### Mechanism

commitACrime (contracts/Hotleads.sol, line 61) recovers a signer on line 65 and tests it on line 65 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAddresses (contracts/Hotleads.sol, line 104) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: opened() is false, so only the owner may call commitACrime (line 62), and the contract holds no crime report, so even the owner's call reverts "No more..." at line 63. The owner, an account without code that has sent transactions, can open it with setOpened (line 118) and stock it by sending reports; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
