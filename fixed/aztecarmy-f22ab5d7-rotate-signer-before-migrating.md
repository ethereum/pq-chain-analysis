---
id: aztecarmy-f22ab5d7-rotate-signer-before-migrating
format: 2
title: 'AztecArmy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  name: AztecArmy
  code: verified
  code_url: https://etherscan.io/address/0xf22ab5d7a4b04017f84ff708bc4391899582e494#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9db8ee2ed9cfa3dfd6c3b5f19f9e5430cd29e09'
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
  source: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  file: AztecArmy.sol
  line: 1537
  has: return keccak256(abi.encodePacked(_sender)).toEthSignedMessageHash().recover(_signature) == signer;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  file: AztecArmy.sol
  line: 1540
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  fn: signer()(address)
  is: '0xb9db8ee2ed9cfa3dfd6c3b5f19f9e5430cd29e09'
  says: The signer it keeps in storage is 0xb9db8ee2ed9cfa3dfd6c3b5f19f9e5430cd29e09 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb9db8ee2ed9cfa3dfd6c3b5f19f9e5430cd29e09'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  file: 'AztecArmy.sol'
  line: 1492
  has: 'require(isPresaleActive(), "Presale not active");'
  says: 'mintPresaleToken reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  fn: 'saleTimestamp()(uint256)'
  is: 1697563800
  says: 'saleTimestamp at the block: mintPresaleToken is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  file: 'AztecArmy.sol'
  lines: [1466, 1468]
  has: 'function setSaleTimestamp(uint _saleTimestamp) external onlyOwner { require(presaleTimestamp < _saleTimestamp, "presaleTimestamp >= saleTimestamp"); saleTimestamp = _saleTimestamp;'
  says: 'the owner can move the dates with setSaleTimestamp'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xf22ab5d7a4b04017f84ff708bc4391899582e494'
  fn: 'owner()(address)'
  is: '0xb9db8ee2ed9cfa3dfd6c3b5f19f9e5430cd29e09'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (AztecArmy.sol:1537) compares an ECDSA recovery to the stored signer, a code-less account; there is no 1271 path, and setSigner (line 1540, onlyOwner) replaces the signer."
  claims: "40fe68bb3af3af91786dbfa8095874873c0de251631f79e98397ae3480c7b9af"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresaleToken is shut at the block (saleTimestamp() read; AztecArmy.sol:1492); the owner can reopen it with setSaleTimestamp (line 1466); recovery against the signer, no 1271 selector."
  claims: "175adfd89756ac4ff3c0bc66ec0119e6f9eab36b22285c2966118ab850433c95"
related: []
---

## What happens

AztecArmy's mintPresaleToken checks the stored signer's ECDSA signature and is shut at the block: the presale window closed in October 2023, when the sale started. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [verifySignature](https://etherscan.io/address/0xf22ab5d7a4b04017f84ff708bc4391899582e494#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleTimestamp](https://etherscan.io/address/0xf22ab5d7a4b04017f84ff708bc4391899582e494#code) change the signer and reopen mintPresaleToken, which is shut at the block.
- The signer at the block is [0xb9db…9e09](https://etherscan.io/address/0xb9db8ee2ed9cfa3dfd6c3b5f19f9e5430cd29e09), an account without code.

## Reviewer notes

### Mechanism

verifySignature (AztecArmy.sol, line 1536) recovers a signer on line 1537 and tests it on line 1537 against the signer it keeps in storage (signer() returns 0xb9db8ee2ed9cfa3dfd6c3b5f19f9e5430cd29e09). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (AztecArmy.sol, line 1540) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false, since saleTimestamp() (October 2023) has passed, so mintPresaleToken reverts at line 1492. The owner, an account without code that has sent transactions, can move the dates with setSaleTimestamp (line 1466) and setPresaleTimestamp; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
