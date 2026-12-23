---
id: vibecatsnftv3-65cdf7fa-rotate-signer-before-migrating
format: 2
title: 'VibeCatsNFTV3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65cdf7fa2728eb16935ef61a47f2478acba76069'
  name: VibeCatsNFTV3
  code: verified
  code_url: https://etherscan.io/address/0x65cdf7fa2728eb16935ef61a47f2478acba76069#code
  copies: 1
  upgradeable: 'no'
  admin: '0x580745d3e842a664977e080edd7beb33198e4509'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVoucherSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x65cdf7fa2728eb16935ef61a47f2478acba76069'
  file: contracts/VibeCatsNFTV3.sol
  line: 260
  has: address signer = digest.recover(signature);
  says: _verifyVoucher recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x65cdf7fa2728eb16935ef61a47f2478acba76069'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x65cdf7fa2728eb16935ef61a47f2478acba76069'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x65cdf7fa2728eb16935ef61a47f2478acba76069'
  file: contracts/VibeCatsNFTV3.sol
  line: 261
  has: return signer == voucherSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x65cdf7fa2728eb16935ef61a47f2478acba76069'
  file: contracts/VibeCatsNFTV3.sol
  line: 287
  has: function setVoucherSigner
  says: setVoucherSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x65cdf7fa2728eb16935ef61a47f2478acba76069'
  fn: voucherSigner()(address)
  is: '0x580745d3e842a664977e080edd7beb33198e4509'
  says: The signer it keeps in storage is 0x580745d3e842a664977e080edd7beb33198e4509 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x580745d3e842a664977e080edd7beb33198e4509'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyVoucher recovers with ECDSA and compares to stored voucherSigner (lines 260-261), no 1271 selector, owner-only setVoucherSigner (287), signer 0x5807\u20264509 has no code."
  claims: "7f2c55cd3e8defbb311944227481edda3cb870155538eafeb7c9c75c9f01ffab"
related: []
---

## What happens

VibeCatsNFTV3 checks an ECDSA signature in _verifyVoucher and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVoucherSigner changes the signer.

## Evidence

- [_verifyVoucher](https://etherscan.io/address/0x65cdf7fa2728eb16935ef61a47f2478acba76069#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVoucherSigner](https://etherscan.io/address/0x65cdf7fa2728eb16935ef61a47f2478acba76069#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5807…4509](https://etherscan.io/address/0x580745d3e842a664977e080edd7beb33198e4509), an account without code.

## Reviewer notes

### Mechanism

_verifyVoucher (contracts/VibeCatsNFTV3.sol, line 246) recovers a signer on line 260 and tests it on line 261 against the signer it keeps in storage (voucherSigner() returns 0x580745d3e842a664977e080edd7beb33198e4509). Neither isValidSignature selector is in the code, so that account is never asked. setVoucherSigner (contracts/VibeCatsNFTV3.sol, line 287) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
