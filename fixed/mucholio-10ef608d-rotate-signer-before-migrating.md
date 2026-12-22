---
id: mucholio-10ef608d-rotate-signer-before-migrating
format: 2
title: 'MuchoLio: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8'
  name: MuchoLio
  code: verified
  code_url: https://etherscan.io/address/0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8#code
  copies: 1
  admin: '0xa3304ac35be0d526700d1f365d996d2dbfa6121e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMetadataSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8'
  file: src/MuchoLio.sol
  line: 787
  has: (address recovered, ECDSA.RecoverError recoverError,) = ECDSA.tryRecover(digest, metadataSignature);
  says: _requireMetadataAuthorization recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8'
  file: src/MuchoLio.sol
  line: 788
  has: if (recoverError != ECDSA.RecoverError.NoError || recovered != metadataSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8'
  file: src/MuchoLio.sol
  line: 618
  has: function setMetadataSigner
  says: setMetadataSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8'
  fn: metadataSigner()(address)
  is: '0xc4d0d0f1761c3c165b82a8c09cfdd683442f8173'
  says: The signer it keeps in storage is 0xc4d0d0f1761c3c165b82a8c09cfdd683442f8173 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc4d0d0f1761c3c165b82a8c09cfdd683442f8173'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 787-788 recover with ECDSA and compare to stored metadataSigner (0xc4d0\u20268173, no code); no 1271 selector; owner-only setMetadataSigner (line 618) rotates it."
  claims: "ff5ca38e0701f2341014064d61bee08a8bf617d1137d0616c2d15b257b5b1251"
related: []
---

## What happens

MuchoLio checks an ECDSA signature in _requireMetadataAuthorization and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMetadataSigner changes the signer.

## Evidence

- [_requireMetadataAuthorization](https://etherscan.io/address/0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMetadataSigner](https://etherscan.io/address/0x10ef608dbd5585e669ff2e4629bc68a0e42a24a8#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc4d0…8173](https://etherscan.io/address/0xc4d0d0f1761c3c165b82a8c09cfdd683442f8173), an account without code.

## Reviewer notes

### Mechanism

_requireMetadataAuthorization (src/MuchoLio.sol, line 775) recovers a signer on line 787 and tests it on line 788 against the signer it keeps in storage (metadataSigner() returns 0xc4d0d0f1761c3c165b82a8c09cfdd683442f8173). Neither isValidSignature selector is in the code, so that account is never asked. setMetadataSigner (src/MuchoLio.sol, line 618) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
