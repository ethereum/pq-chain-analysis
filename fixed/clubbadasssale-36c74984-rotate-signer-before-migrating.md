---
id: clubbadasssale-36c74984-rotate-signer-before-migrating
format: 2
title: 'ClubBadassSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36c74984d2633c71d99e54645420a4bd96df7dd0'
  name: ClubBadassSale
  code: verified
  code_url: https://etherscan.io/address/0x36c74984d2633c71d99e54645420a4bd96df7dd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8cbf355afc137de9388e22dd611a6409cee811e7'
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
  source: '0x36c74984d2633c71d99e54645420a4bd96df7dd0'
  file: src/ClubBadassSale.sol
  line: 353
  has: (address recovered, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signature);
  says: _consumeApproval recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x36c74984d2633c71d99e54645420a4bd96df7dd0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x36c74984d2633c71d99e54645420a4bd96df7dd0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x36c74984d2633c71d99e54645420a4bd96df7dd0'
  file: src/ClubBadassSale.sol
  line: 354
  has: if (err != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x36c74984d2633c71d99e54645420a4bd96df7dd0'
  file: src/ClubBadassSale.sol
  line: 282
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x36c74984d2633c71d99e54645420a4bd96df7dd0'
  fn: signer()(address)
  is: '0x7645f425724e15caa058f4729962c575b486b740'
  says: The signer it keeps in storage is 0x7645f425724e15caa058f4729962c575b486b740 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7645f425724e15caa058f4729962c575b486b740'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _consumeApproval (src/ClubBadassSale.sol:353-354) accepts only stored signer 0x7645\u2026b740, a code-less account; no 1271 selector; owner-only setSigner (line 282) replaces it."
  claims: "6744130e24af391c6e965b0d524ca81cf1071b7d82ffa7f2198aec499d01d55d"
related: []
---

## What happens

ClubBadassSale checks an ECDSA signature in _consumeApproval and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_consumeApproval](https://etherscan.io/address/0x36c74984d2633c71d99e54645420a4bd96df7dd0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x36c74984d2633c71d99e54645420a4bd96df7dd0#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7645…b740](https://etherscan.io/address/0x7645f425724e15caa058f4729962c575b486b740), an account without code.

## Reviewer notes

### Mechanism

_consumeApproval (src/ClubBadassSale.sol, line 343) recovers a signer on line 353 and tests it on line 354 against the signer it keeps in storage (signer() returns 0x7645f425724e15caa058f4729962c575b486b740). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/ClubBadassSale.sol, line 282) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
