---
id: matrixdao-ea0d9833-rotate-signer-before-migrating
format: 2
title: 'MatrixDao: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea0d98337bdf31cf1f98bb4aab8caa10c7745746'
  name: MatrixDao
  code: verified
  code_url: https://etherscan.io/address/0xea0d98337bdf31cf1f98bb4aab8caa10c7745746#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c075e4fcc2cb8a7a70ce408faf301bf6a78de71'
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
  source: '0xea0d98337bdf31cf1f98bb4aab8caa10c7745746'
  file: contract/MatrixDao.sol
  line: 88
  has: return ethHashMessage.recover(_signature) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xea0d98337bdf31cf1f98bb4aab8caa10c7745746'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xea0d98337bdf31cf1f98bb4aab8caa10c7745746'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xea0d98337bdf31cf1f98bb4aab8caa10c7745746'
  file: contract/MatrixDao.sol
  line: 66
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAuthorized (MatrixDao.sol:88) compares the ECDSA recovery with stored signer, there is no 1271 selector, and owner-only setSigner (line 66) can rotate it; the owner is a live account with no code"
  claims: "0d962234044eb6c0df9850888c226f2e52ba6d12b9c7f87d952a92910948be7b"
related: []
---

## What happens

MatrixDao checks an ECDSA signature in isAuthorized and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xea0d98337bdf31cf1f98bb4aab8caa10c7745746#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xea0d98337bdf31cf1f98bb4aab8caa10c7745746#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

isAuthorized (contract/MatrixDao.sol, line 84) recovers a signer on line 88 and tests it on line 88 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contract/MatrixDao.sol, line 66) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
