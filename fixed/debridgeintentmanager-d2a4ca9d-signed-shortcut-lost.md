---
id: debridgeintentmanager-d2a4ca9d-signed-shortcut-lost
format: 2
title: deBridge intent owners with real code lose signed intents, keep submitting
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: an intent owner can submit its intents and delegations on chain.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2a4ca9da7b84c16b888df340d96a5a92aa44f07'
  name: DeBridgeIntentManager
  code: verified
  code_url: https://etherscan.io/address/0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59#code
  proxy_of: '0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb54cd1e74f232c6de444464c81f81d13e6978816'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have intent owners who move their accounts to real code submit intents and delegations on chain instead
  of signing them.
evidence_level: source
checks:
- id: signed
  source: '0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59'
  file: contracts/libraries/SigConstraintsProcessor.sol
  has: if (signer != _intentOwner) revert InvalidIntentOwnerSig();
  says: a signed intent must recover to the owner
  lines:
  - 89
  - 96
  for:
  - evidence-1
  - what
- id: subint
  source: '0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59'
  file: contracts/libraries/IntentSubmissionManager.sol
  has: _submittedIntents[msg.sender][intentId] = true;
  says: an owner submits its intent on chain
  lines:
  - 35
  - 38
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delsig
  source: '0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59'
  file: contracts/libraries/IntentDelegationSubmissionLib.sol
  has: if (signer != _intentOwner)
  says: signed delegations must recover to the owner
  lines:
  - 48
  - 51
  for:
  - what
- id: subdel
  source: '0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59'
  file: contracts/libraries/IntentDelegationManager.sol
  has: msg.sender,
  says: the owner submits delegations directly
  lines:
  - 79
  - 83
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d2a4ca9d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: deBridge intent owners with real code lose signed intents, keep submitting. deBridge''s intent manager
    fills an intent the owner signed with ECDSA, or one it submitted on chain; delegations work the same way. An
    owner whose account takes real code loses the signed paths and keeps the on-chain ones; an EIP-7702 delegation
    keeps both. Have intent owners who move their accounts to real code submit intents and delegations on chain
    instead INFORMATIONAL PQ-19 (confirmed), moved from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

deBridge's intent manager fills an intent the owner signed with ECDSA, or one it submitted on chain; delegations work the same way. An owner whose account takes real code loses the signed paths and keeps the on-chain ones; an EIP-7702 delegation keeps both.

## Evidence

- [The intent manager](https://etherscan.io/address/0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59#code) needs a signature recovering to the owner, or the owner's on-chain submitIntent.

## Reviewer notes

### Mechanism

_startFillingIntent (DeBridgeIntentManager.sol lines 272-345) calls _processSigConstraintsEnvelope (SigConstraintsProcessor.sol lines 73-113): in SignedIntent mode it recovers the intent id with ECDSA and requires the owner; in SubmittedIntent mode it needs no signature and requires the intent to have been submitted on chain by the owner (submitIntent, IntentSubmissionManager.sol lines 35-40). Delegations are submitted by the owner directly (submitDelegations) or by signature (IntentDelegationSubmissionLib.sol lines 31-54).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: both recoveries use ECDSA.recover only (SigConstraintsProcessor.sol line 89, IntentDelegationSubmissionLib.sol line 48).
- Ruled out: the delegate's own signature (SubmittedDelegation mode, line 104) is one way an owner lets a delegate fill; the owner's on-chain submission covers the same fill.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
