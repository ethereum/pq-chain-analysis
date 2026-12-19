---
id: crocodoods-1e6b568b-rotate-signer-before-migrating
format: 2
title: 'Crocodoods: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claim is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  name: Crocodoods
  code: verified
  code_url: https://etherscan.io/address/0x1e6b568b1578988182b10e37b6db72b09abea846#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e0196d05935145fe221801d0a2efa6fb21c5bd8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  file: contracts/VerifySignature.sol
  line: 30
  has: .recover(_signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  file: contracts/VerifySignature.sol
  line: 23
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state-condition
  source: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  file: Crocodoods.sol
  lines:
  - 47
  - 48
  has: if(currentState == ContractState.PAUSED || currentState == ContractState.REVEALED) revert SaleNotOpen();
  says: claim reverts while the state is paused or revealed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-paused
  call: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  fn: currentState()(uint8)
  is: 0
  says: The contract state is the first one, PAUSED, at the block
  for:
  - what
  - evidence-3
  - notes
- id: state-setter
  source: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  file: Crocodoods.sol
  lines:
  - 77
  - 78
  has: function changeContractState(ContractState _state) external onlyOwner { currentState = _state;
  says: The owner can reopen the sale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  fn: owner()(address)
  is: '0x8e0196d05935145fe221801d0a2efa6fb21c5bd8'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  file: 'Crocodoods.sol'
  lines: [47, 48]
  has: 'if(currentState == ContractState.PAUSED || currentState == ContractState.REVEALED) revert SaleNotOpen();'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  fn: 'currentState()(uint8)'
  is: 0
  says: 'currentState at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  file: 'Crocodoods.sol'
  lines: [77, 78]
  has: 'function changeContractState(ContractState _state) external onlyOwner { currentState = _state;'
  says: 'the owner can set the state it needs with changeContractState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1e6b568b1578988182b10e37b6db72b09abea846'
  fn: 'owner()(address)'
  is: '0x8e0196d05935145fe221801d0a2efa6fb21c5bd8'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (VerifySignature.sol:27-31) accepts only an ECDSA match with the stored signer; no 1271 selector; owner-only updateSigner (line 23) replaces it; the owner is a live account."
  claims: "a5b30a02ecd8a17f3541b52ade22a77db0a4e0d38282ed999e7b14c74c10137c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim reverts while PAUSED (Crocodoods.sol:47) and currentState() is 0; the owner can reopen it with changeContractState (line 77)."
  claims: "5a8362252e8aac65708099238c926451343fcd000a01dbe9536cbfe5a496363c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (currentState() read; Crocodoods.sol:47); the owner can reopen it with changeContractState (line 77); recovery against the signer, no 1271 selector."
  claims: "ad793ca2603ab57618fa0c3d828d4b2e216e1eb481ad88ba4d03b5533f453aba"
related: []
---

## What happens

Crocodoods's claim checks the stored signer's ECDSA signature, and at the block claim is shut: currentState is not in the state claim needs. The owner can set the state it needs; then a signer that takes real code breaks claim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claim](https://etherscan.io/address/0x1e6b568b1578988182b10e37b6db72b09abea846#code) reverts while the state is paused, then recovers the signature with ECDSA against the stored signer.
- [changeContractState and changeContractState](https://etherscan.io/address/0x1e6b568b1578988182b10e37b6db72b09abea846#code) change the signer and reopen claim, which is shut at the block.
- The state is paused; the owner is [0x8e01…5bd8](https://etherscan.io/address/0x8e0196d05935145fe221801d0a2efa6fb21c5bd8), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/VerifySignature.sol, line 27) recovers a signer on line 30 and tests it on line 30 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/VerifySignature.sol, line 23) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentState() is 0 (PAUSED) and claim reverts on lines 47-48. The owner, an account without code that has sent transactions, can reopen it with changeContractState (line 77); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: currentState() is 0 at the block, so claim reverts (line 47). The owner, an account without code that has sent transactions, can set the state it needs with changeContractState (line 77); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused sale and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
