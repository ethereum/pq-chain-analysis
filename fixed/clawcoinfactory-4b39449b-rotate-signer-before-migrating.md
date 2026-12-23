---
id: clawcoinfactory-4b39449b-rotate-signer-before-migrating
format: 2
title: 'ClawCoinFactory: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b39449b64baa1e03319d0b21be3faf9867fa7eb'
  name: ClawCoinFactory
  code: verified
  code_url: https://etherscan.io/address/0x4b39449b64baa1e03319d0b21be3faf9867fa7eb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff7a3205ae437d5f2232d14ab3ec4f42fa7ef7af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4b39449b64baa1e03319d0b21be3faf9867fa7eb'
  file: project/contracts/ClawCoinFactory.sol
  line: 253
  has: ECDSA.tryRecover(digest, signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4b39449b64baa1e03319d0b21be3faf9867fa7eb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b39449b64baa1e03319d0b21be3faf9867fa7eb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4b39449b64baa1e03319d0b21be3faf9867fa7eb'
  file: project/contracts/ClawCoinFactory.sol
  line: 255
  has: if (err != ECDSA.RecoverError.NoError) return false;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4b39449b64baa1e03319d0b21be3faf9867fa7eb'
  file: project/contracts/ClawCoinFactory.sol
  line: 213
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4b39449b64baa1e03319d0b21be3faf9867fa7eb'
  fn: trustedSigner()(address)
  is: '0xff7a3205ae437d5f2232d14ab3ec4f42fa7ef7af'
  says: The signer it keeps in storage is 0xff7a3205ae437d5f2232d14ab3ec4f42fa7ef7af at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xff7a3205ae437d5f2232d14ab3ec4f42fa7ef7af'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (line 257) and purchase (276) accept only trustedSigner, a codeless key account (0xff7a\u2026f7af) that the owner can replace with setTrustedSigner (213); no ERC-1271 selector in the code."
  claims: "37a548e7447f9853c05100056871fb13df090deeaed9dfb1cfad38211a6a5ca9"
related: []
---

## What happens

ClawCoinFactory checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0x4b39449b64baa1e03319d0b21be3faf9867fa7eb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x4b39449b64baa1e03319d0b21be3faf9867fa7eb#code) changes the signer; only the owner can call it.
- The signer at the block is [0xff7a…f7af](https://etherscan.io/address/0xff7a3205ae437d5f2232d14ab3ec4f42fa7ef7af), an account without code.

## Reviewer notes

### Mechanism

verify (project/contracts/ClawCoinFactory.sol, line 238) recovers a signer on line 253 and tests it on line 255 against the signer it keeps in storage (trustedSigner() returns 0xff7a3205ae437d5f2232d14ab3ec4f42fa7ef7af). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (project/contracts/ClawCoinFactory.sol, line 213) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
