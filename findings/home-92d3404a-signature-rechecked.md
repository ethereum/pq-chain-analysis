---
id: home-92d3404a-signature-rechecked
format: 2
title: Fraud proofs against Nomad's updater fail once its account takes real code
status: confirmed
severity: LOW
justification: An updater that moves to real code escapes fraud proofs; governance can still upgrade Home, so it
  is LOW.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92d3404a7e6c91455bbd81475cd9fad96acff4c8'
  name: Home
  code: verified
  code_url: https://etherscan.io/address/0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06#code
  proxy_of: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3009c99d370b780304d2098196f1ebf779a4777a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade Home so a fraud proof still verifies the updater's signature after the updater's account takes real
  code.
evidence_level: source
checks:
- id: proxy-beacon
  bytecode: '0x92d3404a7e6c91455bbd81475cd9fad96acff4c8'
  has: 063e871f8db991cead34b557a00b157b360084cc
  says: the proxy's code holds the beacon address 0x063e871f as an immutable
  for:
  - name
  - proxy_of
  - upgradeable
- id: beacon-impl
  storage: '0x063e871f8db991cead34b557a00b157b360084cc'
  slot: '0x0'
  is: '0x000000000000000000000000f3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  says: the beacon stores implementation 0xf3bb7e2d
  for:
  - action
  - evidence-3
  - justification
  - name
  - proxy_of
  - upgradeable
- id: beacon-ctl
  bytecode: '0x063e871f8db991cead34b557a00b157b360084cc'
  has: db378579c2af11817eea21474a39f95b5b9dfd7e
  says: the beacon's code names controller 0xdb378579, the only caller that can set a new implementation
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
- id: ctl-upgrade
  source: '0xdb378579c2af11817eea21474a39f95b5b9dfd7e'
  file: contracts/upgrade/UpgradeBeaconController.sol
  lines:
  - 31
  - 38
  has: _beacon.call(abi.encode(_implementation));
  says: the controller's owner-only upgrade sends a beacon its new implementation
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
- id: ctl-owner
  call: '0xdb378579c2af11817eea21474a39f95b5b9dfd7e'
  fn: owner()(address)
  is: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  says: the controller's owner is the governance router 0x3009c99d
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
- id: in-recovery
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: inRecovery()(bool)
  is: 'true'
  says: the governance router is in recovery
  for:
  - action
  - evidence-3
  - justification
- id: rec-manager
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: recoveryManager()(address)
  is: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  says: its recovery manager is 0xda2f881f
  for:
  - action
  - evidence-3
  - justification
- id: rec-exec
  source: '0xe9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  file: packages/contracts-core/contracts/governance/GovernanceRouter.sol
  lines:
  - 168
  - 179
  has: msg.sender == recoveryManager || msg.sender == address(this),
  says: in recovery, the recovery manager may run the router's governance actions, which call any local contract
  for:
  - action
  - evidence-3
  - justification
- id: rec-safe
  call: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  fn: getThreshold()(uint256)
  is: '2'
  says: the recovery manager is a Safe with threshold 2
  for:
  - action
  - evidence-3
  - justification
- id: name
  source: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  file: packages/contracts-core/contracts/Home.sol
  line: 26
  has: contract Home is
  says: the implementation is Nomad's Home contract
  for:
  - name
- id: recover
  source: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  file: packages/contracts-core/contracts/NomadBase.sol
  line: 135
  has: return (ECDSA.recover(_digest, _signature) == updater);
  says: a signed root counts only if ECDSA recovers the stored updater
  for:
  - evidence-1
  - justification
  - what
- id: double
  source: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  file: packages/contracts-core/contracts/Home.sol
  lines:
  - 275
  - 280
  has: NomadBase._isUpdaterSignature(_oldRoot, _newRoot[1], _signature2) &&
  says: doubleUpdate fails Home only when both conflicting roots recover to the updater
  for:
  - evidence-1
  - justification
  - what
- id: improper
  source: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  file: packages/contracts-core/contracts/Home.sol
  lines:
  - 326
  - 334
  has: _isUpdaterSignature(_oldRoot, _newRoot, _signature),
  says: improperUpdate requires the updater's signature before it fails Home for a root not in the queue
  for:
  - evidence-1
  - justification
  - what
- id: fail
  source: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  file: packages/contracts-core/contracts/Home.sol
  lines:
  - 362
  - 366
  has: state = States.Failed;
  says: _fail sets Home to Failed and calls slashUpdater
  for:
  - evidence-1
  - justification
  - what
- id: not-failed
  source: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  file: packages/contracts-core/contracts/Home.sol
  line: 136
  has: require(state != States.Failed, "failed state");
  says: notFailed refuses every guarded call once Home is Failed
  for:
  - what
- id: dispatch-guard
  source: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  file: packages/contracts-core/contracts/Home.sol
  lines:
  - 176
  - 180
  has: ) external notFailed {
  says: dispatch carries the notFailed guard
  for:
  - what
- id: no-1271
  bytecode: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature selector
  for:
  - what
- id: updater
  call: '0x92d3404a7e6c91455bbd81475cd9fad96acff4c8'
  fn: updater()(address)
  is: '0xa728be5be33e60d9c65677eba569555536e587e4'
  says: the stored updater is 0xa728be5b
  for:
  - evidence-2
  - what
- id: updater-eoa
  code: '0xa728be5be33e60d9c65677eba569555536e587e4'
  is: empty
  says: the updater's account has no code
  for:
  - evidence-2
  - what
- id: state
  call: '0x92d3404a7e6c91455bbd81475cd9fad96acff4c8'
  fn: state()(uint8)
  is: '1'
  says: Home's state is 1, Active, not Failed
  for:
  - evidence-2
  - what
- id: slash-fake
  source: '0x9272c9d5fa902ef3804ec81e0333ae420d57f715'
  file: contracts/UpdaterManager.sol
  lines:
  - 89
  - 94
  has: emit FakeSlashed(_reporter);
  says: the UpdaterManager's slashUpdater only emits an event
  for:
  - notes
- id: manager
  call: '0x92d3404a7e6c91455bbd81475cd9fad96acff4c8'
  fn: updaterManager()(address)
  is: '0x9272c9d5fa902ef3804ec81e0333ae420d57f715'
  says: Home's UpdaterManager is 0x9272c9d5
  for:
  - notes
- id: root-then
  call: '0x92d3404a7e6c91455bbd81475cd9fad96acff4c8'
  fn: committedRoot()(bytes32)
  at: 20000000
  is: '0xe18ac8f4c08b5cb8d38126206e555344f57eb4fcebf1033f6d722c2ed865d28f'
  says: the committed root at block 20,000,000
  for:
  - evidence-2
- id: root-now
  call: '0x92d3404a7e6c91455bbd81475cd9fad96acff4c8'
  fn: committedRoot()(bytes32)
  is: '0xe18ac8f4c08b5cb8d38126206e555344f57eb4fcebf1033f6d722c2ed865d28f'
  says: the same committed root at the block
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-92d3404a, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2 and the card: ''Home is active'' hides that Home is dormant: no root committed since
    at least block 18,000,000 and a message dispatched after block 20,000,000 still waits uncommitted; the card
    should say Home is idle, with no updater signing, and that its owner (the recovery Safe through governance)
    could restart it (the card was edited after this answer)'
- who: reader-172, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Nomad Home proxy (beacon 0x063e…, implementation 0xf3bb…). doubleUpdate and improperUpdate fail Home
    only when each root recovers the stored updater by ECDSA; if the updater''s account takes real code the proofs
    revert and Home cannot be halted. PQ-15 LOW, liveness: slashUpdater only emits FakeSlashed, and the router''s
    recovery Safe (2-of-3) can upgrade Home through its beacon. Correction by the reader on the refuter''s objection:
    evidence-2 said Home is active; it now says Home is not failed but its committed root is unchanged since block
    20,000,000, so no root has been signed since (checks root-then, root-now).'
- who: "reader-172"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: doubleUpdate/improperUpdate fail Home only when roots recover to the updater (Home.sol:275-280, 326-334; NomadBase.sol:135); updater has no code; Safe-run governance can upgrade via the beacon"
  claims: "d1258ecfe9cbdbd2d7d196f8c14d0588f7a80588da87efef5c0628cc1f630889"
related: []
---

## What happens

Nomad's Home lets anyone prove fraud with two conflicting or improper roots signed by its updater, which sets Home to failed and stops it. If the updater's account takes real code, that proof fails and Home keeps running; an EIP-7702 delegation keeps working.

## Evidence

- [doubleUpdate and improperUpdate](https://etherscan.io/address/0xf3bb7e2d4b26ae2c3eac41171840c227f457ea06#code) accept a proof only if each root recovers to the stored updater, then set Home to failed.
- The [updater](https://etherscan.io/address/0xa728be5be33e60d9c65677eba569555536e587e4) is an account without code. Home is not failed, but its committed root is the same as at block 20,000,000: no root has been signed since.
- Governance is in recovery, run by a [2-of-3 Safe](https://etherscan.io/address/0xda2f881f7f4e9d2b9559f97c7670472a85c1986a) that can upgrade Home through its beacon.

## Reviewer notes

### Mechanism

The address is an upgrade-beacon proxy whose beacon 0x063e871f holds implementation 0xf3bb7e2d (Nomad Home). _isUpdaterSignature (NomadBase.sol line 135) hashes the home domain with the two roots, recovers with ECDSA and compares with the stored updater 0xa728be5b, an account without code. doubleUpdate (Home.sol 269-283) takes two signed roots on one old root; improperUpdate (321-341) takes one signed root not in the queue. Either calls _fail (362-367): state becomes Failed, which stops dispatch, update and both proofs (notFailed, line 136), and calls the UpdaterManager's slashUpdater, which only emits FakeSlashed (UpdaterManager.sol line 94). A watcher holds the updater's signed roots and acts on them; if the updater's account takes real code first, ecrecover returns no address under EIP-8151, the comparison fails and Home stays Active. The beacon accepts a new implementation from its controller 0xdb378579, whose upgrade (lines 31-47) is onlyOwner; its owner is the governance router 0x3009c99d, which is in recovery, so its recovery manager, a 2-of-3 Safe, runs executeGovernanceActions (lines 250-254) and can have the router upgrade Home. That live upgrade path makes it LOW.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an updater with code: neither the final (1626ba7e) nor the legacy (20c13b0b) selector is in the implementation's code.
- Ruled out: the updater taking back its signed roots without migrating: no function cancels a signed root; only the UpdaterManager's owner (governance, not the updater) can replace the updater.
- Ruled out: money moved by the proof: slashUpdater only emits FakeSlashed, so no bond is taken and no reporter is paid; what is lost is halting Home, hence liveness.
- Ruled out: the updater's own update() also stops if its account takes real code: that is a migration notice beside this finding, not folded in here.
- Ruled out: use: committedRoot is the same at block 20,000,000 and at the block, so no update was accepted in that time; count rose from 20,122 to 20,123 between blocks 20,000,000 and 24,000,000, so dispatch was still used.
- Ruled out: another Home at 0x8f184d6a has its own card; this card is about this proxy only.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
