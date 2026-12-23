---
id: naamdresolver-342ffae7-rotate-signer-before-migrating
format: 2
title: 'NaamdResolver: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x342ffae7681cac9641bb6f30ae0824ba9c4bf0ed'
  name: NaamdResolver
  code: verified
  code_url: https://etherscan.io/address/0x342ffae7681cac9641bb6f30ae0824ba9c4bf0ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e43cd9f3a5f41c9c8e520e93c057f2220b61b27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x342ffae7681cac9641bb6f30ae0824ba9c4bf0ed'
  file: src/NaamdResolver.sol
  line: 69
  has: if (!signers[recover(digest, sig)]) revert BadSigner();
  says: resolveWithProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x342ffae7681cac9641bb6f30ae0824ba9c4bf0ed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x342ffae7681cac9641bb6f30ae0824ba9c4bf0ed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x342ffae7681cac9641bb6f30ae0824ba9c4bf0ed'
  file: src/NaamdResolver.sol
  line: 51
  has: function setSigner
  says: setSigner changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 69 tests the ecrecover result against the signers mapping, no 1271 selector is in the code, and the owner (a Safe with code, can call) changes signers via setSigner at line 51."
  claims: "2b010cbdef2a640247c2f10eae80306973ab9a7541d278f53fef30907b8c0bf3"
related: []
---

## What happens

NaamdResolver checks an ECDSA signature in resolveWithProof and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes who may sign.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x342ffae7681cac9641bb6f30ae0824ba9c4bf0ed#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x342ffae7681cac9641bb6f30ae0824ba9c4bf0ed#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

resolveWithProof (src/NaamdResolver.sol, line 65) recovers a signer on line 69 and tests it on line 69 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/NaamdResolver.sol, line 51) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
