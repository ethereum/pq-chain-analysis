---
id: cmai-02447561-rotate-signer-before-migrating
format: 2
title: 'CMAI: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x024475619e5d37cf7b5b445e943dbeb7edd2f408'
  name: CMAI
  code: verified
  code_url: https://etherscan.io/address/0x024475619e5d37cf7b5b445e943dbeb7edd2f408#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc68d25bafa1aa8be5ad488f0b74a328413efccfc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setNetworkValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x024475619e5d37cf7b5b445e943dbeb7edd2f408'
  file: contracts/CMAI.sol
  line: 242
  has: address signer = ECDSA.recover(permitDigest, validationProof);
  says: validationProofVerification recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x024475619e5d37cf7b5b445e943dbeb7edd2f408'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x024475619e5d37cf7b5b445e943dbeb7edd2f408'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x024475619e5d37cf7b5b445e943dbeb7edd2f408'
  file: contracts/CMAI.sol
  line: 244
  has: if (signer != networkValidator) revert InvalidValidationProof();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x024475619e5d37cf7b5b445e943dbeb7edd2f408'
  file: contracts/CMAI.sol
  line: 162
  has: function setNetworkValidator
  says: setNetworkValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x024475619e5d37cf7b5b445e943dbeb7edd2f408'
  fn: networkValidator()(address)
  is: '0x47873cc06a327c5a425c4cf4ee4ca5c90a2b3caf'
  says: The signer it keeps in storage is 0x47873cc06a327c5a425c4cf4ee4ca5c90a2b3caf at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x47873cc06a327c5a425c4cf4ee4ca5c90a2b3caf'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: CMAI.sol:242-244 recovers with ECDSA and compares to stored networkValidator (codeless 0x4787\u20263caf); no 1271 selector; owner-only setNetworkValidator (line 162) rotates it."
  claims: "b510e1bb16b21c069c1e38f8c898c6067ada1644084fe34fe0e44e649f661199"
related: []
---

## What happens

CMAI checks an ECDSA signature in validationProofVerification and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setNetworkValidator changes the signer.

## Evidence

- [validationProofVerification](https://etherscan.io/address/0x024475619e5d37cf7b5b445e943dbeb7edd2f408#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setNetworkValidator](https://etherscan.io/address/0x024475619e5d37cf7b5b445e943dbeb7edd2f408#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4787…3caf](https://etherscan.io/address/0x47873cc06a327c5a425c4cf4ee4ca5c90a2b3caf), an account without code.

## Reviewer notes

### Mechanism

validationProofVerification (contracts/CMAI.sol, line 233) recovers a signer on line 242 and tests it on line 244 against the signer it keeps in storage (networkValidator() returns 0x47873cc06a327c5a425c4cf4ee4ca5c90a2b3caf). Neither isValidSignature selector is in the code, so that account is never asked. setNetworkValidator (contracts/CMAI.sol, line 162) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
