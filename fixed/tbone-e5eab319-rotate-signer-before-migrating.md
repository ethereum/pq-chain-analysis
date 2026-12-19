---
id: tbone-e5eab319-rotate-signer-before-migrating
format: 2
title: 'TBone: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Phase one is closed. If the owner opens it, a signer with real code breaks signed phase-one claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  name: TBone
  code: verified
  code_url: https://etherscan.io/address/0xe5eab319adfd1c24019eee5921dee61eeb0191a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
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
  source: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  file: contracts/TBone.sol
  line: 90
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  file: contracts/TBone.sol
  line: 85
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  file: 'contracts/TBone.sol'
  line: 39
  has: 'require(phaseOneOpen, "Phase 1 not active");'
  says: 'claimTbonePhaseOne, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  fn: 'phaseOneOpen()(bool)'
  is: false
  says: 'At the block phaseOneOpen() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  file: 'contracts/TBone.sol'
  lines:
  - 47
  - 48
  has: 'function togglePhaseOne() external onlyOwner {'
  says: 'The owner can open it with togglePhaseOne'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe5eab319adfd1c24019eee5921dee61eeb0191a0'
  fn: 'owner()(address)'
  is: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAuthorized (TBone.sol:90) compares ECDSA.recover with the stored signer, neither isValidSignature selector is in the code, and the live owner can still call setSigner (line 85)."
  claims: "a7619a8b000287d44fa950e0f1807500d5fbb0836aed1131b4c836b4eddf4583"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: claimTbonePhaseOne, the signed entry, reverts unless this guard holds; At the block phaseOneOpen() is false, so the guard fails; The owner can open it with togglePhaseOne; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "972471e944d049c3127ac52be819f78508d8fd99af1c3167efbed85921793a98"
related: []
---

## What happens

TBone checks the signer's ECDSA signature for signed phase-one claims, but phase one is closed. The owner can open it; then a signer that takes real code breaks signed phase-one claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xe5eab319adfd1c24019eee5921dee61eeb0191a0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and togglePhaseOne](https://etherscan.io/address/0xe5eab319adfd1c24019eee5921dee61eeb0191a0#code) change the signer and open phase one, which is closed; only the owner can call them.

## Reviewer notes

### Mechanism

isAuthorized (contracts/TBone.sol, line 89) recovers a signer on line 90 and tests it on line 90 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/TBone.sol, line 85) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phaseOneOpen() is false, so claimTbonePhaseOne, the signed entry, reverts at line 39. The owner, an account without code that has sent transactions, can open it with togglePhaseOne (line 47); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
