---
id: erc1400certificatesalt-cc3aa6a2-rotate-signer-before-migrating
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
  address: '0xcc3aa6a2fef05aff654ce39b97e2b31308cbeff9'
  name: ERC1400CertificateSalt
  code: verified
  code_url: https://etherscan.io/address/0xcc3aa6a2fef05aff654ce39b97e2b31308cbeff9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e062a918ac8757c6f3530eba14641c64bca1e98'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setCertificateSigner so that another key can sign in its
  place.
evidence_level: source
checks:
- id: recover
  source: '0xcc3aa6a2fef05aff654ce39b97e2b31308cbeff9'
  file: ERC1400CertificateSalt.sol
  line: 2087
  has: if (_certificateSigners[ecrecover(hash, v, r, s)] && !_usedCertificate[salt]) {
  says: _checkCertificate recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcc3aa6a2fef05aff654ce39b97e2b31308cbeff9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcc3aa6a2fef05aff654ce39b97e2b31308cbeff9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcc3aa6a2fef05aff654ce39b97e2b31308cbeff9'
  file: ERC1400CertificateSalt.sol
  line: 2145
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 2087 checks the ecrecover result against the _certificateSigners list, no 1271 selector is in the code, and live EOA owner 0x6e06\u20261e98 can rotate signers via setCertificateSigner (line 2145)."
  claims: "4d9487d0ae110f6fe139ecf57fb69cacbb8539b335af429adfde66db30050138"
related: []
---

## What happens

ERC1400CertificateSalt checks an ECDSA signature in _checkCertificate and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCertificateSigner changes who may sign.

## Evidence

- [_checkCertificate](https://etherscan.io/address/0xcc3aa6a2fef05aff654ce39b97e2b31308cbeff9#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setCertificateSigner](https://etherscan.io/address/0xcc3aa6a2fef05aff654ce39b97e2b31308cbeff9#code) changes who may sign (through _setCertificateSigner); only the owner can call it.

## Reviewer notes

### Mechanism

_checkCertificate (ERC1400CertificateSalt.sol, line 2012) recovers a signer on line 2087 and tests it on line 2087 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _setCertificateSigner (ERC1400CertificateSalt.sol, line 1988) writes it, called by setCertificateSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
