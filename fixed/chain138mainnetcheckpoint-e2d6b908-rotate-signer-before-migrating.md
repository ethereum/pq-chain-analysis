---
id: chain138mainnetcheckpoint-e2d6b908-rotate-signer-before-migrating
format: 2
title: Relayed checkpoints stop if the submitter key takes real code first
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the submitter's account takes real code; the live admin gives the role to another key directly."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xe2d6b908fe2535c39c79257faaa2a52457673ba9"
  name: Chain138MainnetCheckpoint
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe2d6b908fe2535c39c79257faaa2a52457673ba9#code
  proxy_of: "0x99e1195fae31f0be95d79832c59adfe2d07f81ea"
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Have the admin grant SUBMITTER_ROLE to another key before the submitter's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x99e1195fae31f0be95d79832c59adfe2d07f81ea"
  file: contracts/mainnet-checkpoint/Chain138MainnetCheckpoint.sol
  line: 542
  has: address signer = ECDSA.recover(digest, submitterSignature);
  says: a checkpoint a relayer sends needs the signature ecrecover returns a signer for
  for:
  - what
  - evidence-1
  - notes
- id: role
  source: "0x99e1195fae31f0be95d79832c59adfe2d07f81ea"
  file: contracts/mainnet-checkpoint/Chain138MainnetCheckpoint.sol
  line: 548
  has: if (!hasRole(SUBMITTER_ROLE, signer)) revert CheckpointErrors.SubmitterRole();
  says: that signer must hold the submitter role
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: direct
  source: "0x99e1195fae31f0be95d79832c59adfe2d07f81ea"
  file: contracts/mainnet-checkpoint/Chain138MainnetCheckpoint.sol
  lines:
  - 215
  - 220
  has: ) external onlyRole(SUBMITTER_ROLE) nonReentrant {
  says: a holder of the submitter role can also send a checkpoint itself, with no such signature
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: holder
  call: "0xe2d6b908fe2535c39c79257faaa2a52457673ba9"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0xe1a65d1a914580ff6931bc952f0fb26573e9282358a4458bceb9ccc6d923d041"
  - "0x4a666f96fc8764181194447a7dfdb7d471b301c8"
  is: true
  says: this account holds the submitter role
  for:
  - what
  - evidence-2
  - notes
- id: relayer
  call: "0xe2d6b908fe2535c39c79257faaa2a52457673ba9"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"
  - "0x4a666f96fc8764181194447a7dfdb7d471b301c8"
  is: true
  says: and the relayer role
  for:
  - notes
- id: holder-code
  code: "0x4a666f96fc8764181194447a7dfdb7d471b301c8"
  is: empty
  says: it is an account without code
  for:
  - notes
  - justification
- id: grant
  call: "0xe2d6b908fe2535c39c79257faaa2a52457673ba9"
  data: "0x2f2ff15de1a65d1a914580ff6931bc952f0fb26573e9282358a4458bceb9ccc6d923d041000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x4a666f96fc8764181194447a7dfdb7d471b301c8"
  is: "0x"
  says: it can give the submitter role to another key by a direct call
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: grant-other
  call: "0xe2d6b908fe2535c39c79257faaa2a52457673ba9"
  data: "0x2f2ff15de1a65d1a914580ff6931bc952f0fb26573e9282358a4458bceb9ccc6d923d041000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: any other account is refused
  for:
  - notes
- id: holder-live
  nonce: "0x4a666f96fc8764181194447a7dfdb7d471b301c8"
  min: 31179
  says: it has sent transactions
  for:
  - justification
  - action
  - notes
- id: used
  tx: "0x0c40f9d275a8aaf43b4ef6cfb29bee7f95e49d0d497058fcc0387212b433bac4"
  to: "0xe2d6b908fe2535c39c79257faaa2a52457673ba9"
  ok: true
  says: its latest transaction, in block 26,264,083
  for:
  - notes
- id: no-1271
  selector: "0x99e1195fae31f0be95d79832c59adfe2d07f81ea"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the code never asks a signer's account for an ERC-1271 answer"
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for:
  - what
  - justification
  - notes
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c06e-142a-77b0-b217-b1805477a5da, GLM"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran clean on the node: the recovered signer must hold SUBMITTER_ROLE, and the live role holder's grantRole call passes, so the key rotates before migrating."
  claims: "88a4eb079b2c0cd946472a596b74a9e1bb3f866a1afaad424093ed62569ed830"
related: []
---

## What happens

This contract records checkpoints of Chain 138. One that a relayer sends needs an ECDSA signature of a submitter. If the submitter's account takes real code, that signature is refused until the admin gives the role to another key. A submitter can also send checkpoints itself, without that signature.

## Evidence

- [_verifySubmitterAttestation](https://etherscan.io/address/0x99e1195fae31f0be95d79832c59adfe2d07f81ea#code) recovers the signer with ecrecover and requires it to hold the submitter role; it never asks the account.
- The account [0x4a66…01c8](https://etherscan.io/address/0x4a666f96fc8764181194447a7dfdb7d471b301c8) holds that role, can send checkpoints itself, and can grant the role to another key.

## Reviewer notes

### Mechanism

A proxy of Chain138MainnetCheckpoint. submitCheckpointByRelayer (227, RELAYER_ROLE) calls _verifySubmitterAttestation (536-549): ECDSA.recover, then the stored attestation signer if one is set (none is), else hasRole(SUBMITTER_ROLE, signer). submitCheckpoint (215) takes the same checkpoint from a submitter directly. Under EIP-8151 a submitter with real code recovers to nothing. The admin grants the role to another key by a direct call behind a plain caller check, so the amended text covers the card (PQ-17).

### Checks

- eth_getCode at block 26,732,540: 78 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x99e1195fae31f0be95d79832c59adfe2d07f81ea
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: no answer
- the verified source of 0x99e1195fae31f0be95d79832c59adfe2d07f81ea can upgrade: _authorizeUpgrade in Chain138MainnetCheckpoint does not always revert
- Sourcify and Etherscan for 0xe2d6b908fe2535c39c79257faaa2a52457673ba9: not verified
- Sourcify for 0x99e1195fae31f0be95d79832c59adfe2d07f81ea: verified, name Chain138MainnetCheckpoint
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The validator signatures passed along go to an extension contract, which this entry does not judge.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: filed for #6053.
