---
id: upgradebeaconproxy-07b5b57b-signer-upgrade-only
format: 2
title: Replica stops accepting Celo updates if its updater account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the updater account takes real code; then only a governance upgrade restores
  updates.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07b5b57b08202294e657d51eb453a189290f6385'
  name: UpgradeBeaconProxy
  code: verified
  code_url: https://etherscan.io/address/0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04#code
  proxy_of: '0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04'
  copies: 1
  upgradeable: 'yes'
  admin: '0x42303634f37956687fb7ff2c6146ac842481a052'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the replica through governance so its updater key can be replaced, before that key's account moves
  to real code.
evidence_level: source
checks:
- id: beaconimm
  bytecode: '0x07b5b57b08202294e657d51eb453a189290f6385'
  has: 10a432946e24c49866c243a13be7205b3ef929ee
  says: the proxy's code holds its upgrade beacon 0x10a4…29ee as an immutable
  for:
  - evidence-2
  - proxy_of
  - what
- id: impl
  storage: '0x10a432946e24c49866c243a13be7205b3ef929ee'
  slot: 0
  is: '0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04'
  says: the beacon stores implementation 0xfc40…9e04 in slot 0, which it returns to the proxy
  for:
  - proxy_of
  - what
- id: beaconctl
  bytecode: '0x10a432946e24c49866c243a13be7205b3ef929ee'
  has: bb6d6333fafd2cae7ef4c5efbf8f048f2f109d1b
  says: the beacon's code holds its controller 0xbb6d…9d1b, the only caller that can set the implementation
  for:
  - action
  - admin
  - evidence-2
  - upgradeable
- id: ctlupgrade
  source: '0xbb6d6333fafd2cae7ef4c5efbf8f048f2f109d1b'
  file: contracts/upgrade/UpgradeBeaconController.sol
  lines:
  - 31
  - 33
  has: onlyOwner
  says: the controller's upgrade function is owner-only
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
- id: ctlowner
  call: '0xbb6d6333fafd2cae7ef4c5efbf8f048f2f109d1b'
  fn: owner()(address)
  is: '0x42303634f37956687fb7ff2c6146ac842481a052'
  says: the controller's owner is the governance router
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
- id: governor
  call: '0x42303634f37956687fb7ff2c6146ac842481a052'
  fn: governor()(address)
  is: '0x5fa96b622d1f4e920b92040c10fa297ca496ad37'
  says: the governance router's governor is 0x5Fa9…ad37
  for:
  - action
  - evidence-2
- id: threshold
  call: '0x5fa96b622d1f4e920b92040c10fa297ca496ad37'
  fn: getThreshold()(uint256)
  is: 3
  says: the governor is a Safe with threshold 3 (of the 7 owners getOwners returns)
  for:
  - evidence-2
- id: calllocal
  source: '0xdfb2a95900d6b7c8aa95f2e46563a5fcfb5505a1'
  file: contracts/governance/GovernanceRouter.sol
  lines:
  - 215
  - 217
  has: onlyGovernorOrRecoveryManager
  says: the governor can make the router call local contracts, such as the controller
  for:
  - action
  - evidence-2
- id: norecovery
  call: '0x42303634f37956687fb7ff2c6146ac842481a052'
  fn: inRecovery()(bool)
  is: false
  says: the router is not in recovery, so the governor holds callLocal
  for:
  - evidence-2
- id: open
  source: '0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04'
  file: contracts/Replica.sol
  lines:
  - 119
  - 123
  has: external notFailed {
  says: update has no caller check, only the notFailed state guard
  for:
  - evidence-1
  - what
- id: sig
  source: '0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04'
  file: contracts/Common.sol
  line: 186
  has: return (ECDSA.recover(_digest, _signature) == updater);
  says: the update signature is recovered with ECDSA and compared with the stored updater
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04'
  file: contracts/Common.sol
  lines:
  - 99
  - 100
  has: updater = _updater;
  says: the updater is written in the initializer
  for:
  - evidence-1
  - what
- id: nosetter
  selector: '0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04'
  fn: setUpdater(address)
  absent: true
  says: the implementation has no setUpdater function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ozzero
  source: '0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts instead of matching
  for:
  - what
- id: updater
  call: '0x07b5b57b08202294e657d51eb453a189290f6385'
  fn: updater()(address)
  is: '0xdb2091535eb0ee447ce170ddc25204fea822dd81'
  says: the stored updater
  for:
  - evidence-1
- id: updcode
  code: '0xdb2091535eb0ee447ce170ddc25204fea822dd81'
  is: empty
  says: the updater account has no code at the block
  for:
  - notes
- id: root
  call: '0x07b5b57b08202294e657d51eb453a189290f6385'
  fn: committedRoot()(bytes32)
  is: '0x4530947630a83abe21142928d1ce3f6abb272cd1f1bd1174ea9c8b456b5c2e05'
  says: the latest committed root
  for:
  - evidence-3
- id: confirm
  call: '0x07b5b57b08202294e657d51eb453a189290f6385'
  fn: confirmAt(bytes32)(uint256)
  args:
  - '0x4530947630a83abe21142928d1ce3f6abb272cd1f1bd1174ea9c8b456b5c2e05'
  is: 1790015615
  says: the latest root becomes confirmable at 1,790,015,615
  for:
  - evidence-3
- id: optimistic
  call: '0x07b5b57b08202294e657d51eb453a189290f6385'
  fn: optimisticSeconds()(uint256)
  is: 10800
  says: a root becomes confirmable 10,800 seconds after its update, so the last update was at 1,790,004,815 (2026-09-21)
  for:
  - evidence-3
- id: isreplica
  call: '0xcec158a719d11005bd9339865965bed938beafa3'
  fn: isReplica(address)(bool)
  args:
  - '0x07b5b57b08202294e657d51eb453a189290f6385'
  is: true
  says: the connection manager accepts messages from this replica
  for:
  - evidence-3
- id: domreplica
  call: '0xcec158a719d11005bd9339865965bed938beafa3'
  fn: domainToReplica(uint32)(address)
  args:
  - 1667591279
  is: '0x07b5b57b08202294e657d51eb453a189290f6385'
  says: this is the connection manager's replica for domain 1667591279 (Celo)
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07b5b57b, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-172, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Optics Replica proxy (beacon 0x10a4…29ee, implementation 0xfc40…9e04) taking Celo roots. update()
    accepts a root only when ECDSA recovers the stored updater 0xdb20…dd81, an account without code; no function
    replaces the updater and there is no ERC-1271 path, so only a governance beacon upgrade (router 0x4230…a052
    under a 3-of-7 Safe, not in recovery) changes it. PQ-17 INFORMATIONAL, unfixed: third-party (relayers submit
    updates). Refuter agreed with no objection; no correction by the reader. This card also carries the address''s
    signature-rechecked row.'
- who: "reader-172"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: update is open (Replica.sol:119-123), compares ECDSA.recover with an updater set only in the initializer, no setUpdater; upgrade via controller/router/3-of-7 Safe; unfixed: third-party fits the ruling"
  claims: "8864e4b59f505b719a5402b61d2062268830909c80adaa89727542702e1c02ef"
related: []
---

## What happens

This replica accepts new message roots from Celo only with an ECDSA signature of one stored updater key, which only an upgrade can replace. Anyone may relay an update, so if the updater account takes real code, a relayer cannot make it vouch: updates fail and inbound messages stall.

## Evidence

- [update](https://etherscan.io/address/0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04#code) is open to anyone and needs a signature that recovers to the stored updater; no function sets the updater again.
- Its [upgrade beacon](https://etherscan.io/address/0x10a432946e24c49866c243a13be7205b3ef929ee) is changed by a controller owned by a governance router that a 3-of-7 Safe directs.
- Its last root was committed on 2026-09-21, and the bridge's [connection manager](https://etherscan.io/address/0xcec158a719d11005bd9339865965bed938beafa3) lists it as the replica for Celo.

## Reviewer notes

### Mechanism

The address is an UpgradeBeaconProxy whose immutable beacon 0x10a4…29ee returns implementation 0xfc40…9e04, an Optics Replica (Celo Labs) for remote domain 1667591279 (Celo) on local domain 6648936 (Ethereum). update(oldRoot,newRoot,signature) has no caller check (only notFailed); it requires oldRoot == committedRoot and Common._isUpdaterSignature, which hashes homeDomainHash, oldRoot and newRoot as an eth-signed message and compares OpenZeppelin ECDSA.recover with the stored updater (0xDB20…dd81). The updater is written only in __Common_initialize (an initializer); the implementation has no setUpdater. OZ recover reverts on a zero result, so an empty recovery under EIP-8151 makes update revert rather than pass. The beacon's immutable controller 0xbb6d…9d1b changes the implementation through upgrade(), onlyOwner; its owner is the GovernanceRouter 0x4230…A052, whose callLocal is open to the governor (a 3-of-7 Safe 0x5Fa9…ad37) while not in recovery (recoveryActiveAt 0). confirmAt[committedRoot] = 1,790,015,615, minus optimisticSeconds 10,800 gives the last update at 1,790,004,815 (2026-09-21 UTC).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the updater: _isUpdaterSignature only compares the ECDSA result (Common.sol line 186).
- Ruled out: an unused implementation: this proxy is initialized (state 1, Active), committed a root on 2026-09-21 and is the Celo replica of the connection manager.
- Ruled out: a key already with code: the updater 0xDB20…dd81 has no code and nonce 0 at the block; it signs off chain and is presumed live.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: doubleUpdate (Common.sol lines 117-131) rechecks two updater signatures as a fraud proof; that is a separate issue (signature-rechecked) for the reader to link, not folded here.
- Ruled out: a second path: the connection manager's owner (the same governance router) can enroll a new replica deployment with ownerEnrollReplica, which is also governance action, not a key setter on this contract.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
