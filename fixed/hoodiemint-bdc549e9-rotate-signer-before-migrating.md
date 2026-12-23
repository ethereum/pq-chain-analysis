---
id: hoodiemint-bdc549e9-rotate-signer-before-migrating
format: 2
title: 'HoodieMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39'
  name: HoodieMint
  code: verified
  code_url: https://etherscan.io/address/0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52fc180b32646830ab6ec584a2da2099e95e974a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39'
  file: contracts/libraries/SignatureProtectedCrossmint.sol
  line: 22
  has: ECDSA.recover(generateHash(packedParams), signature) == signerAddress,
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39'
  file: contracts/libraries/SignatureProtectedCrossmint.sol
  line: 16
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39'
  fn: signerAddress()(address)
  is: '0x83bdd08ecaa16f2a39dbe8835c7d5a1ed97268a2'
  says: The signer it keeps in storage is 0x83bdd08ecaa16f2a39dbe8835c7d5a1ed97268a2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x83bdd08ecaa16f2a39dbe8835c7d5a1ed97268a2'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (SignatureProtectedCrossmint.sol:22) compares ECDSA.recover to stored signerAddress, an account with no code; onlyOwner setSignerAddress (line 16) rotates it; owner is a live account"
  claims: "4f6b4eacdfd67d9672296ea8103de555ef9104020b083783b5334452fcbf5688"
related: []
---

## What happens

HoodieMint checks an ECDSA signature in validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xbdc549e9ab1ee5f9afa253b898e491e29c41ff39#code) changes the signer; only the owner can call it.
- The signer at the block is [0x83bd…68a2](https://etherscan.io/address/0x83bdd08ecaa16f2a39dbe8835c7d5a1ed97268a2), an account without code.

## Reviewer notes

### Mechanism

validateSignature (contracts/libraries/SignatureProtectedCrossmint.sol, line 20) recovers a signer on line 22 and tests it on line 22 against the signer it keeps in storage (signerAddress() returns 0x83bdd08ecaa16f2a39dbe8835c7d5a1ed97268a2). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/libraries/SignatureProtectedCrossmint.sol, line 16) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
