---
id: arkdaemons-7d6cd019-rotate-signer-before-migrating
format: 2
title: 'ArkDaemons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d6cd019fda5d9ddbfb1a896b90262b361222828'
  name: ArkDaemons
  code: verified
  code_url: https://etherscan.io/address/0x7d6cd019fda5d9ddbfb1a896b90262b361222828#code
  copies: 1
  admin: '0xb0e933a43d366cfe6894d1e6c746dee0ab5875ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7d6cd019fda5d9ddbfb1a896b90262b361222828'
  file: ArkDaemons.sol
  line: 5350
  has: address recovered = digest.toEthSignedMessageHash().recover(signature);
  says: _consume recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7d6cd019fda5d9ddbfb1a896b90262b361222828'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7d6cd019fda5d9ddbfb1a896b90262b361222828'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7d6cd019fda5d9ddbfb1a896b90262b361222828'
  file: ArkDaemons.sol
  line: 5351
  has: if (recovered != signerAddress) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7d6cd019fda5d9ddbfb1a896b90262b361222828'
  file: ArkDaemons.sol
  line: 5357
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7d6cd019fda5d9ddbfb1a896b90262b361222828'
  fn: signerAddress()(address)
  is: '0xe133ae52edeebdf698f657b664d8e07746891c10'
  says: The signer it keeps in storage is 0xe133ae52edeebdf698f657b664d8e07746891c10 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe133ae52edeebdf698f657b664d8e07746891c10'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Source checks put the recover at line 5350 and the signerAddress match at 5351. onlyOwner setSigner is at 5357. The signer 0xe133\u20261c10 has no code and the owner is a live EOA."
  claims: "a08be34ba2f8b5d7110ecd87826bf57a62ec497ec34c4f2c2591bf003414512b"
related: []
---

## What happens

ArkDaemons checks an ECDSA signature in _consume and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_consume](https://etherscan.io/address/0x7d6cd019fda5d9ddbfb1a896b90262b361222828#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x7d6cd019fda5d9ddbfb1a896b90262b361222828#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe133…1c10](https://etherscan.io/address/0xe133ae52edeebdf698f657b664d8e07746891c10), an account without code.

## Reviewer notes

### Mechanism

_consume (ArkDaemons.sol, line 5348) recovers a signer on line 5350 and tests it on line 5351 against the signer it keeps in storage (signerAddress() returns 0xe133ae52edeebdf698f657b664d8e07746891c10). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (ArkDaemons.sol, line 5357) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
