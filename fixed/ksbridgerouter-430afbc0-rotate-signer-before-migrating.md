---
id: ksbridgerouter-430afbc0-rotate-signer-before-migrating
format: 2
title: 'KSBridgeRouter: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x430afbc085bca263385b3864fac2454f4fd4af33'
  name: KSBridgeRouter
  code: verified
  code_url: https://etherscan.io/address/0x430afbc085bca263385b3864fac2454f4fd4af33#code
  copies: 1
  admin: '0xbe2f0354d970265bfc36d383af77f72736b81b54'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x430afbc085bca263385b3864fac2454f4fd4af33'
  file: src/KSBridgeRouter.sol
  line: 154
  has: _checkRole(SIGNER_ROLE, ECDSA.recover(hash, signature));
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x430afbc085bca263385b3864fac2454f4fd4af33'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x430afbc085bca263385b3864fac2454f4fd4af33'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x430afbc085bca263385b3864fac2454f4fd4af33'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: KSBridgeRouter.sol:154 checks the ECDSA-recovered signer against SIGNER_ROLE; no 1271 selector; live delegated admin 0xbe2f\u2026 can grantRole a replacement signer"
  claims: "5e6615fecbcac7f4abac4a6d61c619ae38d3f9a45d33e7dc926e3551c979fe3b"
related: []
---

## What happens

KSBridgeRouter checks an ECDSA signature in _verifySignature and accepts only a holder of its signing role. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. grantRole changes who may sign.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x430afbc085bca263385b3864fac2454f4fd4af33#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x430afbc085bca263385b3864fac2454f4fd4af33#code) changes who may sign.

## Reviewer notes

### Mechanism

_verifySignature (src/KSBridgeRouter.sol, line 149) recovers a signer on line 154 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: confirmed directly against the node that the mechanical pass's "refused" result was caused by an incorrect `role` argument placeholder (0x00 reverts with a custom error), not by the setter lacking a gate; calling grantRole(keccak("SIGNER_ROLE"), ...) from the admin this card names (0xbe2f0354, which holds DEFAULT_ADMIN_ROLE) succeeds cleanly. Holds.
