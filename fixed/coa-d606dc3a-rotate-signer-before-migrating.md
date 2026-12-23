---
id: coa-d606dc3a-rotate-signer-before-migrating
format: 2
title: 'COA: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd606dc3ae564b10687982d5acf58aca7132fa0d3'
  name: COA
  code: verified
  code_url: https://etherscan.io/address/0xd606dc3ae564b10687982d5acf58aca7132fa0d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x15f4b78e66786a744f74da5beda5acd5c769cb61'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xd606dc3ae564b10687982d5acf58aca7132fa0d3'
  file: contracts/AccessExtension.sol
  line: 131
  has: ).toEthSignedMessageHash().recover(signature_);
  says: _checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd606dc3ae564b10687982d5acf58aca7132fa0d3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd606dc3ae564b10687982d5acf58aca7132fa0d3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd606dc3ae564b10687982d5acf58aca7132fa0d3'
  file: contracts/AccessExtension.sol
  line: 133
  has: if (!hasRole(CREATE_ROLE, signer) || signer != identity_.authority) {
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xd606dc3ae564b10687982d5acf58aca7132fa0d3'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _checkSignature (AccessExtension.sol:131-133) recovers by ECDSA and requires CREATE_ROLE with no 1271 path; grantRole exists and admin 0x15f4\u2026 is a live EOA (nonce 28)."
  claims: "32be380c4de4f71e1be287ed8b11b4a4fa03e70d939da018b224aac864a7114d"
related: []
---

## What happens

COA checks an ECDSA signature in _checkSignature and accepts only a holder of its signing role. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. grantRole changes who may sign.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xd606dc3ae564b10687982d5acf58aca7132fa0d3#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0xd606dc3ae564b10687982d5acf58aca7132fa0d3#code) changes who may sign.

## Reviewer notes

### Mechanism

_checkSignature (contracts/AccessExtension.sol, line 119) recovers a signer on line 131 and tests it on line 133 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
