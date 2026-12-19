---
id: scatterbidrouter-74f45bf1-rotate-signer-before-migrating
format: 2
title: 'ScatterBidRouter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74f45bf14004dab390c13e718efb74d37ba4bb68'
  name: ScatterBidRouter
  code: verified
  code_url: https://etherscan.io/address/0x74f45bf14004dab390c13e718efb74d37ba4bb68#code
  copies: 1
  upgradeable: 'no'
  admin: '0x62c9de2cc5086c6d52954bd16590ad0145443de9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setFeeAuthorizer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x74f45bf14004dab390c13e718efb74d37ba4bb68'
  file: src/ScatterBidRouter.sol
  line: 213
  has: if (ECDSA.recover(digest, signature) != feeAuthorizer) revert InvalidFeeAuthorization();
  says: _validateFeeAuthorization recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x74f45bf14004dab390c13e718efb74d37ba4bb68'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x74f45bf14004dab390c13e718efb74d37ba4bb68'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x74f45bf14004dab390c13e718efb74d37ba4bb68'
  file: src/ScatterBidRouter.sol
  line: 216
  has: function setFeeAuthorizer
  says: setFeeAuthorizer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x74f45bf14004dab390c13e718efb74d37ba4bb68'
  fn: feeAuthorizer()(address)
  is: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  says: The signer it keeps in storage is 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 213 compares ECDSA.recover against the stored feeAuthorizer, and the bytecode has no 1271 selector. The owner can rotate the signer with setFeeAuthorizer (line 216), and the signer 0x1f28\u20269383 has no code."
  claims: "6fc1f8326831a72f88a92b01b2d9aaeb9a4e9458b8f31b67fbe2d685c5383374"
related: []
---

## What happens

ScatterBidRouter checks an ECDSA signature in _validateFeeAuthorization and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setFeeAuthorizer changes the signer.

## Evidence

- [_validateFeeAuthorization](https://etherscan.io/address/0x74f45bf14004dab390c13e718efb74d37ba4bb68#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setFeeAuthorizer](https://etherscan.io/address/0x74f45bf14004dab390c13e718efb74d37ba4bb68#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1f28…9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), an account without code.

## Reviewer notes

### Mechanism

_validateFeeAuthorization (src/ScatterBidRouter.sol, line 197) recovers a signer on line 213 and tests it on line 213 against the signer it keeps in storage (feeAuthorizer() returns 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383). Neither isValidSignature selector is in the code, so that account is never asked. setFeeAuthorizer (src/ScatterBidRouter.sol, line 216) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
