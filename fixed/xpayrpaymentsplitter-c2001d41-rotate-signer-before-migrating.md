---
id: xpayrpaymentsplitter-c2001d41-rotate-signer-before-migrating
format: 2
title: 'XPayrPaymentSplitter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2001d417de7a22a85f117ef22d2665ed6c2ab13'
  name: XPayrPaymentSplitter
  code: verified
  code_url: https://etherscan.io/address/0xc2001d417de7a22a85f117ef22d2665ed6c2ab13#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc58cef1cfa68f6f77a1d1bf07737948929dd5a7'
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
  source: '0xc2001d417de7a22a85f117ef22d2665ed6c2ab13'
  file: XPayrPaymentSplitter.sol
  line: 147
  has: if (_recover(digest, signature) != signer) revert InvalidSignature();
  says: _validate recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc2001d417de7a22a85f117ef22d2665ed6c2ab13'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc2001d417de7a22a85f117ef22d2665ed6c2ab13'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc2001d417de7a22a85f117ef22d2665ed6c2ab13'
  file: XPayrPaymentSplitter.sol
  line: 58
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc2001d417de7a22a85f117ef22d2665ed6c2ab13'
  fn: signer()(address)
  is: '0xec388038cfc88ad341d6ba9f3cd45a42d721dabf'
  says: The signer it keeps in storage is 0xec388038cfc88ad341d6ba9f3cd45a42d721dabf at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xec388038cfc88ad341d6ba9f3cd45a42d721dabf'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validate line 147 compares ecrecover with stored signer (0xec38\u2026dabf, no code), no 1271 selector; owner-only setSigner (line 58) can replace it first."
  claims: "43461c0e7010fb87a43bd4681de0b56fe3f3523612658e267dfbc22fab4f5c23"
related: []
---

## What happens

XPayrPaymentSplitter checks an ECDSA signature in _validate and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_validate](https://etherscan.io/address/0xc2001d417de7a22a85f117ef22d2665ed6c2ab13#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xc2001d417de7a22a85f117ef22d2665ed6c2ab13#code) changes the signer; only the owner can call it.
- The signer at the block is [0xec38…dabf](https://etherscan.io/address/0xec388038cfc88ad341d6ba9f3cd45a42d721dabf), an account without code.

## Reviewer notes

### Mechanism

_validate (XPayrPaymentSplitter.sol, line 131) recovers a signer on line 147 and tests it on line 147 against the signer it keeps in storage (signer() returns 0xec388038cfc88ad341d6ba9f3cd45a42d721dabf). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (XPayrPaymentSplitter.sol, line 58) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
