---
id: upgradebeaconproxy-5bae47bf-rotate-signer-before-migrating
format: 2
title: Nomad Replica refuses new roots once its updater's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the updater's account takes real code, and governance can replace the updater
  first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bae47bf29f4e9b1e275c0b427b84c4daa30033a'
  name: UpgradeBeaconProxy
  project: nomad
  code: verified
  code_url: https://etherscan.io/address/0x7f221a1850c12b57fed1f0831dd25399a13b68c2#code
  proxy_of: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  copies: 1
  admin: '0x3009c99d370b780304d2098196f1ebf779a4777a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the updater with setUpdater, through the governance router, before the updater key's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/NomadBase.sol
  line: 135
  has: return (ECDSA.recover(_digest, _signature) == updater);
  says: the update signature is recovered with ECDSA and must equal the stored updater
  for:
  - evidence-1
  - justification
  - what
- id: oz-zero
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: node_modules/@openzeppelin/contracts/cryptography/ECDSA.sol
  lines:
  - 67
  - 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts instead of matching
  for:
  - what
- id: update-req
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  lines:
  - 138
  - 147
  has: committedRoot = _newRoot;
  says: update requires the updater signature and then commits the new root
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  lines:
  - 233
  - 235
  has: function setUpdater(address _updater) external onlyOwner {
  says: the owner can replace the updater
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/NomadBase.sol
  line: 12
  has: '@title NomadBase'
  says: the verified source names Nomad
  for:
  - project
- id: updater
  call: '0x5bae47bf29f4e9b1e275c0b427b84c4daa30033a'
  fn: updater()(address)
  is: '0x4a20554a905fc015da26447c233d7bd99673e192'
  says: the stored updater key at the block
  for:
  - evidence-1
  - what
- id: u-code
  code: '0x4a20554a905fc015da26447c233d7bd99673e192'
  is: empty
  says: the updater's account has no code at the block
  for:
  - evidence-1
- id: state
  call: '0x5bae47bf29f4e9b1e275c0b427b84c4daa30033a'
  fn: state()(uint8)
  is: '1'
  says: the Replica is Active
  for:
  - what
- id: owner
  call: '0x5bae47bf29f4e9b1e275c0b427b84c4daa30033a'
  fn: owner()(address)
  is: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  says: the owner is Nomad's governance router
  for:
  - action
  - evidence-2
  - justification
  - what
- id: in-recovery
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: inRecovery()(bool)
  is: 'true'
  says: the governance router is in recovery mode
  for:
  - evidence-2
- id: rm
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: recoveryManager()(address)
  is: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  says: the recovery manager that acts for the router in recovery
  for:
  - evidence-2
- id: rm-threshold
  call: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  fn: getThreshold()(uint256)
  is: '2'
  says: the recovery manager is a Safe that needs 2 signatures
  for:
  - evidence-2
- id: rm-owners
  call: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  fn: getOwners()(address[])
  is:
  - '0xea24ac04defb338ca8595c3750e20166f3b4998a'
  - '0xde9cfb1216889dee0cab8afb04c63911427659e4'
  - '0xcc20f031b2f06374e4986af33a36bdda55bed21d'
  says: the recovery manager Safe has 3 owners
  for:
  - evidence-2
- id: gov-mod
  source: '0xe9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  file: packages/contracts-core/contracts/governance/GovernanceRouter.sol
  lines:
  - 174
  - 177
  has: msg.sender == recoveryManager || msg.sender == address(this),
  says: in recovery, the recovery manager may call governance actions
  for:
  - evidence-2
  - justification
  - what
- id: gov-exec
  source: '0xe9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  file: packages/contracts-core/contracts/governance/GovernanceRouter.sol
  lines:
  - 250
  - 254
  has: external onlyGovernorOrRecoveryManager {
  says: executeGovernanceActions runs local calls for the governor or recovery manager
  for:
  - action
  - what
- id: gov-local
  source: '0xe9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  file: packages/contracts-core/contracts/governance/GovernanceRouter.sol
  line: 538
  has: (_success, _ret) = _toContract.call(_call.data);
  says: a local governance call is a plain call to the target, such as setUpdater
  for:
  - action
- id: gov-impl
  call: '0x67833a48b3f509d4252ac2c19cd604556ed6c981'
  data: '0x00000000'
  is: '0x000000000000000000000000e9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  says: the governance router's beacon points at the code read above
  for:
  - evidence-2
- id: gov-beacon
  bytecode: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  has: 7f00000000000000000000000067833a48b3f509d4252ac2c19cd604556ed6c981
  says: the governance router is a beacon proxy of that beacon
  for:
  - evidence-2
- id: beacon-const
  bytecode: '0x5bae47bf29f4e9b1e275c0b427b84c4daa30033a'
  has: 7f0000000000000000000000000876dfe4acae0e1c0a43302716483f5752298b71
  says: the proxy's immutable beacon
  for:
  - proxy_of
- id: beacon-impl
  call: '0x0876dfe4acae0e1c0a43302716483f5752298b71'
  data: '0x00000000'
  is: '0x0000000000000000000000007f221a1850c12b57fed1f0831dd25399a13b68c2'
  says: the beacon returns the Replica implementation to any caller but its controller
  for:
  - proxy_of
- id: no-double
  selector: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  fn: doubleUpdate(bytes32,bytes32[2],bytes,bytes)
  absent: true
  says: the implementation has no double-update fraud proof
  for:
  - notes
- id: no-improper
  selector: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  fn: improperUpdate(bytes32,bytes32,bytes)
  absent: true
  says: the implementation has no improper-update fraud proof
  for:
  - notes
- id: set-conf
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  lines:
  - 244
  - 250
  has: confirmAt[_root] = _confirmAt;
  says: the owner can set a root's confirmation time directly
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5bae47bf, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-172, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Nomad Replica proxy (beacon 0x0876…, implementation Replica 0x7f22…68c2). Its code has no doubleUpdate
    or improperUpdate: the only recovery is update(), checked in the same call, so the row''s fraud-proof claim
    does not hold here. Moved to rotate-signer-before-migrating, PQ-17 INFORMATIONAL: signed root updates stop if
    the updater''s account takes real code; the governance router is in recovery and its 2-of-3 Safe can call setUpdater
    (simulated by the refuter), and the owner can also set confirmations directly. Refuter agreed with no objection;
    no correction by the reader.'
- who: "reader-172"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: update compares ECDSA.recover with the stored updater (NomadBase.sol:135); setUpdater is onlyOwner and the owner router in recovery is run by a 2-of-3 Safe; a setter-replaceable key needs no unfixed"
  claims: "d766e573e9319638305400952b294270dc2e40b32e651866ade53ce167aff984"
related: []
---

## What happens

This Nomad Replica accepts a new message root only when the stored updater key signed it with ECDSA. If that key's account takes real code, signed updates fail; an EIP-7702 delegation keeps working. The owner, Nomad's governance router, can replace the key.

## Evidence

- [update](https://etherscan.io/address/0x7f221a1850c12b57fed1f0831dd25399a13b68c2#code) requires the recovered signer to equal the stored updater, an account with no code.
- [setUpdater](https://etherscan.io/address/0x7f221a1850c12b57fed1f0831dd25399a13b68c2#code) is owner-only; the owner, Nomad's governance router, is in recovery mode, run by a 2-of-3 Safe.

## Reviewer notes

### Mechanism

The address is an UpgradeBeaconProxy whose immutable beacon 0x0876dfe4… returns the implementation 0x7f221a18… (Replica). update(oldRoot,newRoot,sig) (Replica.sol 130-149) requires oldRoot == committedRoot and _isUpdaterSignature (NomadBase.sol 126-136), which recovers the signature over homeDomainHash, oldRoot and newRoot with OpenZeppelin ECDSA and compares it with the stored updater; OpenZeppelin's recover reverts when ecrecover returns zero (ECDSA.sol 67-68). On success the new root becomes committedRoot and is confirmable after optimisticSeconds (1,800). Messages are then proven against confirmed roots and processed. Any relayer sends update; the signature is checked in the same call that uses it, so no party has relied on it before the check. setUpdater (Replica.sol 233) is onlyOwner. The owner is the GovernanceRouter proxy 0x3009c99d…; it is in recovery, so executeGovernanceActions (lines 250-279) is callable by the recovery manager 0xda2f881f…, a Safe 1.3.0 with threshold 2 of 3 owners, and _callLocal (531-541) makes the call to setUpdater. At the block the Replica is Active (state 1), its updater 0x4a20554a… has no code and nonce 0 (it signs off chain only), and the current committed root became confirmable at timestamp 1,753,660,115 (2025-07-27).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's claim of a fraud-proof re-check (doubleUpdate, improperUpdate): the implementation this proxy runs has neither selector, and its only recovery is in update(), checked in the same call that uses it, so it is not a signature checked again after others relied on it.
- Ruled out: An ERC-1271 path for an updater with code: _isUpdaterSignature uses ECDSA.recover only (NomadBase.sol 135).
- Ruled out: Unused or closed: the proxy is initialized, state() is 1 (Active), and owner() is set.
- Ruled out: Unset key: updater() returns 0x4a20554a905fc015da26447c233d7bd99673e192, an account with no code at the block.
- Ruled out: The beacon's controller can also upgrade the implementation; that is a second way to change the check, not needed for the rotation.
- Ruled out: A second way to add roots: the owner can set a root's confirmation time directly with setConfirmation (Replica.sol 244-252), so governance can also bypass a stalled updater; the card says signed updates fail, not that roots can never be added.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
