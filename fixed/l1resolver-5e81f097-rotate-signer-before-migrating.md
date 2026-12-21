---
id: l1resolver-5e81f097-rotate-signer-before-migrating
format: 2
title: 'L1Resolver: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e81f097d365702dfce826a10fa9e04997fc34af'
  name: L1Resolver
  code: verified
  code_url: https://etherscan.io/address/0x5e81f097d365702dfce826a10fa9e04997fc34af#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cdb9bc080efe321a797e7286d302b90227cc6de'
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
  source: '0x5e81f097d365702dfce826a10fa9e04997fc34af'
  file: L1Resolver.sol
  line: 38
  has: address signer = ECDSA.recover(hash, sig);
  says: resolveCallback recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5e81f097d365702dfce826a10fa9e04997fc34af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e81f097d365702dfce826a10fa9e04997fc34af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5e81f097d365702dfce826a10fa9e04997fc34af'
  file: L1Resolver.sol
  line: 39
  has: require(signer == ccipSigner, "untrusted");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5e81f097d365702dfce826a10fa9e04997fc34af'
  file: L1Resolver.sol
  line: 23
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5e81f097d365702dfce826a10fa9e04997fc34af'
  fn: ccipSigner()(address)
  is: '0xef5cb480400df8607531ea2896d9a7a3d87159de'
  says: The signer it keeps in storage is 0xef5cb480400df8607531ea2896d9a7a3d87159de at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xef5cb480400df8607531ea2896d9a7a3d87159de'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: L1Resolver.sol:38-39 recovers with ECDSA and requires the stored ccipSigner (0xef5c\u202659de, no code). The bytecode has no 1271 selector, and onlyOwner setSigner (line 23) can replace the signer."
  claims: "89991723a81679f63455f6be63c69d49264bca890ea7df75a1f2ed6134af7b05"
related: []
---

## What happens

L1Resolver checks an ECDSA signature in resolveCallback and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [resolveCallback](https://etherscan.io/address/0x5e81f097d365702dfce826a10fa9e04997fc34af#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x5e81f097d365702dfce826a10fa9e04997fc34af#code) changes the signer; only the owner can call it.
- The signer at the block is [0xef5c…59de](https://etherscan.io/address/0xef5cb480400df8607531ea2896d9a7a3d87159de), an account without code.

## Reviewer notes

### Mechanism

resolveCallback (L1Resolver.sol, line 34) recovers a signer on line 38 and tests it on line 39 against the signer it keeps in storage (ccipSigner() returns 0xef5cb480400df8607531ea2896d9a7a3d87159de). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (L1Resolver.sol, line 23) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
