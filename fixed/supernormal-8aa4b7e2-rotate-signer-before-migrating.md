---
id: supernormal-8aa4b7e2-rotate-signer-before-migrating
format: 2
title: 'Supernormal: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale stage is Pause. If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  name: Supernormal
  code: verified
  code_url: https://etherscan.io/address/0x8aa4b7e2257b73882dfbb06fffceb09107362fdb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9e23c847198f696008dbbe5e198ffc2e19f20b48'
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
  source: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  file: contracts/project/supernormal/Supernormal.sol
  line: 142
  has: signer == _verifyPrivateSale(msg.sender, _limit, _kind, _signature),
  says: privateSaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  file: contracts/project/supernormal/Supernormal.sol
  line: 207
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  fn: signer()(address)
  is: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  says: The signer it keeps in storage is 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: stage-condition
  source: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  file: contracts/project/supernormal/Supernormal.sol
  line: 140
  has: 'require(stage == Stage.Private, "STAGE_NMATCH");'
  says: privateSaleMint needs the Private stage before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: stage-pause
  call: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  fn: stage()(uint8)
  is: '0'
  says: stage is 0 (Pause) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-setter
  source: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  file: contracts/project/supernormal/Supernormal.sol
  lines:
  - 203
  - 204
  has: 'function setStage(Stage _stage) external onlyOwner { stage = _stage;'
  says: The owner can set the stage
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  fn: owner()(address)
  is: '0x9e23c847198f696008dbbe5e198ffc2e19f20b48'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x9e23c847198f696008dbbe5e198ffc2e19f20b48'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x9e23c847198f696008dbbe5e198ffc2e19f20b48'
  min: 1
  says: The owner's transaction count at the block
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: privateSaleMint (Supernormal.sol:142) checks ECDSA.recover against stored signer, owner-only setSigner (line 207) replaces it; signer 0xf4c3\u202628d1 has no code at the block"
  claims: "74bc4cef874ea55778cc8dc46af5534ab2c1c7b480debc3a188ae4a4fba05813"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateSaleMint needs Private stage (Pause now, Supernormal.sol:140) then signer match (142); owner codeless can setStage and setSigner"
  claims: "27760a5b7a8814727b985ab77c90a872a04c7d3e26ff925c4fd3efeed9b25cd2"
related: []
---

## What happens

Supernormal's signed privateSaleMint is dormant: the sale stage is Pause. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSigner can replace the signer first.

## Evidence

- [privateSaleMint](https://etherscan.io/address/0x8aa4b7e2257b73882dfbb06fffceb09107362fdb#code) needs the Private stage before its ECDSA signature against the stored signer is accepted.
- [setStage](https://etherscan.io/address/0x8aa4b7e2257b73882dfbb06fffceb09107362fdb#code) reopens the path; only the owner can call it. setSigner replaces the signer.
- The stage is Pause; the owner is [0x9e23…0b48](https://etherscan.io/address/0x9e23c847198f696008dbbe5e198ffc2e19f20b48), an account without code.

## Reviewer notes

### Mechanism

privateSaleMint (contracts/project/supernormal/Supernormal.sol, line 134) recovers a signer on line 142 and tests it on line 142 against the signer it keeps in storage (signer() returns 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/project/supernormal/Supernormal.sol, line 207) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: stage is Pause and privateSaleMint (line 140) needs Private before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with setStage (line 203); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Pause stage and the owner's setStage that reopens it; migration notice and rating stand.
