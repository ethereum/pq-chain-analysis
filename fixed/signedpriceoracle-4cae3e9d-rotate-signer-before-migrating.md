---
id: signedpriceoracle-4cae3e9d-rotate-signer-before-migrating
format: 2
title: 'SignedPriceOracle: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc'
  name: SignedPriceOracle
  code: verified
  code_url: https://etherscan.io/address/0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9709a004a412f5869764e0d52c223db8c7521d35'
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
  source: '0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc'
  file: project/contracts/SignedPriceOracle.sol
  line: 112
  has: if (ECDSA.recover(digest, signature) != signer) revert BadSignature();
  says: _verifyReport recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc'
  file: project/contracts/SignedPriceOracle.sol
  line: 176
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc'
  fn: signer()(address)
  is: '0x9709a004a412f5869764e0d52c223db8c7521d35'
  says: The signer it keeps in storage is 0x9709a004a412f5869764e0d52c223db8c7521d35 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9709a004a412f5869764e0d52c223db8c7521d35'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 112 checks ECDSA.recover against the stored signer, and neither 1271 selector is in the code. Owner-only setSigner (l.176) replaces the signer, which is 0x9709\u2026, a 7702-delegated account."
  claims: "0cd48b673de3fc969e2a0ba3533de487f19f2cbcbc5edc906c42199d51298ec8"
related: []
---

## What happens

SignedPriceOracle checks an ECDSA signature in _verifyReport and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verifyReport](https://etherscan.io/address/0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x4cae3e9d3095fdb570170e77e13dff0dc74e61bc#code) changes the signer (through _setSigner); only the owner can call it.
- The signer at the block is [0x9709…1d35](https://etherscan.io/address/0x9709a004a412f5869764e0d52c223db8c7521d35), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

_verifyReport (project/contracts/SignedPriceOracle.sol, line 98) recovers a signer on line 112 and tests it on line 112 against the signer it keeps in storage (signer() returns 0x9709a004a412f5869764e0d52c223db8c7521d35). Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (project/contracts/SignedPriceOracle.sol, line 190) writes it, called by setSigner. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
