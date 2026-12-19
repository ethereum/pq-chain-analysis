---
id: paymentrouter-f0f9bc0e-rotate-signer-before-migrating
format: 2
title: 'PaymentRouter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b'
  name: PaymentRouter
  code: verified
  code_url: https://etherscan.io/address/0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5158fe5a8d5255d935766e9d6c7fe09cae2c9810'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b'
  file: newChargePaymentTracker.sol
  line: 95
  has: address signer = digest.recover(signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b'
  file: newChargePaymentTracker.sol
  line: 96
  has: if (signer != trustedSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b'
  file: newChargePaymentTracker.sol
  line: 127
  has: function updateTrustedSigner
  says: updateTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b'
  fn: trustedSigner()(address)
  is: '0x5158fe5a8d5255d935766e9d6c7fe09cae2c9810'
  says: The signer it keeps in storage is 0x5158fe5a8d5255d935766e9d6c7fe09cae2c9810 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5158fe5a8d5255d935766e9d6c7fe09cae2c9810'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (line 95-96) recovers and compares to stored trustedSigner 0x5158\u20269810 (no code); onlyOwner updateTrustedSigner (line 127) rotates it; no 1271 selector."
  claims: "59aee93b3e51c396f7305e5241f08d48dd922bd733fef27b6fab9d0df22c4832"
related: []
---

## What happens

PaymentRouter checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateTrustedSigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateTrustedSigner](https://etherscan.io/address/0xf0f9bc0e0f38f42f4f5c26fb6665894e292d975b#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5158…9810](https://etherscan.io/address/0x5158fe5a8d5255d935766e9d6c7fe09cae2c9810), an account without code.

## Reviewer notes

### Mechanism

_verify (newChargePaymentTracker.sol, line 76) recovers a signer on line 95 and tests it on line 96 against the signer it keeps in storage (trustedSigner() returns 0x5158fe5a8d5255d935766e9d6c7fe09cae2c9810). Neither isValidSignature selector is in the code, so that account is never asked. updateTrustedSigner (newChargePaymentTracker.sol, line 127) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
