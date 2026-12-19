---
id: paymentgateway-1e4b8398-rotate-signer-before-migrating
format: 2
title: 'PaymentGateway: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f'
  name: PaymentGateway
  code: verified
  code_url: https://etherscan.io/address/0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa3f18cd89ef2f5b6dc4fbf547df393ec53ec97ab'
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
  source: '0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f'
  file: .deps/mvp-solidity-contracts/src/PaymentGateway.sol
  line: 250
  has: address recovered = ECDSA.recover(digest, signature);
  says: _verifyPayment recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f'
  file: .deps/mvp-solidity-contracts/src/PaymentGateway.sol
  line: 251
  has: if (recovered == address(0)) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f'
  file: .deps/mvp-solidity-contracts/src/PaymentGateway.sol
  line: 167
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f'
  fn: getSigner()(address)
  is: '0x375de46e940089333639a2f6f8cd8d0ae0e082df'
  says: The signer it keeps in storage is 0x375de46e940089333639a2f6f8cd8d0ae0e082df at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x375de46e940089333639a2f6f8cd8d0ae0e082df'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyPayment (line 250-252) ECDSA-recovers and requires recovered == _signer, no 1271 path; updateSigner (line 167) is owner-only with a live EOA owner; signer is a codeless EOA."
  claims: "d96e6dfa077891dd8fd049ed2015daed4d4e3c672203c0728e4d29ac303cacab"
related: []
---

## What happens

PaymentGateway checks an ECDSA signature in _verifyPayment and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [_verifyPayment](https://etherscan.io/address/0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f#code) changes the signer; only the owner can call it.
- The signer at the block is [0x375d…82df](https://etherscan.io/address/0x375de46e940089333639a2f6f8cd8d0ae0e082df), an account without code.

## Reviewer notes

### Mechanism

_verifyPayment (.deps/mvp-solidity-contracts/src/PaymentGateway.sol, line 223) recovers a signer on line 250 and tests it on line 251 against the signer it keeps in storage (getSigner() returns 0x375de46e940089333639a2f6f8cd8d0ae0e082df). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (.deps/mvp-solidity-contracts/src/PaymentGateway.sol, line 167) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
