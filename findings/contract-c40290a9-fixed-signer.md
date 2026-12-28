---
id: contract-c40290a9-fixed-signer
format: 2
title: Signature validator stops accepting userOps if its fixed solver takes real code
status: candidate
severity: INFORMATIONAL
justification: 'The fixed solver signs for someone else''s operation and does not send it, so its wallet cannot vouch in the validation.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  code: bytecode
  code_url: https://etherscan.io/address/0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Keep the solver account free of real code, or deploy a new validator with a new solver, before the solver
  migrates.
evidence_level: bytecode
checks:
- id: authorized-solver
  call: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  fn: authorizedSolver()(address)
  is: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  says: authorizedSolver() returns 0xf70da978
  for:
  - action
  - evidence-1
  - justification
  - what
- id: solver-code
  code: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  is: empty
  says: the solver account has no code at the block
  for:
  - action
  - evidence-2
- id: solver-nonce
  nonce: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  min: 1
  says: the solver account is live
  for:
  - evidence-2
- id: dispatcher
  bytecode: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  has: 63d511b68214
  says: the dispatcher carries selector 0xd511b682
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  has: 60015afa15
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: constant
  bytecode: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  has: f70da97812cb96acdf810712aa562db8dfa3dbef
  says: the runtime code embeds solver 0xf70da978
  for:
  - evidence-1
  - justification
  - what
- id: no-owner
  selector: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  fn: owner()
  absent: true
  says: the validator has no owner function
  for:
  - evidence-1
- id: no-setter
  selector: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  fn: setSolver(address)
  absent: true
  says: the validator has no setSolver function
  for:
  - action
  - evidence-1
- id: no-upgrade
  selector: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  fn: upgradeTo(address)
  absent: true
  says: the validator has no upgradeTo function
  for:
  - evidence-1
  - upgradeable
- id: no-1271
  selector: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the validator has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  is: '0'
  says: the validator holds no ETH at the block
  for:
  - evidence-2
- id: signer-embedded
  bytecode: '0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050'
  has: f70da97812cb96acdf810712aa562db8dfa3dbef
  says: the signer key is written into the runtime code, so no storage write replaces it
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c40290a9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified signature-validator contract 0xc40290a9 (6,098 bytes, not a proxy). authorizedSolver()
    returns 0xf70da978 (EOA, nonce 5,045,845, no code) and the runtime code embeds that constant. The dispatcher
    carries selector 0xd511b682(uint256,bytes), the code calls ecrecover; no owner, setSolver, upgradeTo or ERC-1271
    selector exists. The validator holds 0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: no-vouch: a caller
    runs this validation in its userOp validation, where the solver is not the sender and its code cannot run first.
    Impact liveness: validation fails. Refuter r-c40290a9 agreed with no objection; no correction. Draft written
    by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm fixed solver 0xf70da978, selector 0xd511b682 with ecrecover, no owner/setter/upgrade/ERC-1271; PQ-17 no-vouch fits."
  claims: "d95df820383c501d22978ab558f67440ab150f63e43baa4027848f207298c051"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The fixed solver key signs for operations that others send, like a paymaster's verifier, so it is not the sender and has no turn to vouch: no-vouch stays."
  claims: "c245c21b862490bfaaf759c1562b15c666068df232ad0083346aae0cfc854b62"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solver 0xf70da978 is embedded in the runtime code (signer-embedded ok; authorizedSolver() unchanged with storage emptied), no owner or setter, so unfixed no-vouch stands."
  claims: "fb976b4ee1de700ed8e92b44ef2f11f56ef85a5c33e1c811feeafcc06cdcb5c8"
related: []
---

## What happens

This signature-validator contract accepts a validation only when ecrecover returns the fixed solver 0xf70da978, embedded in its code. The solver signs for operations that others send, so if it takes real code it cannot vouch during their validation, which then fails.

## Evidence

- [The validator](https://etherscan.io/address/0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050#code) returns solver 0xf70da978 from authorizedSolver() and calls ecrecover in selector 0xd511b682; no owner, setter, upgrade or ERC-1271 selector exists.
- [The contract](https://etherscan.io/address/0xc40290a9eb9bc8d34c3d5dcc4016960e4fb58050#code) holds no funds; its solver is a live EOA with no code.

## Reviewer notes

### Mechanism

The 6,098-byte validator has only view selectors: 0x071a035d, 0x2408b1bd (authorizedSolver), 0x2515980b, 0x7af4a61e, 0xd511b682(uint256,bytes) and 0xde6bad56(uint256). Its runtime code embeds 0xf70da97812cb96acdf810712aa562db8dfa3dbef and calls the ecrecover precompile; authorizedSolver() returns that address. No owner, setSigner, upgradeTo or ERC-1271 selector exists. The solver is an EOA with nonce 5,045,845 and no code; the contract holds 0 ETH. A caller runs this check while its own operation is validated. The solver signs for that operation and does not send it, like a paymaster's verifier, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector exists and the code calls ecrecover directly.
- Ruled out: A solver setter or upgrade: the constant is in the runtime code; no owner, setter or upgrade selector exists.
- Ruled out: A closed path: the validation selectors are present and the solver is a live EOA.
- Ruled out: Locked funds: the validator holds no ETH or priced tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: the holder of the operation sends the call and is not the solver whose key signs, so it stays no-vouch.
- 2026-12-27: sorted under the #5704 ruling (AGENTS.md 2026-12-23, ruling 1): the key is fixed in code and no direct call replaces it, so unfixed no-vouch stands.
