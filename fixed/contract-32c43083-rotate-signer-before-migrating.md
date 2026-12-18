---
id: contract-32c43083-rotate-signer-before-migrating
format: 2
title: Market operations rest on one stored risk-council key
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x32c4308306c508b3f403140f766dfe075e80c3de"
  name: "registry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3#code
  proxy_of: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
  copies: 1
  family: "0x0d865d907e317b3aee48e64c98febd722679273b63813c0a9c3d646802352646"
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
- id: selector
  bytecode: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
  has: "2b0c1a1e"
  says: the code dispatches its credentialManager getter, the credential layer the upgrade signatures read
  for: [notes]
- id: verify-loop
  source: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
  file: GovernanceCore.sol
  lines: [721, 722]
  has: "authority.isMember(signer)) revert NotMember(signer); if (!signer.isValidSignatureNowCalldata"
  says: every scheduled signer must be an authority member and must answer the signature check
  for:
  - what
  - evidence-1
- id: lib-calldata
  source: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
  file: SignatureCheckerLib.sol
  lines: [80, 90]
  has: "isValidSignatureNowCalldata(address signer, bytes32 hash, bytes calldata signature)"
  says: the signature check is the Solady helper that forks on the signer's code
  for:
  - what
- id: lib-ecrecover-only-no-code
  source: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
  file: SignatureCheckerLib.sol
  lines: [88, 92]
  has: "if iszero(extcodesize(signer))"
  says: ecrecover is used only when the signer has no code; with code the check goes to ERC-1271
  for:
  - what
  - justification
- id: direct-execute
  source: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
  file: GovernanceCore.sol
  lines: [556, 564]
  has: "signers.length == 0 && signatures.length == 0"
  says: an execute with no council signatures is accepted once the upper delay has passed
  for:
  - justification
  - action
  - action
- id: stored-membership
  source: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
  file: Registry.sol
  lines: [1001, 1005]
  has: "isMember: _isRiskCouncilMember, threshold: riskCouncilThreshold"
  says: the schedule authority is the stored risk council membership and threshold
  for:
  - what
- id: council-live
  call: "0x32c4308306c508b3f403140f766dfe075e80c3de"
  fn: getRiskCouncil()(address[],uint256)
  is:
  - - "0xde2AE72a89008aCf0f0919D0df40bb080Af64B5f"
  - 1
  says: one stored council member, 0xde2A…4B5f, with threshold 1
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: the verify loop (GovernanceCore.sol 721-722), the Solady fork on extcodesize (SignatureCheckerLib.sol 80-90) and the live getRiskCouncil call settle every claim"
  claims: "5368913409a9b2817cddf443d9e26f115884322b0fa1179da7e7fafebe9751f5"
related: []
---

## What happens

This registry schedules listings, oracle configs and redemption changes on its governance core. Every schedule checks each signer against the stored risk council and recovers with ecrecover only for signers without code; a member whose account takes code keeps signing only via ERC-1271.

## Evidence

- Every [signed schedule](https://etherscan.io/address/0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3#code) needs an authority member's signature, recovered with ecrecover only while the signer has no code.
- The [proxy](https://etherscan.io/address/0x32c4308306c508b3f403140f766dfe075e80c3de) returns one council member, 0xde2A…4B5f, with threshold 1.

## Reviewer notes

### Mechanism

scheduleOperation (Registry.sol 757) passes _riskCouncil() (Registry.sol 1001-1005: isMember _isRiskCouncilMember, threshold riskCouncilThreshold) into GovernanceCore.schedule; _scheduleSigned (GovernanceCore.sol 577-601) checks the deadline and nonce, then _verifySignatures (GovernanceCore.sol 701-725) requires strictly ascending unique signers, at least the threshold, each a member (line 721; riskCouncilMembership[account], Registry.sol 1020-1022), each passing isValidSignatureNowCalldata (line 722). SignatureCheckerLib.sol 80-90 recovers with ecrecover only while the signer has no code and otherwise calls ERC-1271 isValidSignature on it, reading a revert as invalid. executeOperation (Registry.sol 789-802) applies after the lower delay, or without signatures after the upper one; the credential manager 0x5108FcBd (committeeThreshold 2) serves the upgrade and veto paths. The council re-keys itself through the OP_RISK_COUNCIL rotation op, applied by _setRiskCouncil (Registry.sol 973-987); no owner path was found.

### Checks

- The implementation 0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3 is verified on Sourcify; every source check below quotes it. The calls were made on the proxy, the entry point users call.
- Ruled out: no owner or admin path that re-keys the risk council; the rotation op is the council's own signed path, and the upgrade path's signatures are the credential manager's committee, checked the same way.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established from the verified source and calls at block 26,590,000 (getRiskCouncil, credentialManager). parithosh:01a25b36-9d47 (Zhipu (GLM)).
