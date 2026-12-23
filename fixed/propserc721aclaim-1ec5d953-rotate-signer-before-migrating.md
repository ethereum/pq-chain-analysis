---
id: propserc721aclaim-1ec5d953-rotate-signer-before-migrating
format: 2
title: 'PropsERC721AClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ec5d9533447501e0df369e04218425ff228dfac'
  name: PropsERC721AClaim
  code: verified
  code_url: https://etherscan.io/address/0x5019a05942d221f4dd8dccbedaa0d2f5be369502#code
  proxy_of: '0x5019a05942d221f4dd8dccbedaa0d2f5be369502'
  copies: 2
  family: 27af0718bd5bcb5b7d50a74649868f13
  admin: '0x7e6a74008e1b8df0c5754436d0de3654636b2bf9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignatureVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5019a05942d221f4dd8dccbedaa0d2f5be369502'
  file: contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol
  line: 466
  has: address recoveredAddress = ECDSAUpgradeable.recover(
  says: revertOnInvalidAddressSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5019a05942d221f4dd8dccbedaa0d2f5be369502'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5019a05942d221f4dd8dccbedaa0d2f5be369502'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5019a05942d221f4dd8dccbedaa0d2f5be369502'
  file: contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol
  line: 475
  has: if (recoveredAddress != signatureVerifier) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5019a05942d221f4dd8dccbedaa0d2f5be369502'
  file: contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol
  line: 501
  has: function setSignatureVerifier
  says: setSignatureVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1ec5d9533447501e0df369e04218425ff228dfac'
  fn: signatureVerifier()(address)
  is: '0x51c9902aecda558b6ba98d7f559809a15df116f5'
  says: The signer it keeps in storage is 0x51c9902aecda558b6ba98d7f559809a15df116f5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x51c9902aecda558b6ba98d7f559809a15df116f5'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 466/475 check ECDSA against the stored signatureVerifier (0x51c9\u2026, no code); no 1271 selector; setSignatureVerifier is open to owner 0x7e6a\u2026 (no code, nonce 336)."
  claims: "d2171cd82bdfaa07b07539c173f80d4579f47ae8bdd6c1f00ca5698dc4fb219d"
related: []
---

## What happens

PropsERC721AClaim checks an ECDSA signature in revertOnInvalidAddressSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignatureVerifier changes the signer.

## Evidence

- [revertOnInvalidAddressSignature](https://etherscan.io/address/0x5019a05942d221f4dd8dccbedaa0d2f5be369502#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureVerifier](https://etherscan.io/address/0x5019a05942d221f4dd8dccbedaa0d2f5be369502#code) changes the signer.
- The signer at the block is [0x51c9…16f5](https://etherscan.io/address/0x51c9902aecda558b6ba98d7f559809a15df116f5), an account without code.

## Reviewer notes

### Mechanism

revertOnInvalidAddressSignature (contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol, line 462) recovers a signer on line 466 and tests it on line 475 against the signer it keeps in storage (signatureVerifier() returns 0x51c9902aecda558b6ba98d7f559809a15df116f5). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureVerifier (contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol, line 501) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
