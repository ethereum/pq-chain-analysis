---
id: trustedsignerfeecalculator-b5496dab-rotate-signer-before-migrating
format: 2
title: 'This contract: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No pool requires a signature at the block. A role holder can gate one; then a signer with real code blocks its swaps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  name: TrustedSignerFeeCalculator
  code: verified
  code_url: https://etherscan.io/address/0xb5496dabb11d3905c409c7e4b9df21a743f41337#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8a70b4d1547bf6193bd67a73f4f98ea9fd0a973'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addTrustedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 192
  has: (address recoveredSigner,,) = ethSignedMessageHash.tryRecover(signature);
  says: trackSwap recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 195
  has: if (recoveredSigner != poolSigner.signer) {
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 220
  has: function addTrustedSigner
  says: addTrustedSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate-condition
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 160
  has: if (!settings.enabled) {
  says: trackSwap returns before any signature check unless the pool's fair-launch gate is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: gate-write
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 124
  has: emit PoolKeyAccessUpdated(_poolId, fairLaunchSettings[_poolId]);
  says: setFlaunchParams, the only writer of a pool's gate, emits PoolKeyAccessUpdated every time
  for:
  - evidence-3
  - notes
- id: gate-never-on
  logs: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  topic: '0x2125a0d7e7007a78d53264fa9f2682396f53ef16d49325d2e44d9648be3f9e14'
  from: 25551949
  count: 0
  says: from its creation block to the block, no PoolKeyAccessUpdated event, so no pool's gate was ever turned on
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: gate-setter
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 106
  has: if (!hasRole(ProtocolRoles.POSITION_MANAGER, msg.sender)) {
  says: only a holder of the PositionManager role can call setFlaunchParams
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: gate-setter-write
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 121
  has: 'fairLaunchSettings[_poolId] = FairLaunchSettings({enabled: enabled, walletCap: walletCap, txCap: txCap});'
  says: setFlaunchParams writes the gate it is given
  for:
  - what
  - evidence-2
  - notes
- id: role-holder
  call: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x00bc5c4f1504c55f3a73056b292d2d3722673d8a05aa5386b1fec45f9f47f0de'
  - '0x5cf8e499c7c466c7e2cf127bdf129f57151e65dc'
  is: true
  says: a contract holds the PositionManager role at the block
  for:
  - what
  - notes
- id: role-admin
  call: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x00bc5c4f1504c55f3a73056b292d2d3722673d8a05aa5386b1fec45f9f47f0de'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the PositionManager role
  for:
  - what
  - evidence-3
  - notes
- id: grant
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a holder of a role's admin role can grant that role
  for:
  - what
  - evidence-3
  - notes
- id: admin-role
  call: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb8a70b4d1547bf6193bd67a73f4f98ea9fd0a973'
  is: true
  says: the owner holds the default admin role
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  fn: owner()(address)
  is: '0xb8a70b4d1547bf6193bd67a73f4f98ea9fd0a973'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xb8a70b4d1547bf6193bd67a73f4f98ea9fd0a973'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is a key-controlled account with an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xb8a70b4d1547bf6193bd67a73f4f98ea9fd0a973'
  min: 1
  says: the owner's account has sent transactions, so it can grant the role
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: trackSwap tryRecovers (line 192) and compares with stored signers (lines 195/198) with no 1271 path; addTrustedSigner (line 220, onlyOwner) and the live owner let signers be rotated first"
  claims: "e85aeb7abde733d414fb461633c40c62a544199417c70ed703939960a02782f5"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trackSwap returns unless fairLaunchSettings.enabled (line 160), then tryRecover (192) vs stored signer (195/198), no 1271; setFlaunchParams sole gate writer, 0 events (topic matches); addTrustedSigner onlyOwner"
  claims: "1299f47db7736600f65867bac9cc8b0c1711970b15fcc3002c1e4bd4300175fe"
related: []
---

## What happens

This contract checks a trusted signer's ECDSA signature on swaps only in pools whose fair-launch gate is on, and no pool has it on at the block. A holder of the PositionManager role can turn it on; the owner can grant that role. Before a signer's account moves to real code, add another signer.

## Evidence

- [trackSwap](https://etherscan.io/address/0xb5496dabb11d3905c409c7e4b9df21a743f41337#code) returns before any signature check unless the pool's fair-launch gate is on; then it accepts only a trusted signer, recovered with ECDSA.
- [setFlaunchParams and addTrustedSigner](https://etherscan.io/address/0xb5496dabb11d3905c409c7e4b9df21a743f41337#code) turn a pool's gate on (PositionManager role only) and add a signer (owner only).
- No pool's gate was ever turned on: no [PoolKeyAccessUpdated](https://etherscan.io/address/0xb5496dabb11d3905c409c7e4b9df21a743f41337#events) event. The owner, a delegated key account, holds the admin role that grants the PositionManager role.

## Reviewer notes

### Mechanism

trackSwap (src/contracts/fees/TrustedSignerFeeCalculator.sol, line 145) recovers a signer on line 192 and tests it on line 195 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addTrustedSigner (src/contracts/fees/TrustedSignerFeeCalculator.sol, line 220) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: trackSwap returns unless fairLaunchSettings[pool].enabled (line 160), and no pool's gate was ever set: setFlaunchParams, its only writer, emits PoolKeyAccessUpdated (line 124), and none was emitted from creation (block 25,551,949) to the block. setFlaunchParams (lines 106, 121) is callable by PositionManager role holders, which exist; the owner, a key account with an EIP-7702 delegation that has sent transactions, holds the default admin role that grants it. The path is not closed for good. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states that no pool's fair-launch gate is on and that a PositionManager role holder, granted by the owner, can turn it on; migration notice and rating stand.
