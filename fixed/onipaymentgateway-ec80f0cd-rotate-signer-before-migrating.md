---
id: onipaymentgateway-ec80f0cd-rotate-signer-before-migrating
format: 2
title: 'OniPaymentGateway: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f'
  name: OniPaymentGateway
  code: verified
  code_url: https://etherscan.io/address/0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fa69b3bedc4f45cc9b5191b99dcfd23c06a2a1d'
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
  source: '0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f'
  file: OniPaymentGateway.sol
  line: 695
  has: _recoverSigner(hashMessage, signature) == _signer,
  says: _validate recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f'
  file: OniPaymentGateway.sol
  line: 738
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f'
  fn: signer()(address)
  is: '0xbcdbdc4d03a6297725e4863ac3e9444973a58e53'
  says: The signer it keeps in storage is 0xbcdbdc4d03a6297725e4863ac3e9444973a58e53 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbcdbdc4d03a6297725e4863ac3e9444973a58e53'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validate (line 695) compares ecrecover to stored _signer with no 1271 path; onlyOwner updateSigner (line 738) rotates it; signer 0xbcdb\u20268e53 has no code; owner is live."
  claims: "3bdca90c664e418c958cfa6f52998d6436e71788f4449899c8b2d0f844aa94da"
related: []
---

## What happens

OniPaymentGateway checks an ECDSA signature in _validate and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [_validate](https://etherscan.io/address/0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xbcdb…8e53](https://etherscan.io/address/0xbcdbdc4d03a6297725e4863ac3e9444973a58e53), an account without code.

## Reviewer notes

### Mechanism

_validate (OniPaymentGateway.sol, line 686) recovers a signer on line 695 and tests it on line 695 against the signer it keeps in storage (signer() returns 0xbcdbdc4d03a6297725e4863ac3e9444973a58e53). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (OniPaymentGateway.sol, line 738) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
