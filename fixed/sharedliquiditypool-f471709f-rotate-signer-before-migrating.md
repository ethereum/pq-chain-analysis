---
id: sharedliquiditypool-f471709f-rotate-signer-before-migrating
format: 2
title: 'SharedLiquidityPool: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1'
  name: SharedLiquidityPool
  code: verified
  code_url: https://etherscan.io/address/0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbbf213a88aa689bcdccf8a4eae16a09114618962'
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
  source: '0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1'
  file: pools.sol
  line: 286
  has: require(_recoverSigner(digest, signature) == backendSigner, "BAD_SIGNATURE");
  says: withdrawForRepayment recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1'
  file: pools.sol
  line: 143
  has: function setBackendSigner
  says: setBackendSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1'
  fn: backendSigner()(address)
  is: '0xbbf213a88aa689bcdccf8a4eae16a09114618962'
  says: The signer it keeps in storage is 0xbbf213a88aa689bcdccf8a4eae16a09114618962 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbbf213a88aa689bcdccf8a4eae16a09114618962'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdrawForRepayment requires ecrecover == backendSigner (pools.sol:286, 376), no 1271 selector; setBackendSigner (143) is onlyOwner; signer 0xbbf2\u20268962 has no code at the block."
  claims: "2bb9bf3365f57d11269d57d3541e0da9c9516dac8e59d529391490a702209704"
related: []
---

## What happens

SharedLiquidityPool accepts a call to withdrawForRepayment only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBackendSigner changes the signer.

## Evidence

- [withdrawForRepayment](https://etherscan.io/address/0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBackendSigner](https://etherscan.io/address/0xf471709f8c016fbaf4b300bd1cb9c8575f200ba1#code) changes the signer; only the owner can call it.
- The signer at the block is [0xbbf2…8962](https://etherscan.io/address/0xbbf213a88aa689bcdccf8a4eae16a09114618962), an account without code.

## Reviewer notes

### Mechanism

withdrawForRepayment (pools.sol, line 272) recovers a signer on line 286 and tests it on line 286 against the signer it keeps in storage (backendSigner() returns 0xbbf213a88aa689bcdccf8a4eae16a09114618962). Neither isValidSignature selector is in the code, so that account is never asked. setBackendSigner (pools.sol, line 143) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
