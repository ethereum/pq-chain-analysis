---
id: poopers-b19e9b01-rotate-signer-before-migrating
format: 2
title: 'Poopers: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb19e9b010264c837820c9113843f82115d353176'
  name: Poopers
  code: verified
  code_url: https://etherscan.io/address/0xb19e9b010264c837820c9113843f82115d353176#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa286ac5eadb4192016c68e54ad5dcd2f95fc6589'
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
  source: '0xb19e9b010264c837820c9113843f82115d353176'
  file: Poopers/contracts/Poopers.sol
  line: 169
  has: if (ethHash.recover(signature) != signer) revert InvalidSignature();
  says: _validateVoucher recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb19e9b010264c837820c9113843f82115d353176'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb19e9b010264c837820c9113843f82115d353176'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb19e9b010264c837820c9113843f82115d353176'
  file: Poopers/contracts/Poopers.sol
  line: 259
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb19e9b010264c837820c9113843f82115d353176'
  fn: signer()(address)
  is: '0xdd003e5b53803107ccb0257294f666e806501e9a'
  says: The signer it keeps in storage is 0xdd003e5b53803107ccb0257294f666e806501e9a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdd003e5b53803107ccb0257294f666e806501e9a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validateVoucher compares ecrecover with stored signer only (Poopers.sol:169), no 1271 selector; onlyOwner setSigner (line 259) with live EOA owner; signer 0xdd00\u20261e9a has no code"
  claims: "836e3d159fbfed89544887d8c5aa2312a1936c83ae3c3b232d75137dcf8fd7c6"
related: []
---

## What happens

Poopers checks an ECDSA signature in _validateVoucher and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_validateVoucher](https://etherscan.io/address/0xb19e9b010264c837820c9113843f82115d353176#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xb19e9b010264c837820c9113843f82115d353176#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdd00…1e9a](https://etherscan.io/address/0xdd003e5b53803107ccb0257294f666e806501e9a), an account without code.

## Reviewer notes

### Mechanism

_validateVoucher (Poopers/contracts/Poopers.sol, line 152) recovers a signer on line 169 and tests it on line 169 against the signer it keeps in storage (signer() returns 0xdd003e5b53803107ccb0257294f666e806501e9a). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Poopers/contracts/Poopers.sol, line 259) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
