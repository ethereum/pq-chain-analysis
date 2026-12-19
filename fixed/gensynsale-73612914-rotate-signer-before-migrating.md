---
id: gensynsale-73612914-rotate-signer-before-migrating
format: 2
title: 'GensynSale: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is Done. If an admin reopens it, a signer with real code breaks the bid paths; the key can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  name: GensynSale
  code: verified
  code_url: https://etherscan.io/address/0x73612914c81a9c072333ea9ea71a9b26a5b9a707#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  file: src/GensynSale.sol
  line: 647
  has: address recoveredSigner = PurchasePermitV2Lib.recoverSigner(permit, signature);
  says: _validatePurchasePermit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  file: src/GensynSale.sol
  line: 648
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for: [action, evidence-3, notes]
- id: shut-stage-guard
  source: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  file: src/GensynSale.sol
  line: 502
  has: 'onlyStage(Stage.Auction)'
  says: replaceBidWithPermit (line 495) runs only in the Auction stage
  for: [what, evidence-1, justification, notes]
- id: shut-stage-guard-2
  source: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  file: src/GensynSale.sol
  line: 546
  has: 'onlyStage(Stage.Auction)'
  says: replaceBidWithApproval (line 539) runs only in the Auction stage
  for: [what, evidence-1, justification, notes]
- id: shut-stage
  call: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  fn: 'stage()(uint8)'
  is: 5
  says: the sale's stage is 5 at the block
  for: [what, evidence-3, justification, notes]
- id: stage-enum
  source: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  file: src/GensynSale.sol
  lines: [226, 233]
  has: 'Done'
  says: stage 5 of the Stage enum is Done
  for: [what, evidence-3, justification, notes]
- id: shut-paused
  call: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  fn: 'paused()(bool)'
  is: false
  says: the contract is not paused at the block
  for: [notes]
- id: reopen-setter
  source: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  file: src/GensynSale.sol
  line: 947
  has: 'function unsafeSetStage(Stage newStage) external onlyRole(DEFAULT_ADMIN_ROLE) {'
  says: a DEFAULT_ADMIN_ROLE holder can move the sale's stage with unsafeSetStage
  for: [what, evidence-2, justification, notes]
- id: reopen-admin-role
  call: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0xd677dccd1e117fd9f1f247fa2b8f94420af970d0']
  is: true
  says: the DEFAULT_ADMIN_ROLE holder is 0xd677dccd1e117fd9f1f247fa2b8f94420af970d0 at the block
  for: [what, evidence-2, evidence-3, notes]
- id: admin-code
  code: '0xd677dccd1e117fd9f1f247fa2b8f94420af970d0'
  is: contract
  says: the admin is a contract that can call unsafeSetStage
  for: [what, evidence-3, notes]
- id: signer-role
  call: '0x73612914c81a9c072333ea9ea71a9b26a5b9a707'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386', '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c']
  is: true
  says: the signing role's holder at the block is 0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c
  for: [what, evidence-3, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim maps to a passing check; shut-stage with stage-enum settles the Done-stage revert and reopen-admin-role with admin-code settles who can reopen the paths."
  claims: "4a1bcaf7a36815299b2cd479526c3f04ecdda0238b44c74677032799f2349520"
related: []
---

## What happens

GensynSale's two bid paths run only in the Auction stage, and the sale is Done at the block: both reverts. If an admin moves the sale back with unsafeSetStage, the paths check the permit signature against a role holder, and fail if that signer takes real code; grantRole replaces the key.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0x73612914c81a9c072333ea9ea71a9b26a5b9a707#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x73612914c81a9c072333ea9ea71a9b26a5b9a707#code) changes who may sign; an admin can also move the sale's stage back with unsafeSetStage.
- The sale's stage is Done (5) at the block, so both bid paths revert; the signing role sits with [0x9a19…e24c](https://etherscan.io/address/0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c) and the admin role with [0xd677…70d0](https://etherscan.io/address/0xd677dccd1e117fd9f1f247fa2b8f94420af970d0), a Safe contract.

## Reviewer notes

### Mechanism

_validatePurchasePermit (src/GensynSale.sol, line 634) recovers a signer on line 647 and tests it on line 648 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the sale's stage is Done (5) at the block (stage() reads it; the enum is at lines 226-233), so replaceBidWithPermit (line 495) and replaceBidWithApproval (line 539) revert on onlyStage(Stage.Auction) before any signature is read. The contract is not paused. A DEFAULT_ADMIN_ROLE holder, the Safe 0xd677…70d0, can move the stage back with unsafeSetStage (line 947); the signing role sits with 0x9a19…e24c, an account without code that has never sent a transaction (presumed live); grantRole can replace it. The path is not closed for good.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2025-12-21, recovering 0x9a19…e24c; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sale's Done stage and how an admin reopens the bid paths; migration notice and rating stand.
