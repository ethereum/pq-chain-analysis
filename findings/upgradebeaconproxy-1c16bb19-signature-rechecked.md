---
id: upgradebeaconproxy-1c16bb19-signature-rechecked
format: 2
title: Bridge replica's fraud proof fails if its updater takes real code
status: confirmed
severity: LOW
justification: A double-update fraud proof fails once the updater's account takes real code; the controller's owner
  can upgrade.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  name: UpgradeBeaconProxy
  code: verified
  code_url: https://etherscan.io/address/0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3#code
  proxy_of: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the implementation through the beacon controller so the fraud proof still works if the updater's
  account takes real code.
evidence_level: source
checks:
- id: sig-recover
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Common.sol
  lines:
  - 182
  - 186
  has: return (ECDSA.recover(_digest, _signature) == updater);
  says: the updater signature is recovered with ECDSA and compared with the stored updater
  for:
  - evidence-1
  - justification
  - what
- id: home-digest
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Common.sol
  lines:
  - 182
  - 184
  has: abi.encodePacked(homeDomainHash(), _oldRoot, _newRoot)
  says: the signed digest binds the home domain and both roots
  for:
  - notes
- id: ecdsa-revert
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 67
  - 68
  has: 'address signer = ecrecover(hash, v, r, s); require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA.recover calls ecrecover and reverts when it returns no address
  for:
  - evidence-2
  - justification
  - what
- id: double-entry
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Common.sol
  lines:
  - 117
  - 122
  has: function doubleUpdate( bytes32 _oldRoot, bytes32[2] calldata _newRoot, bytes calldata _signature, bytes calldata
    _signature2 ) external notFailed
  says: doubleUpdate is a permissionless fraud-proof call, open while the replica is not failed
  for:
  - evidence-2
  - what
- id: double-sigs
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Common.sol
  lines:
  - 123
  - 129
  has: Common._isUpdaterSignature(_oldRoot, _newRoot[0], _signature) && Common._isUpdaterSignature(_oldRoot, _newRoot[1],
    _signature2) && _newRoot[0] != _newRoot[1]
  says: doubleUpdate requires both conflicting roots to recover to the updater
  for:
  - evidence-1
  - evidence-2
  - what
- id: double-fail
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Common.sol
  lines:
  - 123
  - 130
  has: _fail();
  says: when both signatures match and the roots differ, doubleUpdate fails the replica
  for:
  - evidence-2
  - justification
  - what
- id: fail-override
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Replica.sol
  lines:
  - 291
  - 293
  has: _setFailed();
  says: the replica's _fail sets the failed state
  for:
  - what
- id: fail-state
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Common.sol
  lines:
  - 158
  - 160
  has: state = States.Failed;
  says: the failed state is written here by _setFailed
  for:
  - what
- id: update
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Replica.sol
  lines:
  - 119
  - 138
  has: _isUpdaterSignature(_oldRoot, _newRoot, _signature),
  says: update accepts a new root only with the updater's signature on the old and new root
  for:
  - evidence-1
  - what
- id: update-root
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Replica.sol
  lines:
  - 133
  - 136
  has: confirmAt[_newRoot] = block.timestamp + optimisticSeconds;
  says: update sets the new root's confirmation time to now plus optimisticSeconds and makes it committedRoot
  for:
  - evidence-3
  - what
- id: init
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: contracts/Common.sol
  lines:
  - 99
  - 102
  has: updater = _updater;
  says: the updater is written in the initializer
  for:
  - what
- id: init-once
  source: '0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  file: '@openzeppelin/contracts-upgradeable/proxy/Initializable.sol'
  lines:
  - 35
  - 36
  has: 'require(_initializing || _isConstructor() || !_initialized, "Initializable: contract is already initialized");'
  says: the initializer guard rejects a second initialize call
  for:
  - what
- id: proxy-beacon
  bytecode: '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  has: 31beb90ba2399576aa9f3255afb1748f29272f2e
  says: the proxy's code holds its upgrade beacon as an immutable
  for:
  - proxy_of
  - upgradeable
- id: beacon-impl
  call: '0x31beb90ba2399576aa9f3255afb1748f29272f2e'
  data: '0x00000000'
  is: '0x00000000000000000000000030dae25e9ebd644841d1a1ff25e303331b1cdeb3'
  says: the beacon returns the Replica implementation at the block
  for:
  - action
  - proxy_of
  - upgradeable
- id: beacon-code
  bytecode: '0x31beb90ba2399576aa9f3255afb1748f29272f2e'
  has: a8c889d257d9ee02cb957941cd785cfffde5a453
  says: the beacon's code holds its controller, the only caller that can change the implementation
  for:
  - upgradeable
- id: beacon-src
  source: '0x31beb90ba2399576aa9f3255afb1748f29272f2e'
  file: contracts/upgrade/UpgradeBeacon.sol
  lines:
  - 58
  - 76
  has: if (msg.sender != controller) {
  says: only the controller can replace the implementation; other callers get slot zero
  for:
  - upgradeable
- id: beacon-set
  source: '0x31beb90ba2399576aa9f3255afb1748f29272f2e'
  file: contracts/upgrade/UpgradeBeacon.sol
  lines:
  - 86
  - 97
  has: require(implementation != _newImplementation, "!upgrade");
  says: an upgrade stores a different contract as the implementation
  for:
  - upgradeable
- id: ctrl-owner
  call: '0xa8c889d257d9ee02cb957941cd785cfffde5a453'
  fn: owner()(address)
  is: '0x15fA9169F7495162ac52b4A7957c9054097Ab0FF'
  says: the upgrade controller's owner is the governance router
  for:
  - admin
  - justification
  - upgradeable
- id: ctrl-src
  source: '0xa8c889d257d9ee02cb957941cd785cfffde5a453'
  file: contracts/upgrade/UpgradeBeaconController.sol
  lines:
  - 31
  - 47
  has: function upgrade(address _beacon, address _implementation) external onlyOwner
  says: only the controller's owner can call upgrade, which sets the beacon's implementation
  for:
  - action
  - admin
  - justification
  - upgradeable
- id: ctrl-can-upgrade
  call: '0xa8c889d257d9ee02cb957941cd785cfffde5a453'
  fn: upgrade(address,address)()
  args:
  - '0x31beb90ba2399576aa9f3255afb1748f29272f2e'
  - '0x6cb33f78707d6dd2e317eb1b26591d1e524285e4'
  from: '0x15fA9169F7495162ac52b4A7957c9054097Ab0FF'
  is: []
  says: the controller's owner can replace this beacon's implementation with a hypothetical contract
  for:
  - action
  - admin
  - justification
  - upgradeable
- id: ctrl-upgrade-random
  call: '0xa8c889d257d9ee02cb957941cd785cfffde5a453'
  fn: upgrade(address,address)()
  args:
  - '0x31beb90ba2399576aa9f3255afb1748f29272f2e'
  - '0x6cb33f78707d6dd2e317eb1b26591d1e524285e4'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot upgrade the beacon
  for:
  - upgradeable
- id: router-code
  code: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  is: contract
  says: the controller's owner is a contract
  for:
  - admin
  - upgradeable
- id: router-beacon-impl
  call: '0x6cb33f78707d6dd2e317eb1b26591d1e524285e4'
  data: '0x00000000'
  is: '0x00000000000000000000000016a2d238d35e51dd41cf101dbb536e2cb9e233da'
  says: the owner is an UpgradeBeaconProxy running the verified GovernanceRouter
  for:
  - admin
  - upgradeable
- id: router-xcm
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: xAppConnectionManager()(address)
  is: '0xC9e581Cd4fF6533f5ccBA4Dc5d5f642B8b658B93'
  says: the governance router names the connection manager that enrolls this replica
  for:
  - admin
  - upgradeable
- id: router-govdomain
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: governorDomain()(uint32)
  is: 1667591279
  says: the governance router's governor is remote, on domain 1667591279
  for:
  - admin
  - upgradeable
- id: router-governor
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: governor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no local governor is set
  for:
  - admin
- id: router-celo
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: routers(uint32)(bytes32)
  args:
  - 1667591279
  is: '0x0000000000000000000000004786682d0c9ab0217497a620125ad2888684c676'
  says: the governor router on the governor domain is 0x4786682d
  for:
  - admin
  - upgradeable
- id: celo-replica-state
  call: '0x631bedf647dab74fc667d65d1f229d2361809413'
  fn: state()(uint8)
  is: 1
  says: the Celo replica that delivers governance messages is active
  for:
  - admin
  - upgradeable
- id: celo-is-replica
  call: '0xc9e581cd4ff6533f5ccba4dc5d5f642b8b658b93'
  fn: isReplica(address)(bool)
  args:
  - '0x631bedf647dab74fc667d65d1f229d2361809413'
  is: true
  says: the connection manager accepts the Celo replica
  for:
  - admin
  - upgradeable
- id: router-recovery
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: recoveryManager()(address)
  is: '0x2bB2a5A724170357cb691841F40d26A950d8C33D'
  says: the governance router's recovery manager is a contract
  for:
  - admin
  - upgradeable
- id: safe-threshold
  call: '0x2bb2a5a724170357cb691841f40d26a950d8c33d'
  fn: getThreshold()(uint256)
  is: 4
  says: the recovery manager Safe needs 4 signatures
  for:
  - admin
  - upgradeable
- id: safe-nonce
  call: '0x2bb2a5a724170357cb691841f40d26a950d8c33d'
  fn: nonce()(uint256)
  is: 2
  says: the recovery manager Safe has executed 2 transactions
  for:
  - admin
- id: router-timelock
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: recoveryTimelock()(uint256)
  is: 1209600
  says: recovery starts 14 days after the recovery manager initiates it
  for:
  - admin
  - upgradeable
- id: router-init
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: initiateRecoveryTimelock()()
  from: '0x2bB2a5A724170357cb691841F40d26A950d8C33D'
  is: []
  says: the recovery manager Safe can start the recovery timelock
  for:
  - admin
  - upgradeable
- id: router-init-random
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: initiateRecoveryTimelock()()
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '! called by recovery manager'
  says: another caller cannot start the recovery timelock
  for:
  - admin
- id: router-inrecovery
  call: '0x15fa9169f7495162ac52b4a7957c9054097ab0ff'
  fn: inRecovery()(bool)
  is: false
  says: recovery is not active at the block
  for:
  - notes
- id: router-handle-src
  source: '0x16a2d238d35e51dd41cf101dbb536e2cb9e233da'
  file: contracts/governance/GovernanceRouter.sol
  lines:
  - 194
  - 209
  has: function handle( uint32 _origin, bytes32 _sender, bytes memory _message ) external override onlyReplica onlyGovernorRouter(_origin,
    _sender)
  says: handle accepts a message only from a replica and the governor router
  for:
  - action
  - admin
  - upgradeable
- id: router-dispatch-src
  source: '0x16a2d238d35e51dd41cf101dbb536e2cb9e233da'
  file: contracts/governance/GovernanceRouter.sol
  lines:
  - 439
  - 449
  has: (_success, _ret) = _toContract.call(_call.data);
  says: a governance call is an arbitrary low-level call, so it can call upgrade on the controller
  for:
  - action
  - admin
  - upgradeable
- id: router-calllocal-src
  source: '0x16a2d238d35e51dd41cf101dbb536e2cb9e233da'
  file: contracts/governance/GovernanceRouter.sol
  lines:
  - 215
  - 222
  has: function callLocal(GovernanceMessage.Call[] calldata _calls) external onlyGovernorOrRecoveryManager
  says: the recovery manager can dispatch local calls while in recovery
  for:
  - action
  - upgradeable
- id: router-recovery-mod
  source: '0x16a2d238d35e51dd41cf101dbb536e2cb9e233da'
  file: contracts/governance/GovernanceRouter.sol
  lines:
  - 143
  - 153
  has: require( msg.sender == recoveryManager, "! called by recovery manager" );
  says: in recovery the recovery manager, not the governor, dispatches local calls
  for:
  - upgradeable
- id: router-init-src
  source: '0x16a2d238d35e51dd41cf101dbb536e2cb9e233da'
  file: contracts/governance/GovernanceRouter.sol
  lines:
  - 343
  - 352
  has: function initiateRecoveryTimelock() external onlyNotInRecovery onlyRecoveryManager
  says: the recovery manager starts the timelock, which only it can do
  for:
  - upgradeable
- id: router-inrec-src
  source: '0x16a2d238d35e51dd41cf101dbb536e2cb9e233da'
  file: contracts/governance/GovernanceRouter.sol
  lines:
  - 370
  - 375
  has: return _recoveryInitiated && _recoveryActive;
  says: recovery is active once recoveryActiveAt has passed
  for:
  - notes
- id: updater
  call: '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  fn: updater()(address)
  is: '0xBD8F71581478e67cE512F980a29266d500EBEA79'
  says: the stored updater at the block
  for:
  - notes
- id: updater-code
  code: '0xbd8f71581478e67ce512f980a29266d500ebea79'
  is: empty
  says: the updater's account has no code at the block
  for:
  - notes
- id: updater-nonce
  nonce: '0xbd8f71581478e67ce512f980a29266d500ebea79'
  is: 0
  says: the updater has never sent a transaction
  for:
  - notes
- id: state
  call: '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  fn: state()(uint8)
  is: 1
  says: the replica is Active at the block
  for:
  - what
- id: committed
  call: '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  fn: committedRoot()(bytes32)
  is: '0xaf0222f9edc21eea3b7bf28d00223aedb6f600bde9e4af7b972f784b10b86770'
  says: the committed root at the block
  for:
  - evidence-3
  - what
- id: confirm-time
  call: '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  fn: confirmAt(bytes32)(uint256)
  args:
  - '0xaf0222f9edc21eea3b7bf28d00223aedb6f600bde9e4af7b972f784b10b86770'
  is: 1637705116
  says: the committed root's confirmation time is 2021-11-23 22:05:16 UTC
  for:
  - evidence-3
  - what
- id: optimistic
  call: '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  fn: optimisticSeconds()(uint256)
  is: 1800
  says: a new root waits 1,800 seconds before it is acceptable
  for:
  - evidence-3
  - what
- id: remote-domain
  call: '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  fn: remoteDomain()(uint32)
  is: 1886350457
  says: the replica processes messages from domain 1886350457
  for:
  - evidence-3
- id: cm-map
  call: '0xc9e581cd4ff6533f5ccba4dc5d5f642b8b658b93'
  fn: domainToReplica(uint32)(address)
  args:
  - 1886350457
  is: '0x1C16Bb192c82454B2DF839Ffe79670C49BDFb584'
  says: the connection manager maps domain 1886350457 to this replica
  for:
  - evidence-3
- id: cm-is-replica
  call: '0xc9e581cd4ff6533f5ccba4dc5d5f642b8b658b93'
  fn: isReplica(address)(bool)
  args:
  - '0x1c16bb192c82454b2df839ffe79670c49bdfb584'
  is: true
  says: the connection manager accepts this address as a replica
  for:
  - notes
- id: cm-owner
  call: '0xc9e581cd4ff6533f5ccba4dc5d5f642b8b658b93'
  fn: owner()(address)
  is: '0x15fA9169F7495162ac52b4A7957c9054097Ab0FF'
  says: the governance router owns the connection manager
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for real code and lets only the signer's own code vouch
  for:
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c16bb19, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: UpgradeBeaconProxy 0x1c16 behind beacon 0x31beb90b -> verified Replica 0x30dae25e. update() and doubleUpdate()
    recover the stored updater''s ECDSA signature; doubleUpdate() is a fraud proof that fails the replica when two
    conflicting roots recover to the updater. A real updater account makes recovery empty and the proof revert;
    the beacon controller''s owner (GovernanceRouter 0x15fa via Celo governor or 4-of-7 Safe after 14-day timelock)
    can upgrade, so LOW. Refuter agreed. Reworded non-public check and reviewer notes per lead.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the Replica's doubleUpdate fraud proof reverts when the updater has real code, and the beacon controller's owner can upgrade; PQ-15 LOW liveness fits."
  claims: "0f5a8e941f83b6c9b2626bfb7eaf871fee116f68de87abb22ad0a0e172961592"
related: []
---

## What happens

This bridge replica takes roots only from its updater's ECDSA signature; it can be failed with two conflicting signed roots. If the updater's account takes real code, recovery returns no address; the fraud proof reverts and the replica cannot be failed. Its last root update was in November 2021.

## Evidence

- The [implementation](https://etherscan.io/address/0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3#code) recovers the signer with ECDSA and compares it with the stored updater in update and doubleUpdate.
- [doubleUpdate](https://etherscan.io/address/0x30dae25e9ebd644841d1a1ff25e303331b1cdeb3#code) fails the replica when two conflicting roots recover to the updater; the recovery reverts when no address comes back; an EIP-7702 delegation still recovers.
- The [connection manager](https://etherscan.io/address/0xc9e581cd4ff6533f5ccba4dc5d5f642b8b658b93#code) maps domain 1886350457 to this replica; its last root update was in November 2021.

## Reviewer notes

### Mechanism

UpgradeBeaconProxy: beacon 0x31beb90b... returns the verified Replica implementation 0x30dae25e... at the block. update (Replica.sol 119-138) needs _oldRoot == committedRoot and _isUpdaterSignature (Common.sol 177-187), which eth-signs keccak256(homeDomainHash(), _oldRoot, _newRoot) and compares ECDSA.recover with updater. ECDSA.recover reverts on address(0) (ECDSA.sol 53-71). doubleUpdate (Common.sol 117-131, external, notFailed) checks two new roots from one old root and, if both recover to updater and differ, calls _fail() (Replica.sol 291-293) setting state = Failed (Common.sol 158-160). updater is written only in __Common_initialize (Common.sol 99-102, Initializable.sol 35-49; slot 0: _initialized = 1, state = 1 Active). Under EIP-8151 ecrecover returns no address for real code, so doubleUpdate reverts and the replica cannot be failed. updater is an EOA (no code, nonce 0). confirmAt(committedRoot) 1637705116 and optimisticSeconds 1800 date the last update to 2021-11-23. Admin: controller 0xa8c889d2... (onlyOwner) is owned by GovernanceRouter proxy 0x15fA9169... (impl 0x16a2d238...); its connection manager 0xC9e581... maps domain 1886350457 here. Governor is remote (domain 1667591279, router 0x4786682d...); handle dispatches local calls (194-209, 439-449). recoveryManager 0x2bB2a5A7... (4-of-7 Safe) can initiateRecoveryTimelock (14 days, 343-352) then callLocal (215-222).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the updater: neither isValidSignature selector is in the code, and _isUpdaterSignature compares ECDSA.recover only.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas; no replay is on record.
- Ruled out: the key absent or dead: updater() is 0xBD8F71581478e67cE512F980a29266d500EBEA79, no code and nonce 0 at the block.
- Ruled out: the path closed: state() is 1 (Active), so doubleUpdate passes notFailed, and isReplica() is true.
- Ruled out: a setter for the updater: updater is written only in __Common_initialize (Common.sol 99-102), behind the initializer guard (Initializable.sol 35-49; slot 0 _initialized = 1).
- Ruled out: the signer taking the evidence back without migrating: there is no cancel function; doubleUpdate accepts any two conflicting roots the updater signed.
- Ruled out: another way to fail the replica: _setFailed is called only from Replica._fail (Replica.sol 291-293), itself called only by doubleUpdate (Common.sol 128).
- Ruled out: the amended EIP-8151 vouch: only the updater's own code can vouch, and the updater gains when the proof fails; warming changes only the price.
- Ruled out: dormancy as closure: the last root update was in November 2021, but the updater is a live key (no code, nonce 0) and state is Active.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
