---
id: contract-5690fe8c-rotate-signer-before-migrating
format: 2
title: Profile changes rest on the credential manager's operator keys
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5690fe8c34fe8804ec3a80b2e76c342142452c4d"
  name: "measurementprofileregistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5#code
  proxy_of: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  copies: 1
  family: "0x43942c65be332a03977d37f6302ab376740f3a0bb83ed02c3dfe3522f577653a"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct path once the signer's account takes code.
evidence_level: source
checks:
- id: eip712
  bytecode: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  has: "2b0c1a1e"
  says: the code dispatches its credentialManager getter, the credential layer the upgrade signatures read
  for: [notes]
- id: verify-loop
  source: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  file: GovernanceCore.sol
  lines: [721, 722]
  has: "authority.isMember(signer)) revert NotMember(signer); if (!signer.isValidSignatureNowCalldata"
  says: every scheduled signer must be an authority member and must answer the signature check
  for:
  - what
  - evidence-1
- id: committee-authority
  source: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  file: MeasurementProfileRegistry.sol
  lines: [348, 352]
  has: "isMember: _isCommitteeMember, threshold: credentialManager.committeeThreshold()"
  says: the schedule authority is the credential manager's operator committee and its threshold
  for:
  - what
- id: operator-read
  source: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  file: MeasurementProfileRegistry.sol
  lines: [360, 362]
  has: "return credentialManager.isOperator(account);"
  says: membership is read from the credential manager's operator set
  for:
  - what
- id: lib-calldata
  source: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  file: SignatureCheckerLib.sol
  lines: [80, 90]
  has: "isValidSignatureNowCalldata(address signer, bytes32 hash, bytes calldata signature)"
  says: the signature check is the Solady helper that forks on the signer's code
  for:
  - what
- id: lib-ecrecover-only-no-code
  source: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  file: SignatureCheckerLib.sol
  lines: [88, 92]
  has: "if iszero(extcodesize(signer))"
  says: ecrecover is used only when the signer has no code; with code the check goes to ERC-1271
  for:
  - what
  - justification
- id: direct-execute
  source: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  file: GovernanceCore.sol
  lines: [556, 564]
  has: "signers.length == 0 && signatures.length == 0"
  says: an execute with no council signatures is accepted once the upper delay has passed
  for:
  - justification
  - action
- id: manager-live
  call: "0x5690fe8c34fe8804ec3a80b2e76c342142452c4d"
  fn: credentialManager()(address)
  is: "0x1d5Fb20464Cb4265f78058BF9559E8d2e7cB0F77"
  says: the credential layer behind the committee is 0x1d5Fb204
  for:
  - what
  - evidence-2
- id: committee-threshold
  call: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  fn: committeeThreshold()(uint256)
  is: 2
  says: the operator committee's threshold is 2
  for:
  - what
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verify loop, the committee authority read from the credential manager (isOperator, threshold 2) and the extcodesize fork settle every claim"
  claims: "768f1309e8816908183180e37d3be8e309dff444660f01d863a3f0eddbb67d68"
related: []
---

## What happens

This profile registry schedules service profile lists on its governance core. Each schedule verifies every signer against the credential manager's operator committee, recovering with ecrecover only for a signer without code; an operator whose account takes code keeps signing only with ERC-1271 code.

## Evidence

- Every [signed profile list](https://etherscan.io/address/0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5#code) needs an operator committee member's signature, recovered with ecrecover only while the signer has no code.
- The [proxy](https://etherscan.io/address/0x5690fe8c34fe8804ec3a80b2e76c342142452c4d) points at the credential manager 0x1d5F…204, whose committee threshold is 2.

## Reviewer notes

### Mechanism

scheduleSetProfiles (MeasurementProfileRegistry.sol 120-137) passes _committee() (MeasurementProfileRegistry.sol 348-352: isMember _isCommitteeMember, threshold credentialManager.committeeThreshold()) into GovernanceCore.schedule; _scheduleSigned (GovernanceCore.sol 577-601) checks the deadline and nonce, then _verifySignatures (GovernanceCore.sol 701-725) requires strictly ascending unique signers, at least the threshold, each a member (line 721; credentialManager.isOperator, MeasurementProfileRegistry.sol 360-362), each passing isValidSignatureNowCalldata (line 722). SignatureCheckerLib.sol 80-90 recovers with ecrecover only while the signer has no code and otherwise calls ERC-1271 isValidSignature on it, reading a revert as invalid. executeSetProfiles applies after the lower delay, or without signatures after the upper one; the credential manager 0x1d5Fb204 (committeeThreshold 2) also serves the upgrade and veto paths. The committee's keys live in the credential manager; this registry stores none of them.

### Checks

- The implementation 0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5 is verified on Sourcify; every source check below quotes it. The calls were made on the proxy, the entry point users call.
- Ruled out: no owner or admin path that re-keys the committee; the rotation op is the council's own signed path, and the upgrade path's signatures are the credential manager's committee, checked the same way.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established from the verified source and calls at block 26,590,000 (credentialManager, committeeThreshold). parithosh:01a25b36-9d47 (Zhipu (GLM)).
