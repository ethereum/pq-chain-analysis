---
id: erc1400certificatesalt-2fe8c3c5-rotate-signer-before-migrating
format: 2
title: 'ERC1400CertificateSalt: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fe8c3c59c284fd2e62ea402ad8b8e74cc6a8d02'
  name: ERC1400CertificateSalt
  code: verified
  code_url: https://etherscan.io/address/0x2fe8c3c59c284fd2e62ea402ad8b8e74cc6a8d02#code
  copies: 3
  family: 4bb4f6a4bbb07578400d152c582605d7
  upgradeable: 'no'
  admin: '0x267dfd3d2ce8972da39161e8686402d23ffa31bf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use setCertificateSigner so that another key can sign in its
  place.
evidence_level: source
checks:
- id: recover
  source: '0x2fe8c3c59c284fd2e62ea402ad8b8e74cc6a8d02'
  file: ERC1400CertificateSalt.sol
  line: 2073
  has: if (_certificateSigners[ecrecover(hash, v, r, s)] && !_usedCertificate[salt]) {
  says: _checkCertificate recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2fe8c3c59c284fd2e62ea402ad8b8e74cc6a8d02'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2fe8c3c59c284fd2e62ea402ad8b8e74cc6a8d02'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2fe8c3c59c284fd2e62ea402ad8b8e74cc6a8d02'
  file: ERC1400CertificateSalt.sol
  line: 2131
  has: function setCertificateSigner
  says: setCertificateSigner changes who may sign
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _checkCertificate (line 2073) accepts only an ecrecover result on _certificateSigners, with no 1271 selector; setCertificateSigner (line 2131) lets the live EOA owner rotate it."
  claims: "d1b71b11c760949bd45d210d0d0b07c2e6a78e0f19aad6cc56fc8f986f3f4f22"
related: []
---

## What happens

ERC1400CertificateSalt checks an ECDSA signature in _checkCertificate and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCertificateSigner changes who may sign.

## Evidence

- [_checkCertificate](https://etherscan.io/address/0x2fe8c3c59c284fd2e62ea402ad8b8e74cc6a8d02#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setCertificateSigner](https://etherscan.io/address/0x2fe8c3c59c284fd2e62ea402ad8b8e74cc6a8d02#code) changes who may sign (through _setCertificateSigner); only the owner can call it.

## Reviewer notes

### Mechanism

_checkCertificate (ERC1400CertificateSalt.sol, line 1998) recovers a signer on line 2073 and tests it on line 2073 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _setCertificateSigner (ERC1400CertificateSalt.sol, line 1974) writes it, called by setCertificateSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
