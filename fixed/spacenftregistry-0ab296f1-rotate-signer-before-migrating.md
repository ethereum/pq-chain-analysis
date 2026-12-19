---
id: spacenftregistry-0ab296f1-rotate-signer-before-migrating
format: 2
title: 'SpaceNFTRegistry: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ab296f1c69c33a0c36f6abba2427dc563a804fd'
  name: SpaceNFTRegistry
  code: verified
  code_url: https://etherscan.io/address/0x0ab296f1c69c33a0c36f6abba2427dc563a804fd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x464868685f5ed7cc8260840a8a0e797f48b0dbd0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCosigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0ab296f1c69c33a0c36f6abba2427dc563a804fd'
  file: SpaceNFTRegistry.sol
  line: 1431
  has: return _cosigner == hash.toEthSignedMessageHash().recover(signature);
  says: matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0ab296f1c69c33a0c36f6abba2427dc563a804fd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0ab296f1c69c33a0c36f6abba2427dc563a804fd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0ab296f1c69c33a0c36f6abba2427dc563a804fd'
  file: SpaceNFTRegistry.sol
  line: 1437
  has: function setCosigner
  says: setCosigner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchSigner (line 1431) compares the ECDSA result only with stored _cosigner, with no 1271 path; setCosigner (line 1437) is onlyOwner and the owner is a live account with no code."
  claims: "dbb45d44846af0e79354c8a1839a4c8ac5205f97161309fc6698b2653a8e1dcd"
related: []
---

## What happens

SpaceNFTRegistry checks an ECDSA signature in matchSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCosigner changes the signer.

## Evidence

- [matchSigner](https://etherscan.io/address/0x0ab296f1c69c33a0c36f6abba2427dc563a804fd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCosigner](https://etherscan.io/address/0x0ab296f1c69c33a0c36f6abba2427dc563a804fd#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

matchSigner (SpaceNFTRegistry.sol, line 1426) recovers a signer on line 1431 and tests it on line 1431 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCosigner (SpaceNFTRegistry.sol, line 1437) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
