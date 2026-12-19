---
id: testgrower01-e0877e69-rotate-signer-before-migrating
format: 2
title: 'TestGrower01: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0877e692c10ab0a76d8d5c26e8400fd232903e3'
  name: TestGrower01
  code: verified
  code_url: https://etherscan.io/address/0xe0877e692c10ab0a76d8d5c26e8400fd232903e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0e3a38be639b961da57a9739b49f4e359abee29'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setGameSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe0877e692c10ab0a76d8d5c26e8400fd232903e3'
  file: TestGrower01.sol
  line: 385
  has: address recovered = ECDSA.recover(ethSignedHash, signature);
  says: _verifyGrowAuthorization recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe0877e692c10ab0a76d8d5c26e8400fd232903e3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe0877e692c10ab0a76d8d5c26e8400fd232903e3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe0877e692c10ab0a76d8d5c26e8400fd232903e3'
  file: TestGrower01.sol
  line: 386
  has: if (recovered != gameSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe0877e692c10ab0a76d8d5c26e8400fd232903e3'
  file: TestGrower01.sol
  line: 654
  has: function setGameSigner
  says: setGameSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe0877e692c10ab0a76d8d5c26e8400fd232903e3'
  fn: gameSigner()(address)
  is: '0x8ec68f18704b5b31057bd805bacbe95d3b547ed4'
  says: The signer it keeps in storage is 0x8ec68f18704b5b31057bd805bacbe95d3b547ed4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8ec68f18704b5b31057bd805bacbe95d3b547ed4'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 385-386 recover with ECDSA and compare to stored gameSigner; no 1271 selector; owner-only setGameSigner at 654; gameSigner 0x8ec6\u20267ed4 has no code."
  claims: "ec4056ebb85a3dfc54d2bff4136c8769a66bfaf99bf486f5900be4d0a36c849d"
related: []
---

## What happens

TestGrower01 checks an ECDSA signature in _verifyGrowAuthorization and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setGameSigner changes the signer.

## Evidence

- [_verifyGrowAuthorization](https://etherscan.io/address/0xe0877e692c10ab0a76d8d5c26e8400fd232903e3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setGameSigner](https://etherscan.io/address/0xe0877e692c10ab0a76d8d5c26e8400fd232903e3#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8ec6…7ed4](https://etherscan.io/address/0x8ec68f18704b5b31057bd805bacbe95d3b547ed4), an account without code.

## Reviewer notes

### Mechanism

_verifyGrowAuthorization (TestGrower01.sol, line 371) recovers a signer on line 385 and tests it on line 386 against the signer it keeps in storage (gameSigner() returns 0x8ec68f18704b5b31057bd805bacbe95d3b547ed4). Neither isValidSignature selector is in the code, so that account is never asked. setGameSigner (TestGrower01.sol, line 654) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
