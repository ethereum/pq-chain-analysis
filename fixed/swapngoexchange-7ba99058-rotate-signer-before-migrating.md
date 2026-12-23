---
id: swapngoexchange-7ba99058-rotate-signer-before-migrating
format: 2
title: 'swapNgoExchange: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ba990589cc57d10972adda20de3f8c498d47c28'
  name: swapNgoExchange
  code: verified
  code_url: https://etherscan.io/address/0x7ba990589cc57d10972adda20de3f8c498d47c28#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea007c2fa93bff89dab833a114c79ce5fb19f175'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7ba990589cc57d10972adda20de3f8c498d47c28'
  file: swapNgoExchange.sol
  line: 581
  has: address src = verifySignature(messageHash, signature);
  says: validate recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7ba990589cc57d10972adda20de3f8c498d47c28'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7ba990589cc57d10972adda20de3f8c498d47c28'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7ba990589cc57d10972adda20de3f8c498d47c28'
  file: swapNgoExchange.sol
  line: 582
  has: 'require(signer == src, " claim: unauthorized");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7ba990589cc57d10972adda20de3f8c498d47c28'
  file: swapNgoExchange.sol
  line: 467
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7ba990589cc57d10972adda20de3f8c498d47c28'
  fn: signer()(address)
  is: '0x5616b9bef28c1bd0c8f942eb705391833735655e'
  says: The signer it keeps in storage is 0x5616b9bef28c1bd0c8f942eb705391833735655e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5616b9bef28c1bd0c8f942eb705391833735655e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validate (swapNgoExchange.sol:581-582) checks ECDSA against the stored signer, a codeless account; the owner can replace it via updateSigner (line 467) and owner() has no code."
  claims: "9b02e08e05fae8604295cd94cbef130c3a72665c80d09e5fb39f90192537b1bd"
related: []
---

## What happens

swapNgoExchange checks an ECDSA signature in validate and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [validate](https://etherscan.io/address/0x7ba990589cc57d10972adda20de3f8c498d47c28#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x7ba990589cc57d10972adda20de3f8c498d47c28#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5616…655e](https://etherscan.io/address/0x5616b9bef28c1bd0c8f942eb705391833735655e), an account without code.

## Reviewer notes

### Mechanism

validate (swapNgoExchange.sol, line 578) recovers a signer on line 581 and tests it on line 582 against the signer it keeps in storage (signer() returns 0x5616b9bef28c1bd0c8f942eb705391833735655e). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (swapNgoExchange.sol, line 467) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
