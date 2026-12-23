---
id: fintoqhybridvesting-360223ca-rotate-signer-before-migrating
format: 2
title: 'FintoqHybridVesting: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x360223caa5649f0400c41b5d922fd26c9be98bec'
  name: FintoqHybridVesting
  code: verified
  code_url: https://etherscan.io/address/0x360223caa5649f0400c41b5d922fd26c9be98bec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2855145c5639b3e607653ed3d3f97d3d5c3a2393'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setBackendSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x360223caa5649f0400c41b5d922fd26c9be98bec'
  file: contracts/FintoqHybridVesting.sol
  line: 89
  has: 'require(ethSignedMessageHash.recover(signature) == backendSigner, "Invalid signature: unauthorized allocation"'
  says: claimFundraising recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x360223caa5649f0400c41b5d922fd26c9be98bec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x360223caa5649f0400c41b5d922fd26c9be98bec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x360223caa5649f0400c41b5d922fd26c9be98bec'
  file: contracts/FintoqHybridVesting.sol
  line: 71
  has: function setBackendSigner
  says: setBackendSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x360223caa5649f0400c41b5d922fd26c9be98bec'
  fn: backendSigner()(address)
  is: '0xc18dc974a75971bd9c73c944a8f33e3cf6b45829'
  says: The signer it keeps in storage is 0xc18dc974a75971bd9c73c944a8f33e3cf6b45829 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc18dc974a75971bd9c73c944a8f33e3cf6b45829'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimFundraising (line 89) checks the recovered address against the stored backendSigner, and no ERC-1271 selector is in the code. The owner can change it with setBackendSigner (line 71), and the signer 0xc18d\u20265829 has no code."
  claims: "b3c925d18cbc166a491710b6434cceb939f6c0412e8dba686c244a951db0daf8"
related: []
---

## What happens

FintoqHybridVesting accepts a call to claimFundraising only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBackendSigner changes the signer.

## Evidence

- [claimFundraising](https://etherscan.io/address/0x360223caa5649f0400c41b5d922fd26c9be98bec#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBackendSigner](https://etherscan.io/address/0x360223caa5649f0400c41b5d922fd26c9be98bec#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc18d…5829](https://etherscan.io/address/0xc18dc974a75971bd9c73c944a8f33e3cf6b45829), an account without code.

## Reviewer notes

### Mechanism

claimFundraising (contracts/FintoqHybridVesting.sol, line 83) recovers a signer on line 89 and tests it on line 89 against the signer it keeps in storage (backendSigner() returns 0xc18dc974a75971bd9c73c944a8f33e3cf6b45829). Neither isValidSignature selector is in the code, so that account is never asked. setBackendSigner (contracts/FintoqHybridVesting.sol, line 71) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
