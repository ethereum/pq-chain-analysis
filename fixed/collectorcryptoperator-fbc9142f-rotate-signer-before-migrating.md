---
id: collectorcryptoperator-fbc9142f-rotate-signer-before-migrating
format: 2
title: NFT operator's mint batches stop if its approving keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if approving keys' accounts take real code; the approver Safe can change managers and owners.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfbc9142f6d534313f9e4403c3b7b1ccf7d02a71d"
  name: "CollectorCryptOperator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfbc9142f6d534313f9e4403c3b7b1ccf7d02a71d#code
  proxy_of: "0x5ebca959a8869986603219899240dde537cc5f28"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace a manager with setManager, or swap the Safe owner, before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x5ebca959a8869986603219899240dde537cc5f28'
  file: src/CollectorCryptOperator.sol
  lines:
  - 364
  - 365
  has: ECDSA.tryRecoverCalldata(digest, signatures[start:start + SIGNATURE_LENGTH]);
  says: each batch approval is recovered with ECDSA
  for:
  - what
  - evidence-1
- id: admin-or-manager
  source: '0x5ebca959a8869986603219899240dde537cc5f28'
  file: src/CollectorCryptOperator.sol
  lines:
  - 370
  - 372
  has: '} else if ($.managers.contains(signer)) {'
  says: and counts only an owner of the approver Safe or a listed manager
  for:
  - what
  - evidence-1
- id: enough
  source: '0x5ebca959a8869986603219899240dde537cc5f28'
  file: src/CollectorCryptOperator.sol
  line: 379
  has: if (!approved) revert NotEnoughApprovals(adminCount, managerCount);
  says: a batch starts only with enough of them
  for:
  - what
- id: set-manager
  source: '0x5ebca959a8869986603219899240dde537cc5f28'
  file: src/CollectorCryptOperator.sol
  line: 302
  has: function setManager(address manager, bool listed) external onlyApprover {
  says: the approver Safe lists and removes managers
  for:
  - justification
  - action
- id: approver
  call: '0xfbc9142f6d534313f9e4403c3b7b1ccf7d02a71d'
  fn: approver()(address)
  is: '0x28f1d0390762fdc3fcd8ec846a6854df4fd0520b'
  says: the approver is the Safe 0x28f1...520b
  for:
  - evidence-2
  - action
- id: safe-owners
  call: '0x28f1d0390762fdc3fcd8ec846a6854df4fd0520b'
  fn: getOwners()(address[])
  is:
  - '0x2aba09aec1e5f2d375e458584510c59999f764c2'
  - '0xb7fe480b57aa2ec0ed669553f51025da2e1ac0af'
  - '0xcbbaad29e2d6281a9fdebbff3ee7467c370c2de4'
  says: the Safe has three owners
  for:
  - evidence-2
- id: managers
  call: '0xfbc9142f6d534313f9e4403c3b7b1ccf7d02a71d'
  fn: managers()(address[])
  is:
  - '0xb09eb30fd29622a58bd790f872df806d3a327dc2'
  - '0x20c91d5efacdf101fc380b79f731cb52244ba544'
  - '0xc5dc003f3d6c7d0508f5902279de978c54d35dfc'
  says: three managers are listed
  for:
  - evidence-2
- id: needed
  call: '0xfbc9142f6d534313f9e4403c3b7b1ccf7d02a71d'
  fn: approvalsNeeded()(uint8)
  is: '2'
  says: a batch needs two approvals
  for:
  - evidence-2
- id: admins-required
  call: '0xfbc9142f6d534313f9e4403c3b7b1ccf7d02a71d'
  fn: adminsRequired()(uint8)
  is: '1'
  says: at least one of them from a Safe owner
  for:
  - evidence-2
- id: owner1-code
  code: '0x2aba09aec1e5f2d375e458584510c59999f764c2'
  is: empty
  says: the Safe owners' accounts have no code
  for:
  - justification
- id: manager1-code
  code: '0xb09eb30fd29622a58bd790f872df806d3a327dc2'
  is: empty
  says: nor do the managers'
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: _checkApprovals recovers each approval with ECDSA and counts only Safe owners or listed managers; the approver Safe, its owners, managers and thresholds re-read at the block."
  claims: "68b10af8738e9220cf5ad254db7e2d9f49a1657015d90b7661e0619636894d18"
related: []
---

## What happens

This operator mints and edits NFTs in batches that its relayer applies only after two ECDSA approvals, at least one
from an owner of its approver Safe and the rest from listed managers. If enough of those keys take real code,
batches stop until the Safe lists new managers or owners.

## Evidence

- [_checkApprovals](https://etherscan.io/address/0x5ebca959a8869986603219899240dde537cc5f28#code) recovers each approval with ECDSA and counts only Safe owners and listed managers.
- [The operator](https://etherscan.io/address/0xfbc9142f6d534313f9e4403c3b7b1ccf7d02a71d#readContract) needs two approvals, one from a Safe owner; the Safe and its three owners and three managers are plain accounts.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of CollectorCryptOperator 0x5ebca959. applyPages (lines 247-272), relayer only,
starts a batch through _startOrContinue, which calls _checkApprovals (lines 351-380): each 65-byte signature is
recovered with Solady's tryRecoverCalldata and counted as an admin if it is an owner of the approver Safe, or as a
manager if listed, against approvalsNeeded and adminsRequired. setManager, setApprovalSettings, setRelayer and
upgrades are the approver Safe's (lines 295-326). Under EIP-8151 a key whose account has real code is not recovered.
The Safe itself approves its own owner changes, and its owners can still approve on chain.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x5ebca959a8869986603219899240dde537cc5f28
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x5ebca959a8869986603219899240dde537cc5f28 can upgrade: _authorizeUpgrade in CollectorCryptOperator does not always revert
- Sourcify/Blockscout for 0xfbc9142f6d534313f9e4403c3b7b1ccf7d02a71d: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x5ebca959a8869986603219899240dde537cc5f28: verified, name CollectorCryptOperator
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: approver Safe 0x28f1...520b with three owners and threshold 2; managers 0xb09e...7dc2, 0x20c9...a544, 0xc5dc...5dfc; all six keys have no code; lastNonce 0 (no batch run yet); relayer 0x712b...02a5.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, row 153).
