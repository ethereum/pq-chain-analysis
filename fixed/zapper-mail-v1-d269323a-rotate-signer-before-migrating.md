---
id: zapper-mail-v1-d269323a-rotate-signer-before-migrating
format: 2
title: 'Zapper_Mail_V1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460'
  name: Zapper_Mail_V1
  code: verified
  code_url: https://etherscan.io/address/0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae45eab1fab28490747a2ad8d515316f6b0321f6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460'
  file: contracts/Mail/Signature_Verifier.sol
  line: 45
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: verifyAccountAndPublicKeyPair recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460'
  file: contracts/Mail/Signature_Verifier.sol
  line: 59
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460'
  fn: signer()(address)
  is: '0x31d65d5d908b0c3ec294bc4a0df6260129eb609c'
  says: The signer it keeps in storage is 0x31d65d5d908b0c3ec294bc4a0df6260129eb609c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x31d65d5d908b0c3ec294bc4a0df6260129eb609c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Signature_Verifier.sol:45 compares the ecrecover result with the stored signer, and updateSigner (line 59, onlyOwner) replaces it. The signer 0x31d6\u2026609c has no code and no 1271 selector is in the code."
  claims: "f20d9d59e384903b20bee32f0b7b63e989e5c2bb9a1c0f6d53d6bb70faf37799"
related: []
---

## What happens

Zapper_Mail_V1 checks an ECDSA signature in verifyAccountAndPublicKeyPair and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [verifyAccountAndPublicKeyPair](https://etherscan.io/address/0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xd269323a7fd9a79adf3cb4f6fbdc49c6a1f9f460#code) changes the signer; only the owner can call it.
- The signer at the block is [0x31d6…609c](https://etherscan.io/address/0x31d65d5d908b0c3ec294bc4a0df6260129eb609c), an account without code.

## Reviewer notes

### Mechanism

verifyAccountAndPublicKeyPair (contracts/Mail/Signature_Verifier.sol, line 38) recovers a signer on line 45 and tests it on line 45 against the signer it keeps in storage (signer() returns 0x31d65d5d908b0c3ec294bc4a0df6260129eb609c). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/Mail/Signature_Verifier.sol, line 59) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
