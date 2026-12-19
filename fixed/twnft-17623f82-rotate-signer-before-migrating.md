---
id: twnft-17623f82-rotate-signer-before-migrating
format: 2
title: 'TWNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17623f82079aad97e9e1e52cec5895f129f50b95'
  name: TWNFT
  code: verified
  code_url: https://etherscan.io/address/0x17623f82079aad97e9e1e52cec5895f129f50b95#code
  copies: 1
  admin: '0xd9c5d365d2224ccda978018bb019e1fdc7e25171'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x17623f82079aad97e9e1e52cec5895f129f50b95'
  file: contracts/TWNFT.sol
  line: 259
  has: 'require(ECDSA.recover(ECDSA.toEthSignedMessageHash(messageHash), signature) == getAdminSigner(), ''TW: Signatur'
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x17623f82079aad97e9e1e52cec5895f129f50b95'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x17623f82079aad97e9e1e52cec5895f129f50b95'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x17623f82079aad97e9e1e52cec5895f129f50b95'
  file: contracts/TWNFT.sol
  line: 65
  has: function setAdminSigner
  says: setAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x17623f82079aad97e9e1e52cec5895f129f50b95'
  fn: getAdminSigner()(address)
  is: '0xd9c5d365d2224ccda978018bb019e1fdc7e25171'
  says: The signer it keeps in storage is 0xd9c5d365d2224ccda978018bb019e1fdc7e25171 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd9c5d365d2224ccda978018bb019e1fdc7e25171'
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
reviews: []
related: []
---

## What happens

TWNFT checks an ECDSA signature in _validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAdminSigner changes the signer.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x17623f82079aad97e9e1e52cec5895f129f50b95#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdminSigner](https://etherscan.io/address/0x17623f82079aad97e9e1e52cec5895f129f50b95#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd9c5…5171](https://etherscan.io/address/0xd9c5d365d2224ccda978018bb019e1fdc7e25171), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/TWNFT.sol, line 257) recovers a signer on line 259 and tests it on line 259 against the signer it keeps in storage (getAdminSigner() returns 0xd9c5d365d2224ccda978018bb019e1fdc7e25171). Neither isValidSignature selector is in the code, so that account is never asked. setAdminSigner (contracts/TWNFT.sol, line 65) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
