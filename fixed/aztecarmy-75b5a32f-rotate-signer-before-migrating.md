---
id: aztecarmy-75b5a32f-rotate-signer-before-migrating
format: 2
title: 'AztecArmy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale window has ended. If the owner moves the sale time forward, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  name: AztecArmy
  code: verified
  code_url: https://etherscan.io/address/0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33#code
  copies: 1
  upgradeable: 'no'
  admin: '0x535be773de089565d3d34de074fd6e5783efc2ed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  file: contracts/AztecArmy.sol
  line: 136
  has: return keccak256(abi.encodePacked(_sender)).toEthSignedMessageHash().recover(_signature) == signer;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  file: contracts/AztecArmy.sol
  line: 139
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  fn: signer()(address)
  is: '0x535be773de089565d3d34de074fd6e5783efc2ed'
  says: The signer it keeps in storage is 0x535be773de089565d3d34de074fd6e5783efc2ed at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x535be773de089565d3d34de074fd6e5783efc2ed'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  file: 'contracts/AztecArmy.sol'
  line: 91
  has: 'require(isPresaleActive(), "Presale not active");'
  says: mintPresaleToken, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: At the block isPresaleActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  file: 'contracts/AztecArmy.sol'
  lines:
  - 65
  - 67
  has: 'function setSaleTimestamp(uint _saleTimestamp) external onlyOwner {'
  says: The owner can move the sale time forward with setSaleTimestamp
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33'
  fn: 'owner()(address)'
  is: '0x535be773de089565d3d34de074fd6e5783efc2ed'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 136 checks ECDSA against the stored signer with no isValidSignature selector; only the owner can call setSigner (line 139); signer 0x535b\u2026c2ed has no code."
  claims: "6879239c23f94fa49e767bd8b14b56fa400908babe3c0bde2c91b11d0c44d69d"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isPresaleActive(), \"Presale not active\");') that fails at the block ( fn: 'isPresaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setSaleTimestamp(uint _saleTimestamp) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "c71d9f00e9e8234d21347f9e80e6c3aea2c78507dc656c5a1256ab65581d45a1"
related: []
---

## What happens

AztecArmy checks the signer's ECDSA signature for presale mints, but the presale window has ended. The owner can move the sale time forward; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleTimestamp](https://etherscan.io/address/0x75b5a32fcb3ae2e1a520c5e88693c73a517a6f33#code) change the signer and move the sale time forward, which reopens the presale window; only the owner can call them.
- The signer at the block is [0x535b…c2ed](https://etherscan.io/address/0x535be773de089565d3d34de074fd6e5783efc2ed), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/AztecArmy.sol, line 135) recovers a signer on line 136 and tests it on line 136 against the signer it keeps in storage (signer() returns 0x535be773de089565d3d34de074fd6e5783efc2ed). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/AztecArmy.sol, line 139) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false, so mintPresaleToken, the signed entry, reverts at line 91. The owner, an account without code that has sent transactions, can move the sale time forward with setSaleTimestamp (line 65); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
