---
id: superfan-6838a7eb-rotate-signer-before-migrating
format: 2
title: 'SuperFan: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0'
  name: SuperFan
  code: verified
  code_url: https://etherscan.io/address/0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1dadfde22c684e8c89f28df55a04cd12b4bfca7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addAdmin so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0'
  file: SuperFan.sol
  line: 558
  has: address signer = ecrecover(keccak256( abi.encodePacked(prefix,hash)), v, r, s);
  says: setUserControl recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0'
  file: SuperFan.sol
  line: 560
  has: require(paused == false);
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0'
  file: SuperFan.sol
  line: 24
  has: function addAdmin
  says: addAdmin changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: setUserControl recovers with ecrecover (SuperFan.sol:558) and requires admins[signer] (:562), no 1271 selector; owner-only addAdmin (:24) rotates and the owner is a live account with no code."
  claims: "f9a0a6811b6eeee2d8e07483507417ab4a5b079b8097bed5cda1ad38c5033414"
related: []
---

## What happens

SuperFan accepts a call to setUserControl only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addAdmin changes who may sign.

## Evidence

- [setUserControl](https://etherscan.io/address/0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addAdmin](https://etherscan.io/address/0x6838a7eb2d680e2a21f6e58554b4b10ac45cffe0#code) changes who may sign.

## Reviewer notes

### Mechanism

setUserControl (SuperFan.sol, line 553) recovers a signer on line 558 and tests it on line 560 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addAdmin (SuperFan.sol, line 24) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
