---
id: contract-9d07a8e1-signed-shortcut-lost
format: 2
title: ECDSA wallet owner loses signed paths if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: An ECDSA owner whose account takes real code loses its signed paths here, but can still call execute
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d07a8e155388bce9d8b499bfece73f8d5be3245#code
  proxy_of: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  copies: 114470
  family: 116a29a2fbac870e2d674ad40b02ef2e
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell the ECDSA owner to call execute directly, or rotate its key, before its account takes real code.
evidence_level: bytecode
checks:
- id: code
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  code: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  is: contract
  bytes: 93
  for:
  - evidence-3
  - what
- id: proxy
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  bytecode: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  for:
  - evidence-3
  - what
- id: implslot
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  storage: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  for:
  - evidence-3
  - what
- id: adminslot
  says: the EIP-1967 admin slot is empty
  storage: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  for:
  - notes
- id: implcode
  says: the implementation has 23,615 bytes of code
  code: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  is: contract
  bytes: 23615
  for:
  - evidence-3
  - what
- id: owners
  says: the wallet has two owner keys
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  fn: ownerCount()(uint256)
  is: '2'
  for:
  - evidence-3
  - what
  - whose
- id: ownerkeys
  says: getOwnerKeys returns two key hashes
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xda2f8895'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000021b585f1d7ce8b67ec3542f5cfb587681bb90f5c3aea915296858ae2288daf888b15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d'
  for:
  - evidence-3
  - what
- id: key1
  says: owner key 0x1b58… uses the P-256 validator (2)
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x1b585f1d7ce8b67ec3542f5cfb587681bb90f5c3aea915296858ae2288daf888'
  is: '0x0000000000000000000000000000000000000002'
  for:
  - evidence-3
  - what
- id: key2
  says: owner key 0xb15b… uses the built-in ECDSA validator (1)
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xb15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d'
  is: '0x0000000000000000000000000000000000000001'
  for:
  - action
  - evidence-3
  - what
- id: ownkey
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xa2a70cbb81e56245e1542ca0df007d1da322e2963db6c6e0131ed9cc5c1b5172'
  is: '0x0000000000000000000000000000000000000001'
  for:
  - notes
- id: otherkey
  says: a key hash the wallet never added resolves to no validator
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  for:
  - notes
- id: selfkh
  says: a key hash equal to keccak256 of the packed own address gets validator 1; others read the stored owner (pc
    0x1078)
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  for:
  - notes
- id: set1
  says: owner key 0x1b58… has no hook, no expiry, admin set
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xe7449fcd1b585f1d7ce8b67ec3542f5cfb587681bb90f5c3aea915296858ae2288daf888'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set2
  says: owner key 0xb15b… has no hook, no expiry, admin set
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xe7449fcdb15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: ecdsa
  says: the ECDSA branch recovers the signer with a STATICCALL to the ecrecover precompile, forwarding all gas
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  for:
  - evidence-1
  - justification
  - what
- id: khcmp
  says: the ECDSA branch accepts a signature only when keccak of the recovered address equals the key hash
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff19606083901b16602082015290915087906034016040516020818303038152906040528051906020012014
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vdisp
  says: validator 1 takes the ECDSA branch; validator 2 the P-256 branch; others an external validator
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e5056
  for:
  - what
- id: p256
  says: the second validator branch implements P-256 (the P-256 group order is in the code)
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551
  for:
  - what
- id: p256pre
  says: the P-256 branch calls precompile 0x100
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f6101006001600160a01b0316
  for:
  - what
- id: execguard
  says: execute hashes the caller's address, looks its validator up, and runs the calls when it is nonzero
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff193360601b1660208201525f906034016040516020818303038152906040528051906020012090505f610dd382611078565b90506001600160a01b038116610e1c57
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selfsig
  says: isValidSignature returns the magic value when a plain signature recovers to the wallet's own address (pc
    0x0a03)
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f60e11b
  for:
  - notes
- id: execrandom
  says: execute from an address with no owner key reverts InvalidCaller
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  for:
  - notes
- id: execself
  says: execute runs when the wallet itself calls it
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  is: 0x
  for:
  - notes
- id: execowner
  says: with an owner key added for that address, execute called from the owner succeeds with no signature
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x9d07a8e155388bce9d8b499bfece73f8d5be3245':
      stateDiff:
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execrun
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000009d07a8e155388bce9d8b499bfece73f8d5be324500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  reverts_with: '0x4e23d035'
  for:
  - what
- id: execrot
  says: with an owner key added, that owner's execute call updates an owner key
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000009d07a8e155388bce9d8b499bfece73f8d5be3245000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fccb15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x9d07a8e155388bce9d8b499bfece73f8d5be3245':
      stateDiff:
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  for:
  - action
- id: relayown
  says: a relayed batch under the ECDSA owner key signed by another key reverts InvalidSignature
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067b15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  for:
  - justification
  - what
- id: relaybad
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  for:
  - notes
- id: vuop
  says: a user operation signed by another key returns nonzero validation data
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000009d07a8e155388bce9d8b499bfece73f8d5be3245000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  for:
  - justification
  - what
- id: vuopcaller
  says: validateUserOp reverts for a caller other than the EntryPoint
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000009d07a8e155388bce9d8b499bfece73f8d5be3245000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  for:
  - what
- id: isig
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  for:
  - notes
- id: isigowner
  says: an ERC-1271 query under the ECDSA owner key signed by another key returns 0xffffffff
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xb15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  for:
  - justification
  - what
- id: isigbad
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  for:
  - notes
- id: addself
  says: the wallet can add an owner key by calling itself
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  is: 0x
  for:
  - notes
- id: addstr
  says: addOwner reverts NotFromSelf for another address
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  for:
  - notes
- id: updself
  says: the wallet can update an owner key by calling itself
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xac4c5fccb15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  is: 0x
  for:
  - action
- id: updstr
  says: updateOwner reverts NotFromSelf for another address
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xac4c5fccb15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  for:
  - notes
- id: remself
  says: the wallet can remove an owner key by calling itself
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xfccc3146b15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d'
  from: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  is: 0x
  for:
  - action
- id: remstr
  says: removeOwner reverts NotFromSelf for another address
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xfccc3146b15b6d6a6d805a8583f39cce15ea7bb18644d7de8c5604c6fa3134c15be3250d'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  for:
  - notes
- id: upgself
  says: the wallet itself can call upgradeToAndCall
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  is: 0x
  for:
  - notes
- id: upgrand
  says: upgradeToAndCall reverts NotFromSelf for another address
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  for:
  - notes
- id: proxuuid
  says: the implementation answers proxiableUUID with the EIP-1967 slot
  call: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  data: '0x52d1902d'
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  for:
  - notes
- id: proxuuidproxy
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  for:
  - notes
- id: pull
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  for:
  - notes
- id: toksend
  says: transferFromToken reverts for a plain address
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xb4765db70000000000000000000000009d07a8e155388bce9d8b499bfece73f8d5be3245000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  for:
  - notes
- id: approve
  says: batchApproveToken reverts NotFromSelf for another address
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  for:
  - notes
- id: initcall
  says: 'initialize reverts InvalidInitialization: the wallet is already initialized'
  call: '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  data: '0x466e548300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xf92ee8a9'
  for:
  - notes
- id: ethbal
  says: the wallet holds no ETH
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  is: '0'
  for:
  - evidence-3
  - whose
- id: usdtbal
  says: the wallet holds 26 raw units of USDT (0.000026 USDT)
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d07a8e155388bce9d8b499bfece73f8d5be3245'
  is: '26'
  for:
  - evidence-3
  - whose
- id: eip
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  for:
  - action
  - justification
  - what
- id: amended
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-166"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its two owner keys (one ECDSA, one P-256), the ECDSA key check, the direct execute path and its 0 ETH and 26 raw USDT balance hold on the re-run checks."
  claims: "f581c856b7e5a1fa6d779a8b0b65e6c64101b1759fc54a85d23f7c43e79ab04c"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an ECDSA owner sends execute itself from its own address with no signature (execguard, execowner), so it keeps every act; for the signed paths its own wallet vouches in the transaction that uses the signature."
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its owner keys, the ECDSA key check, the direct execute path (execguard, execowner), the amended text and its balance hold on the re-run checks."
  claims: "e3fd108f84cd080e428f296727ee18fe14ac9d6c7254c02a501b0a45c8cf199c"
related: []
---

## What happens

This proxy has two owner keys: one ECDSA and one P-256. An ECDSA owner whose account takes real code loses its signed operations and ERC-1271 replies. The owner can still call execute directly; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when the recovered address's hash equals the key hash.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to an owner key, with no signature.
- The [wallet](https://etherscan.io/address/0x9d07a8e155388bce9d8b499bfece73f8d5be3245#code) is a proxy to that logic with two owners (one ECDSA, one P-256); it holds 0 ETH and 26 raw USDT.

## Reviewer notes

### Mechanism

Proxy 0x9d07… is 93 bytes: reads the EIP-1967 slot, delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator returns 1 for keccak256 of the packed own address, else the key hash's stored validator. Validator 1 is ECDSA: STATICCALL to precompile 1 with all gas, accepting when keccak256 of the packed recovery equals the key hash; validator 2 is P-256 (precompile 0x100); others external. ownerCount is 2: 0x1b58… uses validator 2; 0xb15b… validator 1; both admins, no hook, no expiry. isValidSignature, validateUserOp (EntryPoint only) and executeWithRelayer use this check. execute(Call[]) (0x3f707e6b) hashes CALLER, looks its validator up and runs the calls when nonzero; an owner calls it directly. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this): owners rotate keys or upgrade via execute. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: signed paths stop, direct execute stays, a 7702 delegation works. The decompiler's reading is a lead; bytecode checks back these paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): own hash resolves to 1, but this 93-byte contract has two owners (one P-256, one ECDSA); PQ-19.
- Ruled out: erc1271: the ECDSA branch compares keccak of the recovery to the key hash; no ERC-1271 branch.
- Ruled out: direct path: execute runs calls when CALLER's hash has a validator; no owner key reverts InvalidCaller; an override owner succeeds and updates a key.
- Ruled out: key rotation: both owners are admins; via execute the wallet updates, adds or removes keys; those setters revert NotFromSelf for others.
- Ruled out: other keys: ERC-1271 queries (plain, owner-prefixed, unadded) return 0xffffffff; a user op returns nonzero; a relay reverts InvalidSignature; an unadded key reverts InvalidKeyHash.
- Ruled out: exits: transferFromNative reverts NativeAllowanceExceeded; transferFromToken 0xc95c2f23; batchApproveToken NotFromSelf; initialize InvalidInitialization.
- Ruled out: P-256 owner: validator 2 uses precompile 0x100; ECDSA recovery forwards all gas, so the price change fails nothing; no replay; neither owner has a hook or expiry.
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself (others revert NotFromSelf); proxiableUUID returns the slot on the implementation, reverts on the proxy.
- Ruled out: value: 0 ETH, 26 raw USDT ($0); unpriced tokens not scanned.
- Ruled out: decompiled reading is a lead; every mechanism claim rests on the bytecode checks and node calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3451: unbacked sentences dropped; moved to fixed/.
