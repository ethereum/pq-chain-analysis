---
id: qubemintablestore-fa1d63d1-rotate-signer-before-migrating
format: 2
title: 'QubeMintableStore: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa1d63d17df6bd577e304f69d64f833248b80790'
  name: QubeMintableStore
  code: verified
  code_url: https://etherscan.io/address/0xfa1d63d17df6bd577e304f69d64f833248b80790#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5faf8ecf4f92b943abd0a558f692fe529837d1b2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xfa1d63d17df6bd577e304f69d64f833248b80790'
  file: QubeMintableStore.sol
  line: 1457
  has: isSigner(ecrecover(msgHash, v, r, s)),
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfa1d63d17df6bd577e304f69d64f833248b80790'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa1d63d17df6bd577e304f69d64f833248b80790'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfa1d63d17df6bd577e304f69d64f833248b80790'
  file: QubeMintableStore.sol
  line: 606
  has: function addSigner
  says: addSigner changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint checks isSigner(ecrecover(...)) at line 1457 with no 1271 path; addSigner (onlyOwner override, line 1427) calls _addSigner, and the owner 0x5faf\u2026d1b2 is a live account with no code"
  claims: "7f1f9848dc75edf5790a44a9fbdf44e107ecb9827ab26464fa4d4284acdf7df8"
related: []
---

## What happens

QubeMintableStore accepts a call to mint only with an ECDSA signature of an address in the signer set it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addSigner changes who may sign.

## Evidence

- [mint](https://etherscan.io/address/0xfa1d63d17df6bd577e304f69d64f833248b80790#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps; the code never asks that account.
- [addSigner](https://etherscan.io/address/0xfa1d63d17df6bd577e304f69d64f833248b80790#code) changes who may sign (through _addSigner).

## Reviewer notes

### Mechanism

mint (QubeMintableStore.sol, line 1439) recovers a signer on line 1457 and tests it on line 1457 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _addSigner (QubeMintableStore.sol, line 614) writes it, called by addSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
