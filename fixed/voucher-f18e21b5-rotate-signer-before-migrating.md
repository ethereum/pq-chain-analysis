---
id: voucher-f18e21b5-rotate-signer-before-migrating
format: 2
title: 'Voucher: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf18e21b5caec88848c65251fdb20a4375859a3ec'
  name: Voucher
  code: verified
  code_url: https://etherscan.io/address/0xf18e21b5caec88848c65251fdb20a4375859a3ec#code
  copies: 1
  admin: '0x2f99ec49e146ee732fd235a62887e205feff0b77'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xf18e21b5caec88848c65251fdb20a4375859a3ec'
  file: contracts/Voucher.sol
  line: 53
  has: address signer = verifyVoucherInfo(voucher);
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf18e21b5caec88848c65251fdb20a4375859a3ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf18e21b5caec88848c65251fdb20a4375859a3ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf18e21b5caec88848c65251fdb20a4375859a3ec'
  file: contracts/Voucher.sol
  line: 55
  has: _allowedMinters[signer] == true,
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf18e21b5caec88848c65251fdb20a4375859a3ec'
  file: contracts/Voucher.sol
  line: 43
  has: function addSigner
  says: addSigner changes who may sign
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buy ECDSA-recovers and checks _allowedMinters (Voucher.sol:53,55); no 1271 selectors; addSigner (line 43) is onlyOwner and the owner is a live account without code (nonce 18)."
  claims: "f145318522d3187009f1df7de126878e4d221542d9973f9968ef134a7cef338d"
related: []
---

## What happens

Voucher accepts a call to buy only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addSigner changes who may sign.

## Evidence

- [buy](https://etherscan.io/address/0xf18e21b5caec88848c65251fdb20a4375859a3ec#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addSigner](https://etherscan.io/address/0xf18e21b5caec88848c65251fdb20a4375859a3ec#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

buy (contracts/Voucher.sol, line 51) recovers a signer on line 53 and tests it on line 55 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addSigner (contracts/Voucher.sol, line 43) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
