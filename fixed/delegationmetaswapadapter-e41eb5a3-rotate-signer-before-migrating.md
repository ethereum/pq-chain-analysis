---
id: delegationmetaswapadapter-e41eb5a3-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd'
  name: DelegationMetaSwapAdapter
  code: verified
  code_url: https://etherscan.io/address/0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0403b32f54d0bd752113f4009e8b534c6669f44'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSwapApiSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd'
  file: src/helpers/DelegationMetaSwapAdapter.sol
  line: 435
  has: address recoveredSigner_ = ECDSA.recover(ethSignedMessageHash_, _signatureData.signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd'
  file: src/helpers/DelegationMetaSwapAdapter.sol
  line: 436
  has: if (recoveredSigner_ != swapApiSigner) revert InvalidApiSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd'
  file: src/helpers/DelegationMetaSwapAdapter.sol
  line: 333
  has: function setSwapApiSigner
  says: setSwapApiSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd'
  fn: swapApiSigner()(address)
  is: '0x533fbf047ed13c20e263e2576e41c747206d1348'
  says: The signer it keeps in storage is 0x533fbf047ed13c20e263e2576e41c747206d1348 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x533fbf047ed13c20e263e2576e41c747206d1348'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validateSignature (line 435-436) compares ECDSA.recover to stored swapApiSigner, no 1271 path; onlyOwner setSwapApiSigner (line 333) replaces it; signer 0x533f\u20261348 has no code."
  claims: "8495acc4451846a012cb510c0dcbf891912bed1989f23b0bab90908e282334c3"
related: []
---

## What happens

This contract checks an ECDSA signature in _validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSwapApiSigner changes the signer.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSwapApiSigner](https://etherscan.io/address/0xe41eb5a3f6e35f1a8c77113f372892d09820c3fd#code) changes the signer; only the owner can call it.
- The signer at the block is [0x533f…1348](https://etherscan.io/address/0x533fbf047ed13c20e263e2576e41c747206d1348), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (src/helpers/DelegationMetaSwapAdapter.sol, line 429) recovers a signer on line 435 and tests it on line 436 against the signer it keeps in storage (swapApiSigner() returns 0x533fbf047ed13c20e263e2576e41c747206d1348). Neither isValidSignature selector is in the code, so that account is never asked. setSwapApiSigner (src/helpers/DelegationMetaSwapAdapter.sol, line 333) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
