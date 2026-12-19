---
id: spaceshipmint-cc2be2ac-rotate-signer-before-migrating
format: 2
title: 'SpaceshipMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc2be2ac1ba2ec21a6bfdda432f4c6c3651eb458'
  name: SpaceshipMint
  code: verified
  code_url: https://etherscan.io/address/0xcc2be2ac1ba2ec21a6bfdda432f4c6c3651eb458#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdb1b5a57a9c7859655993d152b4e315de8864a21'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcc2be2ac1ba2ec21a6bfdda432f4c6c3651eb458'
  file: contracts/mint/SpaceshipMint.sol
  line: 65
  has: return _admin == ECDSA.recover(digest, signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcc2be2ac1ba2ec21a6bfdda432f4c6c3651eb458'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcc2be2ac1ba2ec21a6bfdda432f4c6c3651eb458'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcc2be2ac1ba2ec21a6bfdda432f4c6c3651eb458'
  file: contracts/mint/SpaceshipMint.sol
  line: 72
  has: function setAdmin
  says: setAdmin changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: SpaceshipMint.sol:65 compares ECDSA.recover with the stored _admin, and no 1271 selector is in the code. setAdmin (line 72) is onlyOwner, and the owner 0xdb1b\u20264a21 is a live EOA (nonce 3)."
  claims: "617f32e51307509013247d1bd355daeb305763cacaa81c65cf4d429064956297"
related: []
---

## What happens

SpaceshipMint checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAdmin changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0xcc2be2ac1ba2ec21a6bfdda432f4c6c3651eb458#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdmin](https://etherscan.io/address/0xcc2be2ac1ba2ec21a6bfdda432f4c6c3651eb458#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verify (contracts/mint/SpaceshipMint.sol, line 60) recovers a signer on line 65 and tests it on line 65 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAdmin (contracts/mint/SpaceshipMint.sol, line 72) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
