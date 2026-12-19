---
id: vault-7826ef8d-rotate-signer-before-migrating
format: 2
title: 'Vault: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setController before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8'
  file: contracts/Vault.sol
  line: 58
  has: address signatory = ecrecover(digest, v, r, s);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8'
  file: contracts/Vault.sol
  line: 59
  has: 'require(signatory == controller, ''Vault.claim: unauthorized'');'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8'
  file: contracts/Migratable.sol
  line: 31
  has: function setController
  says: setController changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8'
  fn: controller()(address)
  is: '0xc58a5266afd35bcf0c5aeefde99853d1e76e811b'
  says: The signer it keeps in storage is 0xc58a5266afd35bcf0c5aeefde99853d1e76e811b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc58a5266afd35bcf0c5aeefde99853d1e76e811b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim accepts only ecrecover == controller (Vault.sol:58-59) and has no 1271 path; the live code-less controller can still call setController (Migratable.sol:31), since isMigrated is false"
  claims: "ff98e076ebbef2e0b95cb8b00c12ce5f6077c34d41b7aee96c7129066418dd38"
related: []
---

## What happens

Vault accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setController changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setController](https://etherscan.io/address/0x7826ef8da65494ea21d64d8e6a76ab1bed042fd8#code) changes the signer.
- The signer at the block is [0xc58a…811b](https://etherscan.io/address/0xc58a5266afd35bcf0c5aeefde99853d1e76e811b), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/Vault.sol, line 49) recovers a signer on line 58 and tests it on line 59 against the signer it keeps in storage (controller() returns 0xc58a5266afd35bcf0c5aeefde99853d1e76e811b). Neither isValidSignature selector is in the code, so that account is never asked. setController (contracts/Migratable.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
