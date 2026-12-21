---
id: aixmigration-49c0e370-rotate-signer-before-migrating
format: 2
title: 'AIXMigration: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Migration is off. If the owner turns it on, a quests verifier with real code breaks migrations.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  name: AIXMigration
  code: verified
  code_url: https://etherscan.io/address/0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd8f9956cdf89252a569dc5c663049ac2537c92c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setQuestsVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  file: contracts/AIXMigration.sol
  line: 145
  has: return messageHash.recover(signature) == questsVerifier;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  file: contracts/AIXMigration.sol
  line: 94
  has: function setQuestsVerifier
  says: setQuestsVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  fn: questsVerifier()(address)
  is: '0xd8f9956cdf89252a569dc5c663049ac2537c92c6'
  says: The signer it keeps in storage is 0xd8f9956cdf89252a569dc5c663049ac2537c92c6 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd8f9956cdf89252a569dc5c663049ac2537c92c6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: active-condition
  source: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  file: 'contracts/AIXMigration.sol'
  line: 106
  has: 'require(active, "Migration is not active");'
  says: migrate, the only state-changing caller of verifySignature, runs only while migration is active
  for:
  - what
  - justification
  - notes
- id: active-flag
  call: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  fn: 'active()(bool)'
  is: false
  says: Migration is off at the block, so signed migrations revert
  for:
  - what
  - evidence-2
  - notes
- id: active-setter
  source: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  file: 'contracts/AIXMigration.sol'
  lines:
  - 79
  - 80
  has: 'function setActive(bool _active) external onlyOwner {'
  says: The owner can turn migration on
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e'
  fn: 'owner()(address)'
  is: '0xd8f9956cdf89252a569dc5c663049ac2537c92c6'
  says: The owner is an account without code that can turn it on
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 145 recovers with ECDSA and compares only with stored questsVerifier, an account with no code; no 1271 selector; the owner can replace it with setQuestsVerifier (line 94), and the owner is live."
  claims: "4dd0d1cf8afa8a2052ebda05cafda3453cb8f30fbfc90b4a9ab92fc083f01afa"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature recovers with ECDSA against questsVerifier; its only state-changing caller migrate requires active (line 106), which is false; the owner can turn it on with setActive (line 79). Every claim is backed."
  claims: "b2096456ac18d0d36198e651829e6fb474f4f1449a1ed1fb7954715a16d0e757"
related: []
---

## What happens

AIXMigration checks the quests verifier's ECDSA signature in migrate, but migration is off. The owner can turn it on; then a verifier that takes real code breaks migrations. EIP-7702 delegations still work. The verifier can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setQuestsVerifier and setActive](https://etherscan.io/address/0x49c0e37074cf6385cd0be2e8f92e4dc340147f2e#code) change the signer and turn migration on, which is off; only the owner can call them.
- The signer at the block is [0xd8f9…92c6](https://etherscan.io/address/0xd8f9956cdf89252a569dc5c663049ac2537c92c6), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/AIXMigration.sol, line 143) recovers a signer on line 145 and tests it on line 145 against the signer it keeps in storage (questsVerifier() returns 0xd8f9956cdf89252a569dc5c663049ac2537c92c6). Neither isValidSignature selector is in the code, so that account is never asked. setQuestsVerifier (contracts/AIXMigration.sol, line 94) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: active() is false, so migrate, the only caller of verifySignature (line 115), reverts at line 106; verifySignature is also a public view that moves nothing. The owner, an account without code that has sent transactions, can turn it on with setActive (line 79); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
