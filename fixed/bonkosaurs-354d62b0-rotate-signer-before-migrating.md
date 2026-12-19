---
id: bonkosaurs-354d62b0-rotate-signer-before-migrating
format: 2
title: 'Bonkosaurs: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both signed mint phases are disabled. If the operator enables one, a signer with real code breaks it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  name: Bonkosaurs
  code: verified
  code_url: https://etherscan.io/address/0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a722323883a91d401f4093827b23bc9c97654c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  file: contracts/Bonkosaurs.sol
  line: 213
  has: if (!hasRole(SIGNER_ROLE, msgHash.recover(sig))) revert EP__InvalidSignature();
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: phase-gate
  source: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  file: contracts/Bonkosaurs.sol
  line: 183
  has: if (!cfg.enabled) revert EP__PhaseNotActive();
  says: A signed mint reverts before the signature check while its phase is disabled
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: gtd-phase-call
  source: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  file: contracts/Bonkosaurs.sol
  lines: [143, 145]
  has: _validatePhase(PHASE_GTD, quantity);
  says: mintGTD checks its phase before it checks the signature
  for:
  - evidence-1
  - notes
- id: fcfs-phase-call
  source: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  file: contracts/Bonkosaurs.sol
  lines: [153, 155]
  has: _validatePhase(PHASE_FCFS, quantity);
  says: mintFCFS checks its phase before it checks the signature
  for:
  - evidence-1
  - notes
- id: gtd-disabled
  call: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  fn: getPhaseConfig(uint8)(uint96,uint40,uint40,uint16,uint16,bool)
  args:
  - 0
  is: [1100000000000000, 0, 0, 3, 0, false]
  says: The GTD phase is disabled at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: fcfs-disabled
  call: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  fn: getPhaseConfig(uint8)(uint96,uint40,uint40,uint16,uint16,bool)
  args:
  - 1
  is: [1100000000000000, 0, 0, 3, 0, false]
  says: The FCFS phase is disabled at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-setter
  source: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  file: contracts/Bonkosaurs.sol
  line: 133
  has: function setPhaseEnabled(uint8 phase, bool enabled) external onlyRole(OPERATOR_ROLE) {
  says: A holder of the operator role can enable a phase again
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: operator-role
  call: '0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x6a722323883a91d401f4093827b23bc9c97654c5'
  is: true
  says: The admin holds the operator role at the block
  for:
  - what
  - evidence-3
  - notes
- id: admin-code
  code: '0x6a722323883a91d401f4093827b23bc9c97654c5'
  is: empty
  says: The admin is an account without code
  for:
  - evidence-3
  - notes
- id: admin-live
  nonce: '0x6a722323883a91d401f4093827b23bc9c97654c5'
  is: 52
  says: The admin has sent 52 transactions, so it can act
  for:
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both phases disabled (getPhaseConfig), live EOA operator can re-enable via setPhaseEnabled (line 133); line 213 checks SIGNER_ROLE with ECDSA, no 1271; grantRole rotates"
  claims: "f336d6a607b2807a3789a377808fad842249ae6b388d4025b1d512ec608956ba"
related: []
---

## What happens

Bonkosaurs checks an ECDSA signature on its GTD and FCFS mints against holders of its signing role, but both phases are disabled. The operator can enable them; then a signer with real code breaks them. EIP-7702 delegations still work. grantRole changes who may sign.

## Evidence

- [mintGTD and mintFCFS](https://etherscan.io/address/0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3#code) revert while their phase is disabled, then recover the signature with ECDSA and accept only a holder of the signing role.
- [setPhaseEnabled](https://etherscan.io/address/0x354d62b0777dd4dcc7363807c6e92cb3e3d9caf3#code) enables a phase again; only the operator role can call it. grantRole changes who may sign.
- Both phases are disabled at the block. The operator is [0x6a72…54c5](https://etherscan.io/address/0x6a722323883a91d401f4093827b23bc9c97654c5), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

_validateSignature (contracts/Bonkosaurs.sol, line 210) recovers a signer on line 213 and tests it on line 213 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getPhaseConfig(0) and (1) both read enabled=false, so _validatePhase (contracts/Bonkosaurs.sol:183) reverts mintGTD and mintFCFS before the signature check. The admin 0x6a722323883a91d401f4093827b23bc9c97654c5, an account without code with nonce 52, holds OPERATOR_ROLE and can call setPhaseEnabled (line 133) or configurePhase. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states both signed phases are disabled and the operator can enable them; migration notice and rating stand.
