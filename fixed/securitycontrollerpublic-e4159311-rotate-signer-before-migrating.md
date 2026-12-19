---
id: securitycontrollerpublic-e4159311-rotate-signer-before-migrating
format: 2
title: 'SecurityControllerPublic: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0'
  name: SecurityControllerPublic
  code: verified
  code_url: https://etherscan.io/address/0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03cfde06db9dd820ab0f467e43f93026afb2d277'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setIssuer so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0'
  file: contracts/controllers/SecurityControllerPublic.sol
  line: 53
  has: address signer = ECDSA.recover(ethSignedHash, signature);
  says: validateMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0'
  file: contracts/controllers/SecurityControllerPublic.sol
  line: 55
  has: require(authorizedIssuers[signer], "Invalid oracle signature");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0'
  file: contracts/controllers/SecurityControllerPublic.sol
  line: 28
  has: function setIssuer
  says: setIssuer changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateMint recovers via ECDSA.recover (line 53) checked against authorizedIssuers (line 55), no 1271 selector; owner-only setIssuer (line 28) rotates; owner is a live EOA"
  claims: "58b181c39e21cd658dbd144848f3b931d95e5392cc0410f941a00898588b1051"
related: []
---

## What happens

SecurityControllerPublic accepts a call to validateMint only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setIssuer changes who may sign.

## Evidence

- [validateMint](https://etherscan.io/address/0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setIssuer](https://etherscan.io/address/0xe4159311bdc22fb4d8b7a7b6991a4f836d7f03f0#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

validateMint (contracts/controllers/SecurityControllerPublic.sol, line 36) recovers a signer on line 53 and tests it on line 55 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setIssuer (contracts/controllers/SecurityControllerPublic.sol, line 28) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
