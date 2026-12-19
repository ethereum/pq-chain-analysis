---
id: alunaverseminter-5e59238e-rotate-signer-before-migrating
format: 2
title: 'AlunaverseMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8'
  name: AlunaverseMinter
  code: verified
  code_url: https://etherscan.io/address/0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44a55855fb5b8ee29d64f4c004464ae802a23c8c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8'
  file: contracts/AlunaverseMinter.sol
  line: 124
  has: address signer = digest.recover(signature);
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8'
  file: contracts/AlunaverseMinter.sol
  line: 127
  has: signer != address(0) && signer == whitelistSigner,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8'
  file: contracts/AlunaverseMinter.sol
  line: 77
  has: function updateWhitelistSigner
  says: updateWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8'
  fn: whitelistSigner()(address)
  is: '0x4295ed79da668a52f8e37f0a96d7258eaf58aab2'
  says: The signer it keeps in storage is 0x4295ed79da668a52f8e37f0a96d7258eaf58aab2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4295ed79da668a52f8e37f0a96d7258eaf58aab2'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistMint recovers (line 124) and requires the stored whitelistSigner (line 127), no 1271 selectors; signer is a codeless EOA and the owner (live EOA) can rotate it via updateWhitelistSigner"
  claims: "c3786cc4d990737e55fa6cce5fb71fe96558ed8be265e377c4a3fd3ce94a7e78"
related: []
---

## What happens

AlunaverseMinter accepts a call to whitelistMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateWhitelistSigner changes the signer.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateWhitelistSigner](https://etherscan.io/address/0x5e59238ee7eb3b96be74a8c67bf256e0e84f25c8#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4295…aab2](https://etherscan.io/address/0x4295ed79da668a52f8e37f0a96d7258eaf58aab2), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/AlunaverseMinter.sol, line 95) recovers a signer on line 124 and tests it on line 127 against the signer it keeps in storage (whitelistSigner() returns 0x4295ed79da668a52f8e37f0a96d7258eaf58aab2). Neither isValidSignature selector is in the code, so that account is never asked. updateWhitelistSigner (contracts/AlunaverseMinter.sol, line 77) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
