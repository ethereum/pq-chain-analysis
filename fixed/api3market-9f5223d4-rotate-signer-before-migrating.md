---
id: api3market-9f5223d4-rotate-signer-before-migrating
format: 2
title: Api3Market signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can replace a signer that takes real code; a real registration already fails at its sender's
  gas limit.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  name: Api3Market
  project: api3
  code: verified
  code_url: https://etherscan.io/address/0x9f5223d4a93a771d178992078db1abe421dd4218#code
  copies: 1
  upgradeable: 'no'
  admin: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner replace any signer with setSigners before its account takes real code; setHash stays open
  to the owner.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  lines:
  - 149
  - 183
  has: signers[ind] = ECDSA.recover(
  says: each signature is recovered with OpenZeppelin ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  lines:
  - 185
  - 188
  has: signersHash == keccak256(abi.encodePacked(signers)),
  says: the recovered signers must hash to the stored signer list hash
  for:
  - evidence-1
  - justification
  - what
- id: store
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  line: 189
  has: 'hashes[hashType] = Hash({value: hashValue, timestamp: hashTimestamp});'
  says: registerHash stores the accepted hash and timestamp
  for:
  - what
- id: no-1271
  bytecode: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
- id: setter
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  lines:
  - 86
  - 89
  has: external override onlyOwner
  says: setSigners is callable only by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  line: 100
  has: hashTypeToSignersHash[hashType] = keccak256(abi.encodePacked(signers));
  says: setSigners stores the hash of the new signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sethash
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  lines:
  - 108
  - 111
  has: external override onlyOwner
  says: setHash is callable only by the owner
  for:
  - action
  - evidence-2
  - what
- id: sethash-write
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  line: 112
  has: 'hashes[hashType] = Hash({value: hashValue, timestamp: block.timestamp});'
  says: setHash writes the hash directly without signatures
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: owner()(address)
  is: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  says: the contract owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: forward
  selector: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  fn: forwardCall(address,bytes)
  says: the owner contract can forward a call to setSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fwd-owner
  call: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  fn: owner()(address)
  is: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  says: the forwarder's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: getThreshold()(uint256)
  is: 4
  says: the forwarder's owner is a Safe with threshold 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-owners
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: getOwners()(address[])
  is:
  - '0x42a18bab999803bba3c7186dc725e567ed28d955'
  - '0x80efdd3bb15f2108c407049c5575490858800d47'
  - '0x56afb8383b3e8db331e711e1183f195ced7b9faf'
  - '0x5b2962121b4334fe563f7062fea975f51313ede3'
  - '0x09dea15d4e1f82787e181f23788dc3f4b3d3dae4'
  - '0xd5f40ee4015a3c4e2708dd74c40884fb65e8ab34'
  - '0x433171908d5bab4ac0e860c64d1333f51a310321'
  - '0xd852ac3f736401d94752e37129aa61da035ab58b'
  says: the Safe has eight owners
  for:
  - notes
- id: safe-version
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Safe's version is 1.3.0
  for:
  - notes
- id: mgmt-type
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: DAPI_MANAGEMENT_MERKLE_ROOT_HASH_TYPE()(bytes32)
  is: '0xcd676a905964d883a29e415be05e315d1a704749c79ecc7f0f7001ab741c6aaa'
  says: the dAPI management Merkle root hash type
  for:
  - evidence-3
  - what
- id: pricing-type
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: DAPI_PRICING_MERKLE_ROOT_HASH_TYPE()(bytes32)
  is: '0xb8372cdc8d95100f945b32f22f51cac1a1084a864bf8b8f1c249e5e9221dbc72'
  says: the dAPI pricing Merkle root hash type
  for:
  - evidence-3
  - what
- id: mgmt-signers
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: hashTypeToSignersHash(bytes32)(bytes32)
  args:
  - '0xcd676a905964d883a29e415be05e315d1a704749c79ecc7f0f7001ab741c6aaa'
  is: '0x88fd764a57276efa276c4b38499b20de1e15b97c86b919dea417ce426bb8560a'
  says: a signer list hash is stored for the dAPI management type
  for:
  - evidence-3
  - what
- id: pricing-signers
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: hashTypeToSignersHash(bytes32)(bytes32)
  args:
  - '0xb8372cdc8d95100f945b32f22f51cac1a1084a864bf8b8f1c249e5e9221dbc72'
  is: '0x4d1f8fba803a2ace2727983164c74e46a69d2447af89f8f74a764e5ffdd86163'
  says: a signer list hash is stored for the dAPI pricing type
  for:
  - evidence-3
  - what
- id: mgmt-root
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: hashes(bytes32)(bytes32,uint256)
  args:
  - '0xcd676a905964d883a29e415be05e315d1a704749c79ecc7f0f7001ab741c6aaa'
  is:
  - '0xe9d886415a8290792b92802cea335807d81176d0973beef336c7819310e96458'
  - 1730791464
  says: the dAPI management Merkle root and timestamp at the block
  for:
  - evidence-3
  - what
- id: pricing-root
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: hashes(bytes32)(bytes32,uint256)
  args:
  - '0xb8372cdc8d95100f945b32f22f51cac1a1084a864bf8b8f1c249e5e9221dbc72'
  is:
  - '0xad0830075fb2d3895bf3e2c8444742ef3a4b7a3f2efc2d4416d70b0d70de7b52'
  - 1730792465
  says: the dAPI pricing Merkle root and timestamp at the block
  for:
  - evidence-3
  - what
- id: url-signers
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: hashTypeToSignersHash(bytes32)(bytes32)
  args:
  - '0x4d4c5e25dadfadeadd1355cb9cd4ce1833d8889a8d49ff28fb0a7d7e10079968'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signed API URL type has no signer list hash
  for:
  - notes
- id: url-root
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: hashes(bytes32)(bytes32,uint256)
  args:
  - '0x4d4c5e25dadfadeadd1355cb9cd4ce1833d8889a8d49ff28fb0a7d7e10079968'
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  says: the signed API URL type has no root
  for:
  - notes
- id: use-mgmt
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/api3-server-v1/Api3Market.sol
  lines:
  - 1152
  - 1156
  has: hashes[DAPI_MANAGEMENT_MERKLE_ROOT_HASH_TYPE].value ==
  says: buySubscription requires the management root to match the stored hash
  for:
  - what
- id: use-pricing
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/api3-server-v1/Api3Market.sol
  lines:
  - 1171
  - 1175
  has: hashes[DAPI_PRICING_MERKLE_ROOT_HASH_TYPE].value ==
  says: buySubscription requires the pricing root to match the stored hash
  for:
  - what
- id: oz-recover
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/vendor/@openzeppelin/contracts@4.9.5/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: ecrecover returning no address is treated as an invalid signature
  for:
  - evidence-1
  - what
- id: oz-throw
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/vendor/@openzeppelin/contracts@4.9.5/utils/cryptography/ECDSA.sol
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: ECDSA.recover reverts on an invalid signature
  for:
  - evidence-1
  - what
- id: code
  code: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  is: contract
  bytes: 23492
  says: the address has 23,492 bytes of code at the block
  for:
  - notes
- id: impl-slot
  storage: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot holds no address
  for:
  - upgradeable
- id: admin-slot
  storage: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot holds no address
  for:
  - upgradeable
- id: beacon-slot
  storage: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot holds no address
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code holds no upgradeTo selector
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code holds no upgradeToAndCall selector
  for:
  - upgradeable
- id: airseeker
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: airseekerRegistry()(address)
  is: '0x563876914aa51f905c48045da896951742d3ea1a'
  says: the AirseekerRegistry this contract deployed
  for:
  - notes
- id: reg-owner
  call: '0x563876914aa51f905c48045da896951742d3ea1a'
  fn: owner()(address)
  is: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  says: the registry's owner is this contract
  for:
  - notes
- id: active-feeds
  call: '0x563876914aa51f905c48045da896951742d3ea1a'
  fn: activeDataFeedCount()(uint256)
  is: 1
  says: one active data feed at the block
  for:
  - notes
- id: active-dapis
  call: '0x563876914aa51f905c48045da896951742d3ea1a'
  fn: activeDapiNameCount()(uint256)
  is: 1
  says: one active dAPI name at the block
  for:
  - notes
- id: delegatecall
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/utils/SelfMulticall.sol
  line: 27
  has: address(this).delegatecall(data[ind])
  says: the DELEGATECALL calls this contract itself, not a proxy
  for:
  - notes
- id: team
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/api3-server-v1/Api3Market.sol
  line: 13
  has: The contract that API3 users interact with using the API3 Market
  says: the verified source names API3
  for:
  - project
- id: fwd-src
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/api3-server-v1/Api3Market.sol
  lines:
  - 477
  - 492
  has: IApi3ServerV1(api3ServerV1).updateBeaconWithSignedData(
  says: updateBeaconWithSignedData forwards to Api3ServerV1
  for:
  - notes
- id: api3server
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: api3ServerV1()(address)
  is: '0x709944a48caf83535e43471680fda4905fb3920a'
  says: the server this contract forwards to
  for:
  - notes
- id: no-oev
  selector: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: updateOevProxyDataFeedWithSignedData(address,bytes32,uint256,bytes,bytes)
  absent: true
  says: the runtime code holds no OEV update selector
  for:
  - notes
- id: reg-tx
  tx: '0xaba88a896962cb7b0ba8dbf47020a7c373d367abc2169a57ab8ea3c9b4586d44'
  to: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  ok: true
  says: a real registerHash transaction succeeded at block 21121154
  for:
  - justification
- id: reg-logs
  logs: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  topic: '0xa33e8931ee2a869317bbe04201dab2907fd39d2d7f014c15b8459986e62c2791'
  from: 21121154
  to: 21121154
  count: 2
  has: e9d886415a8290792b92802cea335807d81176d0973beef336c7819310e96458
  says: the management and pricing roots were registered in block 21121154
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9f5223d4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: real transaction 0xaba88a896962cb7b0ba8dbf47020a7c373d367abc2169a57ab8ea3c9b4586d44
    has gasLimit 114,142 and used 103,329 (margin 10,813) for 7 recoveries; EIP-8151 adds at least 11,600 for the
    first registerHash''s 4 cold signers, so signed registration fails with nobody migrating and a PQ-18 sender-gas-limits
    finding is missing.; justification: ''Works until a signer''s account takes real code'' is false under EIP-8151
    for the real root-registration transaction; state the sender- (the card was edited after this answer)'
- who: reader-197, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Api3Market''s registerHash recovers the owner-set signer list with ECDSA; the owner (a forwarder
    to a 4-of-8 Safe) can replace the list with setSigners or write a root with setHash, so the row moved to rotate-signer-before-migrating,
    INFORMATIONAL, liveness, covered (no unfixed). The refuter objected that the justification ''Works until a signer''s
    account takes real code'' was false: real tx 0xaba88a896962cb7b0ba8dbf47020a7c373d367abc2169a57ab8ea3c9b4586d44
    at block 21,121,154 used 103,329 of 114,142 gas for 7 recoveries, and EIP-8151 adds 2,900 per cold recovery,
    so the first registerHash''s 4 cold signers add 11,600, over the 10,813 margin. Resolved by rewriting the justification
    to name the gas failure, naming it in ruled_out with tx and logs checks, and adding a sender-gas-limits row
    for the same address; the notice keeps the gas issue out of its claims. The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerHash recovers the owner-set signer list with ECDSA, and the owner (forwarder to a 4-of-8 Safe) can replace the list with setSigners or write a root with setHash, so the PQ-17 notice is covered; the corrected card names the separate sender-gas-limits issue (real tx 0xaba88a89 used 103,329 of 114,142 gas for 7 recoveries, over the 10,813 margin under EIP-8151) in its justification and ruled_out, and all checks pass."
  claims: "beda2e1b037e257c6c0eedbe84360aa2fbb13fce2aea9c00acd2aaece1b7ba84"
related: []
---

## What happens

Api3Market's registerHash accepts a dAPI management or pricing root only when ECDSA signatures recover to the signer list its owner stored. A signer whose account takes real code stops recovering, so signed registration stops until the owner replaces it; the owner can also call setHash.

## Evidence

- [registerHash](https://etherscan.io/address/0x9f5223d4a93a771d178992078db1abe421dd4218#code) recovers each signature with plain ECDSA (an EIP-7702 delegation still recovers) and requires the recovered list to hash to the stored signer list.
- [setSigners](https://etherscan.io/address/0x9f5223d4a93a771d178992078db1abe421dd4218#code) replaces the list and is limited to the owner; the [owner](https://etherscan.io/address/0x81bc85f329cdb28936fbb239f734ae495121f9a6) can also write a root with setHash.
- [At the block a signer list and a Merkle root are stored for both the dAPI management and dAPI pricing types](https://etherscan.io/address/0x9f5223d4a93a771d178992078db1abe421dd4218#code).

## Reviewer notes

### Mechanism

registerHash (HashRegistry.sol, lines 130-191) recovers each signature with OpenZeppelin 4.9.5 ECDSA.recover and requires keccak256(abi.encodePacked(signers)) to equal hashTypeToSignersHash[hashType] (lines 185-188); an invalid signature reverts (ECDSA.sol lines 88-92 and 139-142). There is no ERC-1271 path. setSigners (lines 86-102) is onlyOwner and stores the hash of a new list; setHash (lines 108-114) is onlyOwner and writes a hash directly. The owner is 0x81bc85f3...f9a6, a forwarder whose owner is a 4-of-8 Safe. Only the signer list hash is stored (line 100). Both dAPI types have a stored signer list hash and root; the API URL type has neither. buySubscription checks both roots (Api3Market.sol 1152-1156, 1171-1175).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: registerHash calls only ECDSA.recover (lines 149-183) and the runtime code holds neither ERC-1271 selector (bytecode checks).
- Ruled out: a fixed signer in this contract's code: its only recovery is registerHash; updateBeaconWithSignedData (Api3Market.sol lines 477-492) forwards to Api3ServerV1 (0x709944a48caf83535e43471680fda4905fb3920a), whose airnode check is that contract's own card, and the runtime code holds no OEV update selector.
- Ruled out: an unreachable owner: owner() is 0x81bc85f329cdb28936fbb239f734ae495121f9a6, a call forwarder whose owner is a Safe 1.3.0 with threshold 4 and eight owners at the block.
- Ruled out: the owner can write a root directly with setHash (lines 108-114); the signed path still stops for a signer whose account takes real code until the list is replaced.
- Ruled out: the signed API URL hash type has no signer list or root at the block; the dAPI management and pricing types do.
- Ruled out: a proxy: the EIP-1967 implementation, admin and beacon slots hold no address; the DELEGATECALL is SelfMulticall's call to the contract itself (SelfMulticall.sol line 27); no upgrade selector is present.
- Ruled out: the contract is in use: its AirseekerRegistry (0x563876914aa51f905c48045da896951742d3ea1a) reports one active data feed and one active dAPI name at the block.
- Ruled out: the EIP-7702 case: the check is ECDSA.recover on the recovered account; an account that holds a delegation still recovers.
- Ruled out: a sender's gas limit: real tx 0xaba88a896962cb7b0ba8dbf47020a7c373d367abc2169a57ab8ea3c9b4586d44 at block 21,121,154 used 103,329 of 114,142 gas for 7 recoveries; EIP-8151 adds 2,900 per cold recovery, so the first registerHash's 4 cold signers add 11,600, over the 10,813 margin; a separate sender-gas-limits issue.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
