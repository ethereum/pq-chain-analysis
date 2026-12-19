---
id: honktoolsv1-ba64bd5b-rotate-signer-before-migrating
format: 2
title: 'HonkToolsV1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba64bd5b84c0b12cb7696afb5e80d7b34177b727'
  name: HonkToolsV1
  code: verified
  code_url: https://etherscan.io/address/0xba64bd5b84c0b12cb7696afb5e80d7b34177b727#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf4ec0e8905fa9d0187a5143152d8d2771de0a66'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeController before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xba64bd5b84c0b12cb7696afb5e80d7b34177b727'
  file: HonkToolsV1.sol
  line: 103
  has: address recovered = getRecoveredAddress(signature, prefixedHash);
  says: inscribeWithSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xba64bd5b84c0b12cb7696afb5e80d7b34177b727'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba64bd5b84c0b12cb7696afb5e80d7b34177b727'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xba64bd5b84c0b12cb7696afb5e80d7b34177b727'
  file: HonkToolsV1.sol
  line: 105
  has: require(recovered == controller, "Signature Message is invalid");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xba64bd5b84c0b12cb7696afb5e80d7b34177b727'
  file: HonkToolsV1.sol
  line: 75
  has: function changeController
  says: changeController changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xba64bd5b84c0b12cb7696afb5e80d7b34177b727'
  fn: controller()(address)
  is: '0xf854d331f5137639e82f210f34df83916d2388db'
  says: The signer it keeps in storage is 0xf854d331f5137639e82f210f34df83916d2388db at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf854d331f5137639e82f210f34df83916d2388db'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: inscribeWithSignature accepts only the stored controller via ecrecover (HonkToolsV1.sol:103,105), no 1271; controller 0xf854\u2026 has no code; owner-only changeController (:75) rotates it."
  claims: "fadd4030ae632f0328967cb889da070a262cdefe5adbbc03dfc4fd9e683b7234"
related: []
---

## What happens

HonkToolsV1 accepts a call to inscribeWithSignature only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeController changes the signer.

## Evidence

- [inscribeWithSignature](https://etherscan.io/address/0xba64bd5b84c0b12cb7696afb5e80d7b34177b727#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeController](https://etherscan.io/address/0xba64bd5b84c0b12cb7696afb5e80d7b34177b727#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf854…88db](https://etherscan.io/address/0xf854d331f5137639e82f210f34df83916d2388db), an account without code.

## Reviewer notes

### Mechanism

inscribeWithSignature (HonkToolsV1.sol, line 93) recovers a signer on line 103 and tests it on line 105 against the signer it keeps in storage (controller() returns 0xf854d331f5137639e82f210f34df83916d2388db). Neither isValidSignature selector is in the code, so that account is never asked. changeController (HonkToolsV1.sol, line 75) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
