---
id: upgradebeaconproxy-07b5b57b-signer-upgrade-only
format: 2
title: "Transfers from Celo stay locked if this bridge's one updater key takes real code"
status: confirmed
severity: HIGH
justification: "Transfers on their way from Celo would be stuck: only the updater's key confirms them, unless governance upgrades."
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
impact: funds-locked
unfixed: third-party
action: "Upgrade the replica through governance so its updater key can be replaced, before that key's account takes real code."
evidence_level: source
checks:
- id: router-manager
  call: "0x6a39909e805a3eadd2b61fff61147796ca6abb47"
  fn: "xAppConnectionManager()(address)"
  is: "0xcec158a719d11005bd9339865965bed938beafa3"
  says: "the token bridge takes messages only from replicas that this connection manager lists"
  for: [what, justification, notes]
- id: router-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6a39909e805a3eadd2b61fff61147796ca6abb47"]
  is: "112418998785"
  says: "the token bridge holds 112,419 USDT"
  for: [what, notes]
- id: router-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6a39909e805a3eadd2b61fff61147796ca6abb47"]
  is: "100346354731"
  says: "and 100,346 USDC"
  for: [what, notes]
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
- id: safe-owners
  call: "0x5fa96b622d1f4e920b92040c10fa297ca496ad37"
  fn: "getOwners()(address[])"
  is: ["0x7d7cd2ed526f99d05a05a93ccf42c1addbe78552", "0x63c079444e07d82d33399de7d56d6e48740494c7", "0x5c95fed053997f30b7aa69979c208a5d15479f5d", "0x229d3a236158482728f1dc107e3b01514053307b", "0xbcd15f82ae461335257d0851a18948784cf79e9d", "0xb98e1f5358cd8a285a34ae59898309baa2e2e712", "0x07f5bfe05c5c4bf4a86af7baf667e3737a3ba18f"]
  says: "the Safe's seven owners"
  for: [action, justification, notes]
- id: safe-owner-1
  code: "0x7d7cd2ed526f99d05a05a93ccf42c1addbe78552"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-2
  code: "0x63c079444e07d82d33399de7d56d6e48740494c7"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-3
  code: "0x5c95fed053997f30b7aa69979c208a5d15479f5d"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-4
  code: "0x229d3a236158482728f1dc107e3b01514053307b"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-6
  code: "0xb98e1f5358cd8a285a34ae59898309baa2e2e712"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-7
  code: "0x07f5bfe05c5c4bf4a86af7baf667e3737a3ba18f"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: old-roots
  source: "0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04"
  file: contracts/Replica.sol
  lines: [241, 247]
  has: "return block.timestamp >= _time;"
  says: "a transfer under a root the updater signed before still goes through"
  for: [what, notes]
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
- who: "skylenet:T-01a2bf91-99cb-70cb-8be2-5f00e3de5956, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Updater ECDSA/initializer/no-setter, beacon/controller/governance 3-of-7 Safe checks, and old-roots (signed roots still pass; card's 'hasn't confirmed yet' excludes them) settle the lock."
  claims: "a3546dcb52076e9de518881e1abdd69d5f0642f12222ce14d2fa807becad579a"
related: []
---

## What happens

The Optics token bridge pays out transfers from Celo only after this replica confirms them, on the ECDSA signature of one stored updater key. If that key's account takes real code, transfers it hasn't confirmed yet wait until governance upgrades the replica; no function replaces the key.

## Evidence

- [update](https://etherscan.io/address/0xfc4060e4fd5979f848b8edc8505d2f89d83b9e04#code) is open to anyone and needs a signature that recovers to the stored updater; no function sets the updater again.
- Its [upgrade beacon](https://etherscan.io/address/0x10a432946e24c49866c243a13be7205b3ef929ee) is changed by a controller owned by a governance router that a 3-of-7 Safe directs.
- Its last root was committed on 2026-09-21, and the bridge's [connection manager](https://etherscan.io/address/0xcec158a719d11005bd9339865965bed938beafa3) lists it as the replica for Celo.

## Reviewer notes

### Mechanism

The address is an UpgradeBeaconProxy whose immutable beacon 0x10a4…29ee returns implementation 0xfc40…9e04, an Optics Replica (Celo Labs) for remote domain 1667591279 (Celo) on local domain 6648936 (Ethereum). update(oldRoot,newRoot,signature) has no caller check (only notFailed); it requires oldRoot == committedRoot and Common._isUpdaterSignature, which hashes homeDomainHash, oldRoot and newRoot as an eth-signed message and compares OpenZeppelin ECDSA.recover with the stored updater (0xDB20…dd81). The updater is written only in __Common_initialize (an initializer); the implementation has no setUpdater. OZ recover reverts on a zero result, so an empty recovery under EIP-8151 makes update revert rather than pass. The beacon's immutable controller 0xbb6d…9d1b changes the implementation through upgrade(), onlyOwner; its owner is the GovernanceRouter 0x4230…A052, whose callLocal is open to the governor (a 3-of-7 Safe 0x5Fa9…ad37) while not in recovery (recoveryActiveAt 0). confirmAt[committedRoot] = 1,790,015,615, minus optimisticSeconds 10,800 gives the last update at 1,790,004,815 (2026-09-21 UTC). Reader, from a search of the internal calls this replica has made and of the calls to the bridge's connection manager in blocks 12,000,000 to 26,730,000: one router, the token bridge 0x6a39909e. It holds users' money, such as 112,419 USDT and 100,346 USDC at the block. Governance can upgrade the replica or enroll another one, and only it prevents the lock: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the updater: _isUpdaterSignature only compares the ECDSA result (Common.sol line 186).
- Still passes: a transfer under a root signed before (`old-roots`). Only later ones wait.
- In use: initialized (state 1, Active), and the connection manager's replica for Celo.
- Ruled out: a key already with code: the updater 0xDB20…dd81 has none, and nonce 0.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas.
- Ruled out: doubleUpdate (Common.sol lines 117-131) rechecks two updater signatures as a fraud proof; that is a separate issue (signature-rechecked).
- Ruled out: a second path: the connection manager's owner (the same governance router) can enroll a new replica deployment with ownerEnrollReplica, which is also governance action, not a key setter on this contract.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: INFORMATIONAL to HIGH: transfers from Celo wait on one fixed key, and only governance's upgrade frees them (the census's rule on #6055, #6070).
- 2026-12-28: rated by its reader, the token bridge 0x6a39909e, named from a search with what it holds (the census on #6097); HIGH stays.
- 2026-12-28: Safe owners read (#6034).
- 2026-12-29: says that transfers under a signed root still pass (batch 24, #6034).
