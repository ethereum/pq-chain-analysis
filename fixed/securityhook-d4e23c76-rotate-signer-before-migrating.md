---
id: securityhook-d4e23c76-rotate-signer-before-migrating
format: 2
title: 'SecurityHook: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4e23c76e56532c0620f0b80e62918cc7ca9d442'
  name: SecurityHook
  code: verified
  code_url: https://etherscan.io/address/0xd4e23c76e56532c0620f0b80e62918cc7ca9d442#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6fd2d2e8b0a1e285e273f15a75ca74f4507dee12'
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
  source: '0xd4e23c76e56532c0620f0b80e62918cc7ca9d442'
  file: contracts/hooks/securityHook/SecurityHook.sol
  line: 142
  has: address recoveredAddress = hash.recover(hookSignature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd4e23c76e56532c0620f0b80e62918cc7ca9d442'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd4e23c76e56532c0620f0b80e62918cc7ca9d442'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd4e23c76e56532c0620f0b80e62918cc7ca9d442'
  file: contracts/hooks/securityHook/SecurityHook.sol
  line: 143
  has: if (!signers[recoveredAddress]) {
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd4e23c76e56532c0620f0b80e62918cc7ca9d442'
  file: contracts/hooks/securityHook/SecurityHook.sol
  line: 73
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature recovers with ECDSA at line 142 and checks the stored signers map at line 143. There is no 1271 selector. The owner can call addSigner (line 73), and the owner is a live EOA (nonce 19)."
  claims: "5d123a257eec240c5773fa4a5ddef9930a5d0800543277ff525f88fd503b8dd5"
related: []
---

## What happens

SecurityHook checks an ECDSA signature in verifySignature and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addSigner changes who may sign.

## Evidence

- [verifySignature](https://etherscan.io/address/0xd4e23c76e56532c0620f0b80e62918cc7ca9d442#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addSigner](https://etherscan.io/address/0xd4e23c76e56532c0620f0b80e62918cc7ca9d442#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

verifySignature (contracts/hooks/securityHook/SecurityHook.sol, line 141) recovers a signer on line 142 and tests it on line 143 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addSigner (contracts/hooks/securityHook/SecurityHook.sol, line 73) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
