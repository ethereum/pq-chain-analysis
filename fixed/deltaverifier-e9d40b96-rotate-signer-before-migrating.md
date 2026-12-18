---
id: deltaverifier-e9d40b96-rotate-signer-before-migrating
format: 2
title: 'DeltaVerifier: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the default admin reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  name: DeltaVerifier
  code: verified
  code_url: https://etherscan.io/address/0xe9d40b96703391464bc6b0ea0b4f0404399aace7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, use addAttester so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  file: contracts/DeltaVerifier.sol
  line: 1021
  has: address signer = digest.recover(attesterSignatures[i]);
  says: _verifyAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  file: contracts/DeltaVerifier.sol
  line: 848
  has: function addAttester
  says: addAttester changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  file: 'DeltaVerifier.sol'
  line: 423
  has: 'external nonReentrant whenNotPaused onlyRole(SUBMITTER_ROLE) returns (uint256) {'
  says: 'submitMintRequest reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: submitMintRequest is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  file: 'DeltaVerifier.sol'
  lines: [889, 890]
  has: 'function unpause() external onlyRole(DEFAULT_ADMIN_ROLE) { _unpause();'
  says: 'the default admin can unpause it with unpause'
  for: [what, evidence-3, notes]
- id: shut-admin-role
  call: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x158b985cc667b4e022ad05b99e89007790da66e2']
  is: true
  says: '0x158b…66e2 holds the default admin role'
  for: [what, notes]
- id: shut-admin-unpause
  call: '0xe9d40b96703391464bc6b0ea0b4f0404399aace7'
  data: '0x3f4ba83a'
  from: '0x158b985cc667b4e022ad05b99e89007790da66e2'
  is: '0x'
  says: 'unpause succeeds from the default admin'
  for: [what, notes]
- id: shut-admin-threshold
  call: '0x158b985cc667b4e022ad05b99e89007790da66e2'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the default admin is a Safe with a threshold of 2'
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
  note: "tools/verify_card.py, another model, from --prepare: submitMintRequest is shut at the block (paused() read; DeltaVerifier.sol:423); the default admin can reopen it with unpause (line 889); recovery against the signer, no 1271 selector."
  claims: "9845879fcf51790ec64aa6b2f4ec5c123ff89a86f5d2fa1f9cbd012e3d5cb840"
related: []
---

## What happens

DeltaVerifier's submitMintRequest checks the stored signer's ECDSA signature and is shut at the block: the contract is paused. If the default admin reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verifyAttestation](https://etherscan.io/address/0xe9d40b96703391464bc6b0ea0b4f0404399aace7#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addAttester](https://etherscan.io/address/0xe9d40b96703391464bc6b0ea0b4f0404399aace7#code) changes who may sign; only a role holder can call it.
- At the block the contract is paused; the default admin can unpause it with [unpause](https://etherscan.io/address/0xe9d40b96703391464bc6b0ea0b4f0404399aace7#code).

## Reviewer notes

### Mechanism

_verifyAttestation (contracts/DeltaVerifier.sol, line 1005) recovers a signer on line 1021 and tests it on line 1021 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addAttester (contracts/DeltaVerifier.sol, line 848) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so submitMintRequest reverts in whenNotPaused (line 423). Its default admin, a Safe with a threshold of 2 (0x158b…66e2), can unpause it with unpause (line 889): an eth_call from it succeeds; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
