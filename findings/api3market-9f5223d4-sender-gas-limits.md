---
id: api3market-9f5223d4-sender-gas-limits
format: 2
title: Api3Market root registrations sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real registration used 103,329 of its 114,142 gas; under EIP-8151 its cold recoveries cost more
  than the 10,813 spare.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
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
action: Ask whoever sends root registrations to re-estimate their gas limits for EIP-8151 before activation.
evidence_level: source
checks:
- id: register
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  line: 130
  has: function registerHash(
  says: registerHash checks the signatures and stores the root for a hash type
  for:
  - evidence-1
  - what
- id: signers-set
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  lines:
  - 86
  - 100
  has: hashTypeToSignersHash[hashType] = keccak256(abi.encodePacked(signers));
  says: setSigners, limited to the owner, stores the hash of the signer list
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  lines:
  - 149
  - 155
  has: signers[ind] = ECDSA.recover(
  says: each signature is recovered with OpenZeppelin ECDSA.recover
  for:
  - evidence-1
  - what
- id: match
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/access/HashRegistry.sol
  lines:
  - 185
  - 188
  has: signersHash == keccak256(abi.encodePacked(signers)),
  says: the recovered addresses must hash to the signer list the owner stored
  for:
  - evidence-1
  - what
- id: ec-all-gas
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/vendor/@openzeppelin/contracts@4.9.5/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover given all remaining gas; no amount is set in code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ec-bytecode
  bytecode: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  has: 9080840390855afa15
  says: the runtime code calls the recovery precompile with GAS (STATICCALL), not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: trymulticall
  source: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  file: contracts/utils/SelfMulticall.sol
  lines:
  - 65
  - 73
  has: (successes[ind], returndata[ind]) = address(this).delegatecall(
  says: tryMulticall delegatecalls this contract for each batched call and records each result
  for:
  - evidence-2
- id: tx
  tx: '0xaba88a896962cb7b0ba8dbf47020a7c373d367abc2169a57ab8ea3c9b4586d44'
  to: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  ok: true
  says: the registration transaction succeeded, using 103,329 of its 114,142 gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: calldata
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  at: 21121153
  from: '0x35765f861b59fb39375116d9a3f287ea07c84bde'
  data: '0x437b911600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000003a00000000000000000000000000000000000000000000000000000000000000324a5f36cb1cd676a905964d883a29e415be05e315d1a704749c79ecc7f0f7001ab741c6aaae9d886415a8290792b92802cea335807d81176d0973beef336c7819310e96458000000000000000000000000000000000000000000000000000000006729c8280000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041f436e471ce99a4cc459cc1c18f5c47d1f676cf32a240c46886d95fe94b84277146eb835c14d02ff7801b88db3e5513775b5aee379b4fa9ff0fc28e56f9f84a201c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a88f5d5080078fd7f625d4a8c4f3ec76485a860c82da102aee69e7e27ad6776474ba4b33894e944954256b907029542586c338aaa1f70641e65bbb71c4113c141b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b143ba9bcae04aeeb06accd74e6bb05356afddd0e856a346f6e6280cf63fd4f779dc96ab40d0a0b8afa4ac876daeba8db3c942e30f445f0450c5434518e81b391b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f3064decdfd006284e9318c3a72c3487632956eb701976eb5494732839cec99b3f7845b70737a415b83345e41bad5d9c4042d310ca416b025549063666b8c18c1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000284a5f36cb1b8372cdc8d95100f945b32f22f51cac1a1084a864bf8b8f1c249e5e9221dbc72ad0830075fb2d3895bf3e2c8444742ef3a4b7a3f2efc2d4416d70b0d70de7b52000000000000000000000000000000000000000000000000000000006729cc1100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041664408bb93b9087e431533ce10dc823c3f3f9d260f7e5f9a5cc390827e3d00a327eaedd749232f4aa507a2cdd3fb259a5e6499db1bc4bff287af8aba4ca6e5141b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418edec88b3cec902d93c19496578a072be1780c582be983528b94ce41353eba676c8c887368b1ad993c8edf8076b8bfef84a79ebb2707234b4dd8f2eab22c99851b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419b9b6dd4850da8b81a3da24509b8bb8c92253d97c36a628bec656458eb75ef620df78ee8becfc4495691f30e5cc908f45d4dc905d6c8095ad55c6cb4a64249941c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: re-running the transaction's calldata before it registers both roots; both batched calls succeed
  for:
  - evidence-2
  - what
- id: logs
  logs: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  topic: '0xa33e8931ee2a869317bbe04201dab2907fd39d2d7f014c15b8459986e62c2791'
  from: 21121154
  to: 21121154
  count: 2
  has: e9d886415a8290792b92802cea335807d81176d0973beef336c7819310e96458
  says: block 21,121,154 emits two RegisteredHash events from this address, for both roots
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 makes a cold recovery cost 5,900 gas instead of 3,000; a warm one stays at 3,000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mgmt-type
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: DAPI_MANAGEMENT_MERKLE_ROOT_HASH_TYPE()(bytes32)
  is: '0xcd676a905964d883a29e415be05e315d1a704749c79ecc7f0f7001ab741c6aaa'
  says: the dAPI management root hash type
  for:
  - evidence-2
- id: pricing-type
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: DAPI_PRICING_MERKLE_ROOT_HASH_TYPE()(bytes32)
  is: '0xb8372cdc8d95100f945b32f22f51cac1a1084a864bf8b8f1c249e5e9221dbc72'
  says: the dAPI pricing root hash type
  for:
  - evidence-2
- id: mgmt-root
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: hashes(bytes32)(bytes32,uint256)
  args:
  - '0xcd676a905964d883a29e415be05e315d1a704749c79ecc7f0f7001ab741c6aaa'
  is:
  - '0xe9d886415a8290792b92802cea335807d81176d0973beef336c7819310e96458'
  - 1730791464
  says: the dAPI management root and timestamp the transaction registered
  for:
  - evidence-2
  - what
- id: pricing-root
  call: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  fn: hashes(bytes32)(bytes32,uint256)
  args:
  - '0xb8372cdc8d95100f945b32f22f51cac1a1084a864bf8b8f1c249e5e9221dbc72'
  is:
  - '0xad0830075fb2d3895bf3e2c8444742ef3a4b7a3f2efc2d4416d70b0d70de7b52'
  - 1730792465
  says: the dAPI pricing root and timestamp the transaction registered
  for:
  - evidence-2
  - what
- id: sender
  code: '0x35765f861b59fb39375116d9a3f287ea07c84bde'
  at: 21121153
  is: empty
  bytes: 0
  says: the transaction's sender had no code at block 21,121,153 and sets the gas limit
  for:
  - action
- id: sender-now
  code: '0x35765f861b59fb39375116d9a3f287ea07c84bde'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: at the pinned block the sender holds an EIP-7702 delegation to 0x63c0...e32b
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
  - what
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
- id: no-1271
  bytecode: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9f5223d4a93a771d178992078db1abe421dd4218'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9f5223d4-gas, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Api3Market''s registerHash recovers each signer with ECDSA and matches the recovered list to the
    stored signer list hash. Kept as PQ-18 sender-gas-limits, LOW, impact liveness, candidate on its open question:
    real transaction 0xaba88a896962cb7b0ba8dbf47020a7c373d367abc2169a57ab8ea3c9b4586d44 at block 21,121,154 used
    103,329 of its 114,142 gas limit for two registerHash calls (7 recoveries, 5 distinct cold signers); under EIP-8151
    cold recoveries cost 5,900 instead of 3,000, adding 14,500 over the 10,813 spare, so the same limit runs out
    of gas. No replay is on record, so the failure rests on the price change and all-gas forwarding. Covered by
    the amended text (the sender sets the limit and can warm the signers), so no unfixed. The refuter agreed; no
    corrections by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerHash recovers each signature with plain ecrecover given all gas; the real tryMulticall transaction 0xaba88a89 used 103,329 of 114,142 gas for 7 recoveries (5 cold signers), so EIP-8151's 2,900-per-cold-recovery increase exceeds the 10,813 spare; no replay is on record, so the candidate keeps that question; the sender sets the limit and can warm the signers (covered, no unfixed)."
  claims: "a2930b67be4707fe296d0a71ce03f801d2469eb3ab93dd13165f00f916d21e03"
related: []
---

## What happens

Api3Market registers a dAPI management or pricing Merkle root when the signers its owner listed sign it, recovering each signature with ECDSA given all gas. A real registration used 103,329 of its 114,142 gas limit; under EIP-8151 its cold recoveries cost more, so the same limit runs out of gas.

## Evidence

- [registerHash](https://etherscan.io/address/0x9f5223d4a93a771d178992078db1abe421dd4218#code) recovers each signature with ECDSA given all gas and matches the recovered signers to the stored list.
- [This registration](https://etherscan.io/tx/0xaba88a896962cb7b0ba8dbf47020a7c373d367abc2169a57ab8ea3c9b4586d44) used 103,329 of its 114,142 gas limit in block 21,121,154 for two root registrations.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) makes a cold recovery cost 5,900 gas instead of 3,000; a warm one stays at 3,000.

## Reviewer notes

### Mechanism

registerHash (HashRegistry.sol 130-191) recovers each signature with OpenZeppelin 4.9.5 ECDSA.recover (152), a plain ecrecover given all remaining gas (ECDSA.sol 139), and requires keccak256(abi.encodePacked(signers)) to equal hashTypeToSignersHash[hashType] (185-188). tryMulticall (SelfMulticall.sol 55-74) delegatecalls this contract per batched call (67) and records each result without reverting. Tx 0xaba88a89... (block 21,121,154, sender 0x3576...4bde, no access list) is a tryMulticall of two registerHash calls: management root (type 0xcd67..., timestamp 1730791464) with 4 signatures, pricing root (0xb837..., timestamp 1730792465) with 3. Decoding recovers 5 distinct signers (4 + 3, two repeated), all without code at block 21,121,153 and none the sender, target or coinbase: 4 cold recoveries in the first call, 1 cold and 2 warm in the second. Limit 114,142, used 103,329 today (10,813 spare). Under the amended EIP-8151 a cold recovery costs 5,900 instead of 3,000 (2,900 more): the first call's 4 cold recoveries add 11,600, over the spare.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: ecrecover (ECDSA.sol 139) is called with GAS in the runtime code (bytecode 9080840390855afa15).
- Ruled out: A handled failure: tryMulticall tolerates a failed batched call, but an eth_call of the same calldata at block 21,121,153 with the limit cut by 11,600 (102,542, which leaves after the first call the same gas as the amended price at 114,142) reverts out of gas, so the whole transaction fails at its limit.
- Ruled out: A bundled step checking the same signer: the transaction calls this address directly; its receipt logs only its two RegisteredHash events.
- Ruled out: A proxy or upgrade: EIP-1967 implementation, admin and beacon slots are 0, no upgrade selector; the DELEGATECALL is tryMulticall's call to itself (SelfMulticall.sol 67).
- Ruled out: An ERC-1271 path: neither ERC-1271 selector is in the runtime code; registerHash compares recovered addresses to the stored list hash.
- Ruled out: A signer with code: all five signers have no code at block 21,121,153 and none at the pinned block; their migration notice is the separate card api3market-9f5223d4-rotate-signer-before-migrating.
- Ruled out: The sender: no code at block 21,121,153 (nonce 30), an EIP-7702 delegation at the pinned block; it sends its own transactions and sets the gas limit.

### Questions

- No replay of 0xaba88a896962cb7b0ba8dbf47020a7c373d367abc2169a57ab8ea3c9b4586d44 (today, eip8151 or eip8151_more_gas) is on record; the failure rests on the price change and the recovery taking the gas it is given, and more gas fixing it on the code forwarding all gas. A replay would confirm both and give the extra gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
