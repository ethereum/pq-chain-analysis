---
id: migratedclaim-42ea2c43-rotate-signer-before-migrating
format: 2
title: 'MigratedClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42ea2c43212edeea4ac16f9552a21f8d31615a6a'
  name: MigratedClaim
  code: verified
  code_url: https://etherscan.io/address/0x42ea2c43212edeea4ac16f9552a21f8d31615a6a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf199e42d09933602dcb7f0d76c678fa995f5f3b6'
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
  source: '0x42ea2c43212edeea4ac16f9552a21f8d31615a6a'
  file: contracts/MigratedClaim.sol
  line: 67
  has: return _hash.toEthSignedMessageHash().recover(_signature) == signer;
  says: _verifySignerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x42ea2c43212edeea4ac16f9552a21f8d31615a6a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x42ea2c43212edeea4ac16f9552a21f8d31615a6a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x42ea2c43212edeea4ac16f9552a21f8d31615a6a'
  file: contracts/MigratedClaim.sol
  line: 32
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x42ea2c43212edeea4ac16f9552a21f8d31615a6a'
  fn: signer()(address)
  is: '0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd'
  says: The signer it keeps in storage is 0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySignerSignature (MigratedClaim.sol:67) accepts only stored signer 0x1ec8\u202638bd (no code), no 1271 selectors; owner-only setSigner (line 32) held by live EOA owner can rotate it."
  claims: "9feffc77d03a40f2f517b4dd7e541bae08ad8393c48d0026014d5d424a61f643"
related: []
---

## What happens

MigratedClaim checks an ECDSA signature in _verifySignerSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verifySignerSignature](https://etherscan.io/address/0x42ea2c43212edeea4ac16f9552a21f8d31615a6a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x42ea2c43212edeea4ac16f9552a21f8d31615a6a#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1ec8…38bd](https://etherscan.io/address/0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd), an account without code.

## Reviewer notes

### Mechanism

_verifySignerSignature (contracts/MigratedClaim.sol, line 66) recovers a signer on line 67 and tests it on line 67 against the signer it keeps in storage (signer() returns 0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MigratedClaim.sol, line 32) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
