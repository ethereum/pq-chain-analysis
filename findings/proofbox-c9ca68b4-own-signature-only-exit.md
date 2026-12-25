---
id: proofbox-c9ca68b4-own-signature-only-exit
format: 2
title: ProofBox device owners who take real code can no longer approve a transfer
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; an authorised sender sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  name: ProofBox
  code: verified
  code_url: https://etherscan.io/address/0xc9ca68b489706cd31fb888bd771e3c4dd84251ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0x40e391a3a47e03ec3ada81fa3339bfc7f3e27928'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell device owners to transfer their devices to an account that will keep signing before their own account
  takes real code.
evidence_level: source
checks:
- id: gate
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: require(authorized[msg.sender] == true);
  says: the sender must be on the contract's list of authorised addresses
  line: 343
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: require(deviceMap[_deviceId].deviceOwner == signer);
  says: approveTransfer changes a device's owner only when the recovered signer is the recorded owner
  lines:
  - 427
  - 439
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-gate
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: authorizedUser()
  says: approveTransfer takes only authorised senders and recovers the signer with ecrecover
  lines:
  - 427
  - 434
  for:
  - justification
  - what
- id: destruct
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: require(deviceMap[_deviceId].deviceOwner == signer);
  says: destructProof removes a device only when the recovered signer is its recorded owner
  lines:
  - 380
  - 395
  for:
  - what
- id: destruct-gate
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: authorizedUser()
  says: destructProof takes only authorised senders
  lines:
  - 380
  - 387
  for:
  - what
- id: message
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: require(deviceMap[_deviceId].deviceOwner == signer);
  says: writeMessage writes for a device only when the recovered signer is its recorded owner
  lines:
  - 451
  - 459
  for:
  - notes
- id: message-gate
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: authorizedUser()
  says: writeMessage takes only authorised senders
  lines:
  - 451
  - 457
  for:
  - notes
- id: proof
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: require(deviceMap[_deviceId].deviceOwner == signer);
  says: approveProof confirms ownership only when the recovered signer is the recorded owner
  lines:
  - 490
  - 502
  for:
  - what
- id: proof-gate
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: authorizedUser()
  says: approveProof takes only authorised senders
  lines:
  - 490
  - 497
  for:
  - what
- id: record
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: deviceMap[_deviceId].deviceOwner = signer;
  says: registration records the recovered signer as the device's owner
  line: 366
  for:
  - what
- id: request
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: deviceMap[_deviceId].txOriginator=signer;
  says: requestTransfer records the account that signs the request as the one asking for the device
  lines:
  - 406
  - 415
  for:
  - action
- id: new-owner
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: require(deviceMap[_deviceId].txOriginator == newOwner);
  says: a transfer goes to the account that signed the request
  line: 437
  for:
  - action
- id: grant
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: authorized[target] = isAuthorized;
  says: changeAuthStatus lets the contract's owner put an address on the list of authorised senders
  lines:
  - 521
  - 526
  for:
  - evidence-2
- id: grant-gate
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  has: onlyOwner()
  says: only the contract's owner can call changeAuthStatus
  lines:
  - 521
  - 524
  for:
  - evidence-2
- id: open
  call: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  fn: paused()(bool)
  args: []
  says: the contract is not paused
  is: false
  for:
  - what
- id: operator
  call: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  fn: owner()(address)
  args: []
  says: the contract's owner
  is: '0x40e391a3a47e03ec3ada81fa3339bfc7f3e27928'
  for:
  - notes
- id: operator-auth
  call: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  fn: authorized(address)(bool)
  args:
  - '0x40e391a3a47e03ec3ada81fa3339bfc7f3e27928'
  says: the contract's owner is an authorised sender
  is: true
  for:
  - what
- id: operator-eoa
  code: '0x40e391a3a47e03ec3ada81fa3339bfc7f3e27928'
  is: empty
  says: the contract's owner is an account without code
  for:
  - what
- id: last-device
  call: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  fn: deviceIds(uint256)(bytes32)
  args:
  - 90
  says: a 91st device is registered
  is: '0x3220202020202020202020202020202020202020202020202020202020202020'
  for:
  - what
- id: device-owner
  call: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  fn: getOwnerByDevice(bytes32)(address)
  args:
  - '0x444e50564c3538344a434c482000000000000000000000000000000000000000'
  says: the first registered device has a recorded owner
  is: '0x87b2b54fd773efebacb1280b1384e0ea5fe32101'
  for:
  - what
- id: owner-not-auth
  call: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  fn: authorized(address)(bool)
  args:
  - '0x87b2b54fd773efebacb1280b1384e0ea5fe32101'
  says: that device's owner is not an authorised sender
  is: false
  for:
  - justification
  - what
- id: gate-refuses
  call: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  data: '0x7191451e444e50564c3538344a434c48200000000000000000000000000000000000000000000000000000000000000087b2b54fd773efebacb1280b1384e0ea5fe32101000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x87b2b54fd773efebacb1280b1384e0ea5fe32101'
  reverts: true
  says: a gated call that needs no signature reverts when the device's owner sends it
  for:
  - evidence-2
  - what
- id: gate-admits
  call: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  data: '0x7191451e444e50564c3538344a434c48200000000000000000000000000000000000000000000000000000000000000087b2b54fd773efebacb1280b1384e0ea5fe32101000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x40e391a3a47e03ec3ada81fa3339bfc7f3e27928'
  is: 0x
  says: the same call passes when the contract's owner sends it
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched earlier in
    the same transaction
  for:
  - justification
  - what
- id: sender-pay
  source: '0xc9ca68b489706cd31fb888bd771e3c4dd84251ae'
  file: ProofBox.sol
  line: 439
  has: deviceMap[_deviceId].deviceOwner=newOwner;
  says: approveTransfer only records the new owner and emits deviceTransfer; it pays the sender nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9ca68b4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ProofBox, a registry of devices: the recorded device owner signs, and only a sender the contract''s
    owner authorised can submit the call that transfers, removes or proves a device. A device owner whose account
    takes real code loses these. PQ-16 (a right already held, with no direct call), INFORMATIONAL, liveness, unfixed:
    no-vouch (15:00 interim); the census said third-party. At the block none of the 90 recorded owners is an authorised
    sender. The refuter agreed; no correction by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. ProofBox, a registry of devices: the recorded device owner signs, and only a sender the contract's owner authorised can submit the call that transfers,"
  claims: "0b9b9f95f44a026e5b65d5dca69c3c209482a69e80c9a72b0e53e815e78463f1"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: an authorised sender sends the signed calls; approveTransfer only records the owner and pays the sender nothing, so the sender is a set party that earns nothing and no-vouch stays"
  claims: "cda3b201aad9498d8b2adec559047a115d54c5d727240f244083d4e69c50fb22"
related: []
---

## What happens

ProofBox records an owner for each device. Transferring, removing or proving a device needs that owner's ECDSA signature, sent by an authorised sender that earns nothing by the call. If the owner's account takes real code, the signature fails and the owner cannot vouch first; the path is open.

## Evidence

- [approveTransfer](https://etherscan.io/address/0xc9ca68b489706cd31fb888bd771e3c4dd84251ae#code) changes a device's owner only if the recovered signer is the recorded owner.
- [authorizedUser](https://etherscan.io/address/0xc9ca68b489706cd31fb888bd771e3c4dd84251ae#code) refuses any sender the contract's owner has not authorised.

## Reviewer notes

### Mechanism

Registration (line 366) stores the recovered signer as the device's owner. approveTransfer (427-445), destructProof (380-400), writeMessage (451-463) and approveProof (490-503) each recover a signer with ecrecover and require it to equal that stored owner. All four carry authorizedUser (343), so the sender must be on a list that only the contract's owner edits (521-541). No function changes, removes or proves a device without the device owner's signature, and the contract's owner has no function that replaces a device's owner. Under the amended text a signer with real code recovers only if its own code vouched earlier in the same transaction. The sender is an authorised address, a set party that the contract pays nothing: approveTransfer only records the new owner and emits deviceTransfer (check sender-pay), so the sender loses nothing if the check fails and no-vouch stays under the owner's sender ruling. A transfer needs two signatures: the new owner's in requestTransfer (406-421), then the present owner's in approveTransfer. An EIP-7702 delegation keeps recovering.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the device owner sending the call itself: the owners of all 91 registered devices (90 addresses) were read at the block and none is an authorised sender. The contract's owner could authorise one with changeAuthStatus; that owner could then send the call and vouch in it.
- Ruled out: a direct call for the same act: every function that changes, removes or proves a device compares a recovered signer with the stored owner; emitipfskey needs no signature but only emits an event.
- Ruled out: an ERC-1271 path: the source has none.
- Ruled out: a closed path: the contract is not paused, and its owner is an authorised sender without code. Recent use was not established.
- Ruled out: a fixed gas amount: the source uses the plain ecrecover built-in, which sets none.
- Ruled out: a signature relied on earlier and checked later: each signature is checked in the call that uses it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: an authorised sender sends and earns nothing; stays no-vouch.
