---
id: traveltoucans-b5e62996-rotate-signer-before-migrating
format: 2
title: 'TravelToucans: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5e629966f7c47c7a020486b59ec1fda03911d28'
  name: TravelToucans
  code: verified
  code_url: https://etherscan.io/address/0xb5e629966f7c47c7a020486b59ec1fda03911d28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x152c93a54f021bb5bd746786874ea7371c64dd1d'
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
  source: '0xb5e629966f7c47c7a020486b59ec1fda03911d28'
  file: contracts/TravelToucans.sol
  line: 112
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: isPreListed recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb5e629966f7c47c7a020486b59ec1fda03911d28'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb5e629966f7c47c7a020486b59ec1fda03911d28'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb5e629966f7c47c7a020486b59ec1fda03911d28'
  file: contracts/TravelToucans.sol
  line: 174
  has: function setSigner
  says: setSigner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isPreListed (line 112) compares ecrecover with the stored signer (slot 8, set); no 1271 selector; owner-only setSigner (line 174) replaces it, and the owner is a live account"
  claims: "029cf0545852391c2aa5dd37226726591ea280e0c05fd22cc851ad25f0ad34e4"
related: []
---

## What happens

TravelToucans checks an ECDSA signature in isPreListed and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [isPreListed](https://etherscan.io/address/0xb5e629966f7c47c7a020486b59ec1fda03911d28#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xb5e629966f7c47c7a020486b59ec1fda03911d28#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

isPreListed (contracts/TravelToucans.sol, line 108) recovers a signer on line 112 and tests it on line 112 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/TravelToucans.sol, line 174) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
