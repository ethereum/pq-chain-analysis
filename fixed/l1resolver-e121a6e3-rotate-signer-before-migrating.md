---
id: l1resolver-e121a6e3-rotate-signer-before-migrating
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
  address: '0xe121a6e3a50008efe9c617214320c2f9ff903411'
  name: L1Resolver
  code: verified
  code_url: https://etherscan.io/address/0xe121a6e3a50008efe9c617214320c2f9ff903411#code
  copies: 1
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
  source: '0xe121a6e3a50008efe9c617214320c2f9ff903411'
  file: L1NewNewPassthroughResolver.sol
  line: 101
  has: address signer = ECDSA.recover(hash, sig);
  says: resolveCallback recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe121a6e3a50008efe9c617214320c2f9ff903411'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe121a6e3a50008efe9c617214320c2f9ff903411'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe121a6e3a50008efe9c617214320c2f9ff903411'
  file: L1NewNewPassthroughResolver.sol
  line: 102
  has: require(signer == ccipSigner, "untrusted");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe121a6e3a50008efe9c617214320c2f9ff903411'
  file: L1NewNewPassthroughResolver.sol
  line: 39
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe121a6e3a50008efe9c617214320c2f9ff903411'
  fn: ccipSigner()(address)
  is: '0x92d253732d906568a2e1586bba70d2ac9e7b0dae'
  says: The signer it keeps in storage is 0x92d253732d906568a2e1586bba70d2ac9e7b0dae at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x92d253732d906568a2e1586bba70d2ac9e7b0dae'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: resolveCallback recovers with ECDSA and requires ccipSigner (lines 101-102); onlyOwner setSigner (line 39) replaces it; signer 0x92d2\u20260dae has no code, and owner is a live EOA (nonce 1217)."
  claims: "e706084a4a62be22dc2b3e449856a585e2690db65de62cc9c6f6b80a8fe6ceec"
related: []
---

## What happens

L1Resolver checks an ECDSA signature in resolveCallback and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [resolveCallback](https://etherscan.io/address/0xe121a6e3a50008efe9c617214320c2f9ff903411#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xe121a6e3a50008efe9c617214320c2f9ff903411#code) changes the signer; only the owner can call it.
- The signer at the block is [0x92d2…0dae](https://etherscan.io/address/0x92d253732d906568a2e1586bba70d2ac9e7b0dae), an account without code.

## Reviewer notes

### Mechanism

resolveCallback (L1NewNewPassthroughResolver.sol, line 97) recovers a signer on line 101 and tests it on line 102 against the signer it keeps in storage (ccipSigner() returns 0x92d253732d906568a2e1586bba70d2ac9e7b0dae). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (L1NewNewPassthroughResolver.sol, line 39) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
