---
id: airdropdistribution-9756afe5-rotate-signer-before-migrating
format: 2
title: 'AirdropDistribution: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9756afe5b5fc8bc9157ac1af2080e61664783d4e'
  name: AirdropDistribution
  code: verified
  code_url: https://etherscan.io/address/0x9756afe5b5fc8bc9157ac1af2080e61664783d4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03e73eca5936cc4d4eb2a2a7dd0644f97e58424d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addApprover so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x9756afe5b5fc8bc9157ac1af2080e61664783d4e'
  file: contracts/lib/AirdropDistribution.sol
  line: 41
  has: address signer = ecrecover(
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9756afe5b5fc8bc9157ac1af2080e61664783d4e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9756afe5b5fc8bc9157ac1af2080e61664783d4e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9756afe5b5fc8bc9157ac1af2080e61664783d4e'
  file: contracts/lib/AirdropDistribution.sol
  line: 50
  has: return mappingApprover[signer];
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9756afe5b5fc8bc9157ac1af2080e61664783d4e'
  file: contracts/lib/AirdropDistribution.sol
  line: 31
  has: function addApprover
  says: addApprover changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature checks ecrecover against mappingApprover (lines 41, 50) with no 1271 path; addApprover (line 31) lets the owner rotate, and the owner is a live code-less key (nonce 79)"
  claims: "18f1df2972d2e86622419c1441e0b6d14d67f40a5524451dca0ea8a76b99fc88"
related: []
---

## What happens

AirdropDistribution checks an ECDSA signature in verifySignature and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addApprover changes who may sign.

## Evidence

- [verifySignature](https://etherscan.io/address/0x9756afe5b5fc8bc9157ac1af2080e61664783d4e#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addApprover](https://etherscan.io/address/0x9756afe5b5fc8bc9157ac1af2080e61664783d4e#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

verifySignature (contracts/lib/AirdropDistribution.sol, line 35) recovers a signer on line 41 and tests it on line 50 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addApprover (contracts/lib/AirdropDistribution.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
