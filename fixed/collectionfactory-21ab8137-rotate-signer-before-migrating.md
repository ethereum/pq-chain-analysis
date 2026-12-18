---
id: collectionfactory-21ab8137-rotate-signer-before-migrating
format: 2
title: 'CollectionFactory: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21ab8137f8d413e2816d4e7be0acdae7acdefb62'
  name: CollectionFactory
  code: verified
  code_url: https://etherscan.io/address/0x21ab8137f8d413e2816d4e7be0acdae7acdefb62#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9493e58153c5c6647e67b18fef1c37ebd1c6ea79'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setConfiguration before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x21ab8137f8d413e2816d4e7be0acdae7acdefb62'
  file: contracts/collections-v1/CollectionFactory.sol
  line: 44
  has: '|| ECDSA.recover(quoteDigest(msg.sender, keccak256(abi.encode(c)), q), signature) != quoteSigner) revert
    Inval'
  says: createCollection recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x21ab8137f8d413e2816d4e7be0acdae7acdefb62'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x21ab8137f8d413e2816d4e7be0acdae7acdefb62'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x21ab8137f8d413e2816d4e7be0acdae7acdefb62'
  file: contracts/collections-v1/CollectionFactory.sol
  line: 28
  has: function setConfiguration
  says: setConfiguration changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x21ab8137f8d413e2816d4e7be0acdae7acdefb62'
  fn: quoteSigner()(address)
  is: '0xd3d3535f717cffd1e61688ab6bb7efacadda8d14'
  says: The signer it keeps in storage is 0xd3d3535f717cffd1e61688ab6bb7efacadda8d14 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd3d3535f717cffd1e61688ab6bb7efacadda8d14'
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

CollectionFactory accepts a call to createCollection only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setConfiguration changes the signer.

## Evidence

- [createCollection](https://etherscan.io/address/0x21ab8137f8d413e2816d4e7be0acdae7acdefb62#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setConfiguration](https://etherscan.io/address/0x21ab8137f8d413e2816d4e7be0acdae7acdefb62#code) changes the signer (through _configure); only the owner can call it.
- The signer at the block is [0xd3d3…8d14](https://etherscan.io/address/0xd3d3535f717cffd1e61688ab6bb7efacadda8d14), an account without code.

## Reviewer notes

### Mechanism

createCollection (contracts/collections-v1/CollectionFactory.sol, line 39) recovers a signer on line 44 and tests it on line 44 against the signer it keeps in storage (quoteSigner() returns 0xd3d3535f717cffd1e61688ab6bb7efacadda8d14). Neither isValidSignature selector is in the code, so that account is never asked. _configure (contracts/collections-v1/CollectionFactory.sol, line 29) writes it, called by setConfiguration. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
