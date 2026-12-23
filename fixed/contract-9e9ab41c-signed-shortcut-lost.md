---
id: contract-9e9ab41c-signed-shortcut-lost
format: 2
title: ECDSA wallet owners lose signed paths if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: An ECDSA owner with real code loses its signed paths unless it vouches, but can still call execute
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  code: bytecode
  code_url: https://etherscan.io/address/0x9e9ab41ca220bfece8229b0a3da5e30f91c18060#code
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
action: Tell ECDSA owners to call execute directly, or rotate their key, before their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  is: contract
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the implementation slot holds the wallet logic 0x36d3...8c0d
  for:
  - evidence-3
  - what
- id: adminslot
  storage: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: implcode
  code: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  is: contract
  bytes: 23615
  says: the implementation has 23,615 bytes of code
  for:
  - evidence-3
  - what
- id: owners
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: ownerCount()(uint256)
  is: '5'
  says: the wallet has five owner keys
  for:
  - evidence-3
  - what
  - whose
- id: ownerkeys
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xda2f8895'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005c7dc02c3823515d9e5f5ab4f5904dd0c97e15acb32e0aa16a992e24b2235d71c7752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc22e570c52706471cd807a3b3fcdf98424b71a6b139b5899cbe2fb87ef452e338c43a608ba0292516cca01462fc6094844306d0618a9eeca55df699a11aea7c9125c898fef41a7a072b8bf53515ce250587aa27a7d1e9b221a133ed2b7423483b'
  says: getOwnerKeys returns five key hashes
  for:
  - evidence-3
  - what
- id: key1
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xc7dc02c3823515d9e5f5ab4f5904dd0c97e15acb32e0aa16a992e24b2235d71c'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0xc7dc... uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: key2
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x7752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x7752... uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: key3
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x22e570c52706471cd807a3b3fcdf98424b71a6b139b5899cbe2fb87ef452e338'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0x22e5... uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: key4
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xc43a608ba0292516cca01462fc6094844306d0618a9eeca55df699a11aea7c91'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xc43a... uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: key5
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x25c898fef41a7a072b8bf53515ce250587aa27a7d1e9b221a133ed2b7423483b'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x25c8... uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: set1
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xe7449fcdc7dc02c3823515d9e5f5ab4f5904dd0c97e15acb32e0aa16a992e24b2235d71c'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0xc7dc... has no hook, no expiry, admin set
  for:
  - notes
- id: set2
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xe7449fcd7752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x7752... has no hook, no expiry, admin set
  for:
  - notes
- id: set3
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xe7449fcd22e570c52706471cd807a3b3fcdf98424b71a6b139b5899cbe2fb87ef452e338'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x22e5... has no hook, no expiry, admin set
  for:
  - notes
- id: set4
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xe7449fcdc43a608ba0292516cca01462fc6094844306d0618a9eeca55df699a11aea7c91'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0xc43a... has no hook, no expiry, admin set
  for:
  - notes
- id: set5
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xe7449fcd25c898fef41a7a072b8bf53515ce250587aa27a7d1e9b221a133ed2b7423483b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d8770bdef4d28f1bb56433c85b0b699b4cba6b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x25c8... has hook 0x4d8770..., no expiry, admin set
  for:
  - notes
- id: ownkey
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xcba40254d7ea4639542e2b7cdccabcb8cac5e68a2b46bcc321165156ed4e31fa'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - notes
- id: otherkey
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- id: selfkh
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  says: a key hash equal to keccak256 of the packed own address gets validator 1; others read the stored owner (pc
    0x1078)
  for:
  - notes
- id: ecdsa
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA branch recovers the signer with a STATICCALL to the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: khcmp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff19606083901b16602082015290915087906034016040516020818303038152906040528051906020012014
  says: the ECDSA branch accepts a signature only when keccak of the recovered address equals the key hash
  for:
  - evidence-1
  - justification
  - what
- id: vdisp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e5056
  says: validator 1 takes the ECDSA branch; validator 2 the P-256 branch; others an external validator
  for:
  - what
- id: p256
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551
  says: the second validator branch implements P-256 (the P-256 group order is in the code)
  for:
  - notes
- id: p256pre
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f6101006001600160a01b0316
  says: the P-256 branch calls precompile 0x100
  for:
  - notes
- id: execguard
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff193360601b1660208201525f906034016040516020818303038152906040528051906020012090505f610dd382611078565b90506001600160a01b038116610e1c57
  says: execute hashes the caller's address, looks its validator up, and runs the calls when it is nonzero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selfsig
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f60e11b
  says: isValidSignature returns the magic value when a plain signature recovers to the wallet's own address (pc
    0x0a03)
  for:
  - notes
- id: isig
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  for:
  - notes
- id: isigowner
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x7752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under an owner key signed by another key returns 0xffffffff
  for:
  - justification
  - what
- id: isigbad
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  for:
  - notes
- id: vuop
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000009e9ab41ca220bfece8229b0a3da5e30f91c18060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data (fails) when the EntryPoint v0.7
    asks
  for:
  - justification
  - what
- id: vuopcaller
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000009e9ab41ca220bfece8229b0a3da5e30f91c18060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than the EntryPoint
  for:
  - notes
- id: relayown
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000677752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - justification
  - what
- id: relaybad
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- id: execrandom
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - what
- id: execself
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - what
- id: execrun
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000009e9ab41ca220bfece8229b0a3da5e30f91c1806000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - notes
- id: addself
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - notes
- id: addstr
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- id: updself
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xac4c5fcc7752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - notes
- id: updstr
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xac4c5fcc7752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another address
  for:
  - notes
- id: remself
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xfccc31467752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc'
  from: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - notes
- id: remstr
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xfccc31467752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another address
  for:
  - notes
- id: upgself
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- id: upgrand
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: upgradeToAndCall reverts NotFromSelf for another address
  for:
  - notes
- id: proxuuidproxy
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: toksend
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xb4765db70000000000000000000000009e9ab41ca220bfece8229b0a3da5e30f91c18060000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts for a plain address
  for:
  - notes
- id: approve
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- id: initcall
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x466e548300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xf92ee8a9'
  says: 'initialize reverts InvalidInitialization: the wallet is already initialized'
  for:
  - notes
- id: proxuuid
  call: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  data: '0x52d1902d'
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation answers proxiableUUID with the EIP-1967 slot
  for:
  - notes
- id: execowner
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000d'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99258': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key added for that address, execute called from the owner succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execrot
  call: '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000009e9ab41ca220bfece8229b0a3da5e30f91c18060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcc7752b794924e50ba3afa35c22f688dcbb8129b365346d908203d84c45d66bbcc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000d'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99258': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key added, that owner's execute call updates an owner key
  for:
  - action
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e9ab41ca220bfece8229b0a3da5e30f91c18060'
  is: '6'
  says: the wallet holds 6 raw units of USDT (0.000006 USDT)
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its five owner keys (three ECDSA, two P-256), the ECDSA key check, the direct execute path and its 0 ETH and 6 raw USDT balance hold on the re-run checks."
  claims: "6b5a1c2e493e88cf143085588d50e4d2248d1fb93ad1e725d7b9471b83c62441"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an ECDSA owner sends execute itself from its own address with no signature (execguard, execowner), so it keeps every act; for the signed paths its own wallet vouches in the transaction that uses the signature."
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy, its owner keys, the ECDSA key check, the direct execute path (execguard, execowner), the amended text and its balance hold on the re-run checks."
  claims: "5a4c025a8ef52f97d49731b03a5cb426bf0c45985d75e8fd0bf156c2d644ad3d"
related: []
---

## What happens

This proxy has five owner keys: three ECDSA and two P-256. An ECDSA owner whose account takes real code loses its signed operations and ERC-1271 replies unless that account's code vouches in the same transaction. The owner can still call execute directly; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when the recovered address's hash equals the key hash.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to an owner key, with no signature.
- The [wallet](https://etherscan.io/address/0x9e9ab41ca220bfece8229b0a3da5e30f91c18060#code) is a 93-byte proxy to that logic with five owners (three ECDSA, two P-256); it holds 0 ETH and 6 raw USDT.

## Reviewer notes

### Mechanism

A 93-byte EIP-1967 proxy reads the implementation slot and delegatecalls 0x36d3...8c0d (23,615 bytes). Owners are key hashes with a validator: 1 ECDSA, 2 P-256, others external. getVerifiedValidator (0x4911df19) returns 1 for keccak256 of the packed own address, else the stored validator. The ECDSA branch recovers through the precompile with all gas and accepts when keccak256 of the recovered address equals the key hash. isValidSignature, validateUserOp (EntryPoint only) and executeWithRelayer use it. ownerCount is 5: 0xc7dc... and 0x22e5... use validator 2 (P-256); 0x7752..., 0xc43a... and 0x25c8... validator 1 (ECDSA); all five are admins with no expiry; 0x25c8... has hook 0x4d8770.... execute(Call[]) hashes CALLER and runs calls when its validator is nonzero; an owner calls it directly. addOwner, updateOwner, removeOwner and upgradeToAndCall need the wallet as caller: owners rotate keys or upgrade via execute. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code unless it vouches in the same transaction; signed paths stop without a vouch, direct execute stays, and a 7702 delegation works.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): the own-address key hash resolves to validator 1, but this proxy has five owners (three ECDSA, two P-256); PQ-19.
- Ruled out: erc1271 fallback: the ECDSA branch compares keccak256 of the recovery to the key hash and has no ERC-1271 branch.
- Ruled out: direct path: execute hashes CALLER and runs calls when its validator is nonzero; a random caller reverts InvalidCaller; with an owner key added in an override, an owner's execute succeeds and updates a key.
- Ruled out: key rotation: all five owners are admins; via execute the wallet updates, adds or removes keys; the three setters revert NotFromSelf for others.
- Ruled out: other keys: ERC-1271 queries (plain, owner-prefixed, unadded) return 0xffffffff; a user operation returns nonzero data; a relay reverts InvalidSignature; an unadded key reverts InvalidKeyHash.
- Ruled out: exits: transferFromNative reverts NativeAllowanceExceeded; transferFromToken and batchApproveToken revert; initialize reverts InvalidInitialization.
- Ruled out: P-256 owners: validator 2 uses precompile 0x100; ECDSA recovery forwards all gas, so the price change fails nothing; no replay; hook 0x4d8770... is on 0x25c8....
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself; proxiableUUID returns the slot on the implementation, reverts through the proxy.
- Ruled out: value: 0 ETH and 6 raw USDT (about $0.000006, rounds to $0); unpriced tokens not scanned.
- Ruled out: amended vouch: the amended EIP-8151 covers a holder's own signature when the account's code vouches; no unfixed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
