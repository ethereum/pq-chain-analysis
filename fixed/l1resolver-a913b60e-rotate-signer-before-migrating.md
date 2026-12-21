---
id: l1resolver-a913b60e-rotate-signer-before-migrating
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
  address: '0xa913b60e3abc7c30980be887edae0c9274353091'
  name: L1Resolver
  code: verified
  code_url: https://etherscan.io/address/0xa913b60e3abc7c30980be887edae0c9274353091#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb013d264b8ce1173ca1c6d68ac71c1ae963d6b32'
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
  source: '0xa913b60e3abc7c30980be887edae0c9274353091'
  file: ensres/L1Resolver.sol
  line: 158
  has: .recover(sig);
  says: resolveWithProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa913b60e3abc7c30980be887edae0c9274353091'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa913b60e3abc7c30980be887edae0c9274353091'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa913b60e3abc7c30980be887edae0c9274353091'
  file: ensres/L1Resolver.sol
  line: 160
  has: if (recovered != trustedSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa913b60e3abc7c30980be887edae0c9274353091'
  file: ensres/L1Resolver.sol
  line: 84
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa913b60e3abc7c30980be887edae0c9274353091'
  fn: trustedSigner()(address)
  is: '0x7378ca9de4a8921bd22331c6d8fcb2d176258bf2'
  says: The signer it keeps in storage is 0x7378ca9de4a8921bd22331c6d8fcb2d176258bf2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7378ca9de4a8921bd22331c6d8fcb2d176258bf2'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: resolveWithProof recovers with ECDSA (line 158) and compares the result to the stored trustedSigner (line 160). The owner can replace it with setTrustedSigner (line 84). The signer 0x7378\u2026 has no code."
  claims: "05547c949d5c8b01329e310243fd1caa51fa4d043652a1b3058404402697ac23"
related: []
---

## What happens

L1Resolver checks an ECDSA signature in resolveWithProof and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xa913b60e3abc7c30980be887edae0c9274353091#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0xa913b60e3abc7c30980be887edae0c9274353091#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7378…8bf2](https://etherscan.io/address/0x7378ca9de4a8921bd22331c6d8fcb2d176258bf2), an account without code.

## Reviewer notes

### Mechanism

resolveWithProof (ensres/L1Resolver.sol, line 136) recovers a signer on line 158 and tests it on line 160 against the signer it keeps in storage (trustedSigner() returns 0x7378ca9de4a8921bd22331c6d8fcb2d176258bf2). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (ensres/L1Resolver.sol, line 84) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
