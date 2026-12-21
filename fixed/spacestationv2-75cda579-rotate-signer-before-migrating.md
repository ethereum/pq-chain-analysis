---
id: spacestationv2-75cda579-rotate-signer-before-migrating
format: 2
title: 'SpaceStationV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5'
  name: SpaceStationV2
  code: verified
  code_url: https://etherscan.io/address/0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateGalaxySigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5'
  file: SpaceStationV2.sol
  line: 602
  has: return ECDSA.recover(hash, signature) == galaxy_signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5'
  file: SpaceStationV2.sol
  line: 417
  has: function updateGalaxySigner
  says: updateGalaxySigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5'
  fn: galaxy_signer()(address)
  is: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
  says: The signer it keeps in storage is 0x111ae6fe1ad173def8dc36e9dff5144c713f2880 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x111ae6fe1ad173def8dc36e9dff5144c713f2880'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (SpaceStationV2.sol:602) compares ECDSA.recover with the stored galaxy_signer, a codeless account; updateGalaxySigner (line 417) replaces it, and the manager is a live EOA."
  claims: "b015273ba43477db5a31cd2c3956255c1c3ae1ec0a20bdf004090c70b3f7f2d7"
related: []
---

## What happens

SpaceStationV2 checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateGalaxySigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateGalaxySigner](https://etherscan.io/address/0x75cda57917e9f73705dc8bcf8a6b2f99adbdc5a5#code) changes the signer.
- The signer at the block is [0x111a…2880](https://etherscan.io/address/0x111ae6fe1ad173def8dc36e9dff5144c713f2880), an account without code.

## Reviewer notes

### Mechanism

_verify (SpaceStationV2.sol, line 597) recovers a signer on line 602 and tests it on line 602 against the signer it keeps in storage (galaxy_signer() returns 0x111ae6fe1ad173def8dc36e9dff5144c713f2880). Neither isValidSignature selector is in the code, so that account is never asked. updateGalaxySigner (SpaceStationV2.sol, line 417) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
