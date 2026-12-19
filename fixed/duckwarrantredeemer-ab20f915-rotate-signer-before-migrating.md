---
id: duckwarrantredeemer-ab20f915-rotate-signer-before-migrating
format: 2
title: 'DuckWarrantRedeemer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab20f915b7e4c87c6f0da71d67670be33f5af8c8'
  name: DuckWarrantRedeemer
  code: verified
  code_url: https://etherscan.io/address/0xab20f915b7e4c87c6f0da71d67670be33f5af8c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x06c5c9d0b864eb1275c17df976b70e3459b0d700'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRandomnessSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xab20f915b7e4c87c6f0da71d67670be33f5af8c8'
  file: project/contracts/DuckWarrantRedeemer.sol
  line: 316
  has: address recoveredSigner = ECDSA.recover(
  says: _verifyClaimSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xab20f915b7e4c87c6f0da71d67670be33f5af8c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xab20f915b7e4c87c6f0da71d67670be33f5af8c8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xab20f915b7e4c87c6f0da71d67670be33f5af8c8'
  file: project/contracts/DuckWarrantRedeemer.sol
  line: 320
  has: if (recoveredSigner != randomnessSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xab20f915b7e4c87c6f0da71d67670be33f5af8c8'
  file: project/contracts/DuckWarrantRedeemer.sol
  line: 177
  has: function setRandomnessSigner
  says: setRandomnessSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xab20f915b7e4c87c6f0da71d67670be33f5af8c8'
  fn: randomnessSigner()(address)
  is: '0x3851f33ba66b77790f53e8c9c724f662ac04187b'
  says: The signer it keeps in storage is 0x3851f33ba66b77790f53e8c9c724f662ac04187b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3851f33ba66b77790f53e8c9c724f662ac04187b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At line 320, claim requires ECDSA.recover to match the stored randomnessSigner (0x3851\u2026, no code). There is no 1271 path, and the owner can replace the signer with setRandomnessSigner (line 177)."
  claims: "0ec914e8c5f18b5745f8b9d005e493e918b1925a505c7aba0728f0cfe80ff4f9"
related: []
---

## What happens

DuckWarrantRedeemer checks an ECDSA signature in _verifyClaimSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setRandomnessSigner changes the signer.

## Evidence

- [_verifyClaimSignature](https://etherscan.io/address/0xab20f915b7e4c87c6f0da71d67670be33f5af8c8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRandomnessSigner](https://etherscan.io/address/0xab20f915b7e4c87c6f0da71d67670be33f5af8c8#code) changes the signer (through _setRandomnessSigner); only the owner can call it.
- The signer at the block is [0x3851…187b](https://etherscan.io/address/0x3851f33ba66b77790f53e8c9c724f662ac04187b), an account without code.

## Reviewer notes

### Mechanism

_verifyClaimSignature (project/contracts/DuckWarrantRedeemer.sol, line 297) recovers a signer on line 316 and tests it on line 320 against the signer it keeps in storage (randomnessSigner() returns 0x3851f33ba66b77790f53e8c9c724f662ac04187b). Neither isValidSignature selector is in the code, so that account is never asked. _setRandomnessSigner (project/contracts/DuckWarrantRedeemer.sol, line 325) writes it, called by setRandomnessSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
