---
id: registry-bf2326fa-risk-council-signatures
format: 2
title: Tplus registry schedules risk changes on two of four ECDSA council keys
status: confirmed
severity: MEDIUM
justification: 'A forged risk-council quorum rewrites the settings settlement reads, and the council must upgrade to fix it.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbf2326fa24f044725d115fe795facaea9ae78756"
  name: "Registry"
  project: tplus
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf2326fa24f044725d115fe795facaea9ae78756#code
  proxy_of: "0x0891017c65cb773daa6afd60c0e0b5375a001b09"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the risk council to post-quantum contract signers, which the council check asks through ERC-1271.
evidence_level: source
checks:
- id: verify
  source: '0x0891017c65cb773daa6afd60c0e0b5375a001b09'
  file: src/governance/GovernanceCore.sol
  line: 722
  has: if (!signer.isValidSignatureNowCalldata(digest, signatures[signerIndex])) {
  says: each member's signature is checked with Solady's SignatureCheckerLib
  for:
  - what
  - evidence-1
- id: ecdsa-no-code
  source: '0x0891017c65cb773daa6afd60c0e0b5375a001b09'
  file: SignatureCheckerLib.sol
  line: 90
  has: if iszero(extcodesize(signer)) {
  says: a member without code is checked with ECDSA, one with code through ERC-1271
  for:
  - evidence-1
  - action
  - justification

  - justification
- id: schedule
  source: '0x0891017c65cb773daa6afd60c0e0b5375a001b09'
  file: src/Registry.sol
  lines:
  - 765
  - 769
  has: return riskCouncilGovernance.schedule(
  says: the risk council schedules every operation
  for:
  - what
- id: unsigned-exec
  source: '0x0891017c65cb773daa6afd60c0e0b5375a001b09'
  file: src/governance/GovernanceCore.sol
  lines:
  - 559
  - 560
  has: if (block.timestamp < op.upperEtaSeconds) revert NotReady(op.upperEtaSeconds);
  says: anyone executes a scheduled operation once its upper delay passes
  for:
  - what
  - evidence-3
- id: veto
  source: '0x0891017c65cb773daa6afd60c0e0b5375a001b09'
  file: src/Registry.sol
  lines:
  - 875
  - 877
  has: riskCouncilGovernance.veto(
  says: the security council can veto a pending operation
  for:
  - what
  - evidence-3
- id: council-op
  source: '0x0891017c65cb773daa6afd60c0e0b5375a001b09'
  file: src/Registry.sol
  lines:
  - 936
  - 939
  has: if (applyChange) _setRiskCouncil(members, threshold);
  says: the council itself can be replaced through a scheduled operation
  for:
  - action
  - notes
- id: council
  call: '0xbf2326fa24f044725d115fe795facaea9ae78756'
  fn: getRiskCouncil()(address[],uint256)
  is:
  - - '0x569f75fd60920867f27b6a61d77f3dd83ea1babe'
    - '0x5a036ff893f9937623a36aa9cd902af4625fe83a'
    - '0x6d6481b2aabccf07f8e4419379ce260499a31b40'
    - '0x3f87820e0edfe03902ea87574fd4c613037604e3'
  - 2
  says: four council members, two signatures needed
  for:
  - what
  - evidence-2
  - justification

  - justification
- id: member1-code
  code: '0x569f75fd60920867f27b6a61d77f3dd83ea1babe'
  is: empty
  says: 'this member has no code: it signs with ECDSA'
  for:
  - evidence-2
- id: member2-code
  code: '0x5a036ff893f9937623a36aa9cd902af4625fe83a'
  is: empty
  says: 'this member has no code: it signs with ECDSA'
  for:
  - evidence-2
- id: member3-code
  code: '0x6d6481b2aabccf07f8e4419379ce260499a31b40'
  is: empty
  says: 'this member has no code: it signs with ECDSA'
  for:
  - evidence-2
- id: member4-code
  code: '0x3f87820e0edfe03902ea87574fd4c613037604e3'
  is: empty
  says: 'this member has no code: it signs with ECDSA'
  for:
  - evidence-2
- id: delays
  logs: '0xbf2326fa24f044725d115fe795facaea9ae78756'
  topic: '0x7c29637c95bbfdc33c77da9accd2a65ce1ebf0717fc05e89d04489681bae1d0f'
  from: 26574539
  count: 10
  has: fd20
  says: ten delay changes, the longest wait 64,800 seconds
  for:
  - evidence-3
  - what
- id: manager
  call: '0xbf2326fa24f044725d115fe795facaea9ae78756'
  fn: credentialManager()(address)
  is: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  says: the credential manager that names the security council
  for:
  - notes
- id: sc-threshold
  call: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  fn: securityCouncilThreshold()(uint256)
  is: 3
  says: three security council signatures veto
  for:
  - notes
- id: sc-overlap
  call: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  fn: isSecurityCouncil(address)(bool)
  args:
  - '0x569f75fd60920867f27b6a61d77f3dd83ea1babe'
  is: true
  says: a risk council member also sits on the security council
  for:
  - notes
- id: sc-overlap2
  call: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  fn: isSecurityCouncil(address)(bool)
  args:
  - '0x5a036ff893f9937623a36aa9cd902af4625fe83a'
  is: true
  says: a second risk council member also sits on the security council
  for:
  - notes
- id: team
  source: '0x0891017c65cb773daa6afd60c0e0b5375a001b09'
  file: src/governance/GovernanceCore.sol
  line: 24
  has: 'keccak256("TplusGovernanceCore")'
  says: the registry's verified governance code is named TplusGovernanceCore
  for:
  - project
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getRiskCouncil answers four members and a threshold of 2, and SignatureCheckerLib.sol:90 recovers with ECDSA for a member without code; all four have none."
  claims: "2e0cf4b8da2f26b7912d166e6bda520cf4f0878917278faea2f6235befb60678"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GovernanceCore.sol:722 checks each member via SignatureCheckerLib (ECDSA when no code, line 90); getRiskCouncil returns 4 members with no code, threshold 2; no pause guard exists in source."
  claims: "38c09310fe674b30007e7fbef8459aa4e6ea36be668b8ffc183e3e261c0d3d72"
related: []
---

## What happens

This Tplus registry holds the asset, oracle and risk settings its settlement relies on. Two of four risk council keys, all ECDSA, schedule any change; anyone can execute it after six to eighteen hours unless the security council vetoes. A quantum attacker with two keys can schedule changes.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0x0891017c65cb773daa6afd60c0e0b5375a001b09#code) checks each council member with Solady's checker, which uses ECDSA for a member without code.
- [getRiskCouncil](https://etherscan.io/address/0xbf2326fa24f044725d115fe795facaea9ae78756#readProxyContract) lists four members, none with code, and a threshold of two.
- [DelayBoundsChanged](https://etherscan.io/address/0xbf2326fa24f044725d115fe795facaea9ae78756#events) set the wait before anyone may execute at 6 to 18 hours; the security council can veto until then.

## Reviewer notes

### Mechanism

scheduleOperation (Registry.sol, lines 757 to 775) validates the params and calls GovernanceCore.schedule with the risk council as authority; _verifySignatures (GovernanceCore.sol, lines 701 to 726) needs threshold members, sorted, each passing Solady isValidSignatureNowCalldata, which recovers with ecrecover when the member has no code and asks ERC-1271 otherwise. executeOperation without council signatures succeeds after the op type's upper delay (line 560); with security council signatures, after the lower delay, which is 0. vetoOperation needs the security council's threshold of signatures, checked the same way. The delays at this block: 21,600 to 64,800 seconds by op type, set by the ten DelayBoundsChanged events from block 26,574,539. The risk council can replace itself (OP_RISK_COUNCIL) and schedule delay changes. Op types cover risk parameters, new assets and listings, admission caps, oracle configs, redemption delays and representation configs. Two of the four risk council members also sit on the security council, whose members sign the same way.

### Checks

- eth_getCode at block 26,590,000: 61 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x0891017c65cb773daa6afd60c0e0b5375a001b09
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x0891017c65cb773daa6afd60c0e0b5375a001b09 can upgrade: _authorizeUpgrade in TPlusUUPSUpgradeable does not always revert
- Sourcify/Blockscout for 0xbf2326fa24f044725d115fe795facaea9ae78756: not verified
- Sourcify/Blockscout for 0x0891017c65cb773daa6afd60c0e0b5375a001b09: verified, name Registry
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out under EIP-8151: a member with code is asked through ERC-1271, so moving to code does not break the council.
- The registry holds 0 ETH at the block, and a search of its verified source finds no payable function and no code that sends ETH or tokens out, so it is a settings registry, not an exit for funds. Token balances were not read.

- The veto is the security council's, three signatures of it, and two of the four risk-council members also sit on it with no code, so that veto is ECDSA too.
- Whether the council watches every six-to-eighteen-hour window is an operational fact, not one this chain records; it does not change the rating, which follows the fix (an upgrade the same governance must sign).
- What a forged risk change takes or locks is downstream: the op types cover risk parameters, assets, admissions, oracle configs and redemption delays, and the contracts that read them are not named by this address; the registry itself sends no funds.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
