---
id: sequentialmint-backendrandommetadata-10001-8df520f2-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8df520f2bd77d053e31df4f70ba99a68818fafea'
  name: SequentialMint_BackendRandomMetadata_10001
  code: verified
  code_url: https://etherscan.io/address/0x8df520f2bd77d053e31df4f70ba99a68818fafea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63428e70a8016d10e8e2f7da440c898063afa299'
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
  source: '0x8df520f2bd77d053e31df4f70ba99a68818fafea'
  file: contracts/SequentialMint_BackendRandomMetadata_10001.sol
  line: 151
  has: address recovered = digest.recover(signature);
  says: mintWithSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8df520f2bd77d053e31df4f70ba99a68818fafea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8df520f2bd77d053e31df4f70ba99a68818fafea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8df520f2bd77d053e31df4f70ba99a68818fafea'
  file: contracts/SequentialMint_BackendRandomMetadata_10001.sol
  line: 152
  has: if (recovered != backendSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8df520f2bd77d053e31df4f70ba99a68818fafea'
  file: contracts/SequentialMint_BackendRandomMetadata_10001.sol
  line: 221
  has: function setBackendSigner
  says: setBackendSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8df520f2bd77d053e31df4f70ba99a68818fafea'
  fn: backendSigner()(address)
  is: '0x63428e70a8016d10e8e2f7da440c898063afa299'
  says: The signer it keeps in storage is 0x63428e70a8016d10e8e2f7da440c898063afa299 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x63428e70a8016d10e8e2f7da440c898063afa299'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintWithSig recovers with ECDSA (line 151) and requires the stored backendSigner (line 152); onlyOwner setBackendSigner (line 221) replaces it; the signer 0x6342\u2026a299 has no code."
  claims: "4280c994dbc2941bc62ba6f5eb6f2734c30993942a1c5cd2bf9f9eb9a6840861"
related: []
---

## What happens

This contract accepts a call to mintWithSig only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBackendSigner changes the signer.

## Evidence

- [mintWithSig](https://etherscan.io/address/0x8df520f2bd77d053e31df4f70ba99a68818fafea#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBackendSigner](https://etherscan.io/address/0x8df520f2bd77d053e31df4f70ba99a68818fafea#code) changes the signer; only the owner can call it.
- The signer at the block is [0x6342…a299](https://etherscan.io/address/0x63428e70a8016d10e8e2f7da440c898063afa299), an account without code.

## Reviewer notes

### Mechanism

mintWithSig (contracts/SequentialMint_BackendRandomMetadata_10001.sol, line 123) recovers a signer on line 151 and tests it on line 152 against the signer it keeps in storage (backendSigner() returns 0x63428e70a8016d10e8e2f7da440c898063afa299). Neither isValidSignature selector is in the code, so that account is never asked. setBackendSigner (contracts/SequentialMint_BackendRandomMetadata_10001.sol, line 221) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
