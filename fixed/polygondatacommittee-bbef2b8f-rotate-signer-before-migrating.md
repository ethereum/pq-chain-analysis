---
id: polygondatacommittee-bbef2b8f-rotate-signer-before-migrating
format: 2
title: Validium data committee members must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if members move their accounts to real code; the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbef2b8f30f72373f41238efba9c245ccae88245'
  name: PolygonDataCommittee
  code: verified
  code_url: https://etherscan.io/address/0x86a80c4d6494e76a6e4bdd8e43dcbd582d235572#code
  proxy_of: '0x86a80c4d6494e76a6e4bdd8e43dcbd582d235572'
  copies: 2
  family: 75848bf03669f85ddc7d3b33b9e30f5b
  upgradeable: 'yes'
  admin: '0xa5050ef49e8a3d6adb0bd55c37b8efb05ff619a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Replace a member's key with setupCommittee before that member moves its account to real code.
evidence_level: source
checks:
- id: name
  source: '0x86a80c4d6494e76a6e4bdd8e43dcbd582d235572'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  line: 13
  has: contract PolygonDataCommittee is
  says: the verified contract is named PolygonDataCommittee
  for:
  - name
- id: recover
  source: '0x86a80c4d6494e76a6e4bdd8e43dcbd582d235572'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 153
  - 157
  has: address currentSigner = ECDSA.recover(
  says: verifyMessage recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x86a80c4d6494e76a6e4bdd8e43dcbd582d235572'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 169
  - 179
  has: revert CommitteeAddressDoesNotExist();
  says: a recovered address that matches no committee address makes the verification revert
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x86a80c4d6494e76a6e4bdd8e43dcbd582d235572'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setup
  source: '0x86a80c4d6494e76a6e4bdd8e43dcbd582d235572'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 73
  - 77
  has: ) external onlyOwner {
  says: setupCommittee, callable by the owner, replaces the committee members and the threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xbbef2b8f30f72373f41238efba9c245ccae88245'
  fn: owner()(address)
  is: '0xec607225abc934ba2c1f887ae6b5805003a207df'
  says: the owner that can call setupCommittee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay
  call: '0xec607225abc934ba2c1f887ae6b5805003a207df'
  fn: getMinDelay()(uint256)
  is: 3600
  says: the owner is a timelock with a minimum delay of 3,600 seconds
  for:
  - evidence-2
- id: required
  call: '0xbbef2b8f30f72373f41238efba9c245ccae88245'
  fn: requiredAmountOfSignatures()(uint256)
  is: 2
  says: two member signatures are required
  for:
  - what
- id: members
  call: '0xbbef2b8f30f72373f41238efba9c245ccae88245'
  fn: getAmountOfMembers()(uint256)
  is: 3
  says: the committee has three members
  for:
  - what
- id: dap
  call: '0x3072b4227656d5e9770d35713d10549d202b9749'
  fn: dataAvailabilityProtocol()(address)
  is: '0xbbef2b8f30f72373f41238efba9c245ccae88245'
  says: the validium consensus contract uses this committee
  for:
  - what
- id: network
  call: '0x3072b4227656d5e9770d35713d10549d202b9749'
  fn: networkName()(string)
  is: Alicenet
  says: that consensus contract names its network Alicenet
  for:
  - what
- id: seq-flag
  call: '0x3072b4227656d5e9770d35713d10549d202b9749'
  fn: isSequenceWithDataAvailabilityAllowed()(bool)
  is: false
  says: sequencing with calldata is currently off
  for:
  - notes
- id: adm-switch
  call: '0x3072b4227656d5e9770d35713d10549d202b9749'
  data: '0x2acdc2b60000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3dfb4aea2f723a5ee8d8c2a74ff38d8813063f3c'
  is: 0x
  says: the consensus admin can turn on sequencing with calldata (switchSequenceWithDataAvailability(true))
  for:
  - what
- id: adm-dap
  call: '0x3072b4227656d5e9770d35713d10549d202b9749'
  data: '0x7cd76b8b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3dfb4aea2f723a5ee8d8c2a74ff38d8813063f3c'
  is: 0x
  says: the consensus admin can point the rollup at another data-availability protocol (setDataAvailabilityProtocol)
  for:
  - what
- id: nonadm-switch
  call: '0x3072b4227656d5e9770d35713d10549d202b9749'
  data: '0x2acdc2b60000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x47556579'
  says: anyone else gets OnlyAdmin
  for:
  - what
- id: adm-eoa
  code: '0x3dfb4aea2f723a5ee8d8c2a74ff38d8813063f3c'
  is: empty
  says: the consensus admin is an EOA
  for:
  - what
- id: adm-nonce
  nonce: '0x3dfb4aea2f723a5ee8d8c2a74ff38d8813063f3c'
  min: 76
  says: the consensus admin has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bbef2b8f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: batches do not have to stop until the owner replaces the keys; the consensus contract''s
    admin (an EOA) can set another data-availability protocol or switch to sequencing with calldata. The card should
    say batches through this committee stop until the owner replaces the keys or the rollup admin switches data
    availability. (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Validium data committee proxy: 2-of-3 ECDSA members, the owner (timelock) can setupCommittee.
    PQ-17 INFORMATIONAL, live. Correction by the reader after the refuter''s objection: the rollup''s admin (live
    EOA) can also switch data availability away from this committee, so What happens now names both ways out, backed
    by its calls.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source: 2-of-3 ECDSA committee, no 1271; owner (timelock) can setupCommittee and the rollup admin (live EOA) can switch data availability, both backed by calls; live path. PQ-17 INFORMATIONAL."
  claims: "da00e2ca3ec3f70e4149542f8b26c771900340cb49ea6ea7591868d5d98b305a"
related: []
---

## What happens

This committee approves Alicenet's validium batch data when 2 of its 3 member keys sign with ECDSA. A member whose account takes real code stops counting; an EIP-7702 delegation still works. If two do, batches stop until the owner replaces keys or the rollup admin changes how data is made available.

## Evidence

- [verifyMessage](https://etherscan.io/address/0x86a80c4d6494e76a6e4bdd8e43dcbd582d235572#code) recovers each signature with ECDSA and requires it to match a committee address.
- The [owner](https://etherscan.io/address/0xec607225abc934ba2c1f887ae6b5805003a207df), a timelock with a one-hour delay, can replace the committee with setupCommittee.

## Reviewer notes

### Mechanism

The Alicenet consensus contract at 0x3072b4227656d5e9770d35713d10549d202b9749 names this proxy its dataAvailabilityProtocol and calls verifyMessage when the trusted sequencer submits batches. verifyMessage (lines 125-182) checks the appended address list against committeeHash, then recovers requiredAmountOfSignatures signatures with OpenZeppelin ECDSA.recover (ecrecover, all gas forwarded) and requires each to match a committee address in ascending order, else it reverts. At block 26,438,999: 2 signatures required, 3 members (0x6844b04d..., 0x7915b21e..., 0xee28c0d0..., all without code). setupCommittee (lines 73-116, onlyOwner) replaces the members and the threshold. The owner is a timelock (0xec607225...) with getMinDelay 3600 seconds, which also owns the ProxyAdmin. The path is live: the dossier shows recoveries of all three members in the two weeks before the block. Corrected by the reader after the refuter's objection: the rollup's admin 0x3dfb4aea (no code, at least 76 transactions) can also switch on posting data with the batch or point the rollup at another data-availability protocol; anyone else gets OnlyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for members with code: verifyMessage has none (lines 125-182).
- Ruled out: a break under EIP-8151 alone: the replay of 0xc0dbbd97... succeeds in the eip8151 run and with a delegated signer; it reverts only with real code at member 0x6844b04d. ECDSA.recover forwards all gas, so no fixed gas amount.
- Ruled out: dormancy: requiredAmountOfSignatures is 2 and three members are set; 51 transactions called it in the 90 days to the block.
- Ruled out: the second address in the family is the implementation 0x86a80c4d..., whose constructor disables initializers; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
