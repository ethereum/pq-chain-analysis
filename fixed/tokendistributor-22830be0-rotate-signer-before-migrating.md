---
id: tokendistributor-22830be0-rotate-signer-before-migrating
format: 2
title: 'TokenDistributor: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22830be0954ff3bf7929405c488b1bba54a7e0d3'
  name: TokenDistributor
  code: verified
  code_url: https://etherscan.io/address/0x22830be0954ff3bf7929405c488b1bba54a7e0d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x207b2decea5620bc1b811e8b9f6dfd3d66b4545e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setNewSignerValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x22830be0954ff3bf7929405c488b1bba54a7e0d3'
  file: contracts/TokenDistributor.sol
  line: 110
  has: address signer = ecrecover(_getEthSignedMessageHash(_message), v,r,s);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x22830be0954ff3bf7929405c488b1bba54a7e0d3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x22830be0954ff3bf7929405c488b1bba54a7e0d3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x22830be0954ff3bf7929405c488b1bba54a7e0d3'
  file: contracts/TokenDistributor.sol
  line: 111
  has: return signer == signerValidator;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x22830be0954ff3bf7929405c488b1bba54a7e0d3'
  file: contracts/TokenDistributor.sol
  line: 132
  has: function setNewSignerValidator
  says: setNewSignerValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x22830be0954ff3bf7929405c488b1bba54a7e0d3'
  fn: signerValidator()(address)
  is: '0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b'
  says: The signer it keeps in storage is 0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (TokenDistributor.sol:110-111) checks ecrecover against stored signerValidator, no 1271; onlyAdmin setNewSignerValidator, live owner EOA, signer 0xa10a\u2026 codeless"
  claims: "c086009cb2b16a05f07fc946a54225a32ddc6ad7cd1c79e9a63273e19aa6e077"
related: []
---

## What happens

TokenDistributor checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setNewSignerValidator changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x22830be0954ff3bf7929405c488b1bba54a7e0d3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setNewSignerValidator](https://etherscan.io/address/0x22830be0954ff3bf7929405c488b1bba54a7e0d3#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xa10a…0a5b](https://etherscan.io/address/0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/TokenDistributor.sol, line 107) recovers a signer on line 110 and tests it on line 111 against the signer it keeps in storage (signerValidator() returns 0xa10ae026bbb2736eea1bb7754a3e8baba4910a5b). Neither isValidSignature selector is in the code, so that account is never asked. setNewSignerValidator (contracts/TokenDistributor.sol, line 132) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
