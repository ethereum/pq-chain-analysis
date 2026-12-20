---
id: contract-9445885c-signed-shortcut-lost
format: 2
title: ECDSA owners lose signed operations if their accounts take real code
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
  address: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  code: bytecode
  code_url: https://etherscan.io/address/0x9445885c0600f383f0c32aeea455c7e2799da66d#code
  proxy_of: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  copies: 114470
  family: 116a29a2fbac870e2d674ad40b02ef2e
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell ECDSA owners to call execute directly, or rotate their key, before their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  is: contract
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  for:
  - evidence-3
  - what
- id: implcode
  code: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  is: contract
  bytes: 23615
  says: the implementation has 23,615 bytes of code
  for:
  - evidence-3
- id: adminslot
  storage: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is zero
  for:
  - notes
- id: initslot
  storage: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '1'
  says: 'the wallet''s initialization slot is 1: it is already initialized'
  for:
  - notes
- id: owners
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: ownerCount()(uint256)
  is: '4'
  says: the wallet has four owner keys
  for:
  - evidence-3
  - what
- id: ownerkeys
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0xda2f8895'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000048ddc5577ee607e3a90f1733fc6eec712dde99aeaac7ab21d30f2de527c9cddf6a8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45bb279e92d5bdf5db151111f88e85804e8e89dae434b1db92d51fb799207b8ea3db28133cf334235bfeb664840fca25168ece33d1bcfe9e211f3014eaca4701e00'
  says: getOwnerKeys returns four key hashes
  for:
  - evidence-3
  - what
- id: val1
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8ddc5577ee607e3a90f1733fc6eec712dde99aeaac7ab21d30f2de527c9cddf6'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0x8ddc… uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: val2
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xa8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xa8cf… uses the ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: val3
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xb279e92d5bdf5db151111f88e85804e8e89dae434b1db92d51fb799207b8ea3d'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xb279… uses the ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: val4
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xb28133cf334235bfeb664840fca25168ece33d1bcfe9e211f3014eaca4701e00'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xb281… uses the ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: ownkey
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x1e952f005c144129bd5b50b9fa57b04c1540ecf480d9f05dc1b3cb2ac6f9ad56'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - notes
- id: otherkey
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- id: set1
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0x8ddc5577ee607e3a90f1733fc6eec712dde99aeaac7ab21d30f2de527c9cddf6'
  is:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0x8ddc… uses validator 2 with no hook, no expiry, admin set
  for:
  - notes
- id: set2
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0xa8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0xa8cf… has no hook, no expiry, is an admin and is not expired
  for:
  - notes
- id: set3
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0xb279e92d5bdf5db151111f88e85804e8e89dae434b1db92d51fb799207b8ea3d'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0xb279… has no hook, no expiry, is an admin and is not expired
  for:
  - notes
- id: set4
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0xb28133cf334235bfeb664840fca25168ece33d1bcfe9e211f3014eaca4701e00'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x4d8770bdef4d28f1bb56433c85b0b699b4cba6b9'
  - 0
  - true
  - false
  says: owner key 0xb281… has hook 0x4d8770…, no expiry, is an admin and is not expired
  for:
  - notes
- id: vdisp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e5056
  says: validator 1 takes the ECDSA branch; validator 2 the P-256 branch; others an external validator
  for:
  - evidence-1
  - justification
  - what
- id: p256
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551
  says: the second validator branch implements P-256 (the P-256 group order is in the code)
  for:
  - what
- id: p256pre
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f6101006001600160a01b0316
  says: the P-256 branch calls precompile 0x100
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
- id: selfsig
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f60e11b
  says: isValidSignature accepts a plain signature only when it recovers to the wallet itself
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
- id: execrandom
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - evidence-2
  - what
- id: execself
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - evidence-2
- id: execowner
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x9445885c0600f383f0c32aeea455c7e2799da66d':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000b'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99257': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key added for that address, execute called from the owner succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execrun
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000009445885c0600f383f0c32aeea455c7e2799da66d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - notes
- id: execrot
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000009445885c0600f383f0c32aeea455c7e2799da66d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcca8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x9445885c0600f383f0c32aeea455c7e2799da66d':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000b'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99257': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key added, that owner's execute call updates an owner key
  for:
  - action
- id: relayown
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067a8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch signed by another key is refused InvalidSignature
  for:
  - what
- id: relaybad
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- id: vuop
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000009445885c0600f383f0c32aeea455c7e2799da66d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key fails validation
  for:
  - what
- id: vuopcaller
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000009445885c0600f383f0c32aeea455c7e2799da66d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: only the EntryPoint can call validateUserOp
  for:
  - what
- id: isig
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query with a plain signature by another key is refused
  for:
  - notes
- id: isigowner
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xa8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under an owner key hash signed by another key is refused
  for:
  - what
- id: isigbad
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under a key hash the wallet never added is refused
  for:
  - notes
- id: addself
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x7935e1450bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - action
- id: addstr
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x7935e1450bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another caller
  for:
  - notes
- id: updself
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0xac4c5fcca8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - action
- id: updstr
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0xac4c5fcca8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another caller
  for:
  - notes
- id: remself
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0xfccc3146a8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b'
  from: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - notes
- id: remstr
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0xfccc3146a8cf8e21400e5df9dcedb09b65586d75cd8d54609733d4b137b3b8ed2c72a45b'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another caller
  for:
  - notes
- id: upgself
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- id: upgrand
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: upgradeToAndCall reverts NotFromSelf for another caller
  for:
  - notes
- id: proxuuid
  call: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  data: '0x52d1902d'
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation answers proxiableUUID with the EIP-1967 slot
  for:
  - notes
- id: proxuuidproxy
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9445885c0600f383f0c32aeea455c7e2799da66d'
  is: '9'
  says: the wallet holds 9 raw units of USDT (0.000009 USDT)
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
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
  note: "tools/verify_card.py, another model, from --prepare: The proxy and its four owner keys, the ECDSA owner check and the direct execute path, and the wallet's 0 ETH and 9 raw USDT balance all hold on the re-run checks."
  claims: "5e4bb060a3390961c2760edf98fec5097695bb984a484cfa0a5fa3827fe4d938"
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
  claims: "d0ea1ebda7f2ae31b21bcec03eead378e85e7d6ae1b9160f88cb2ce86c89237d"
related: []
---

## What happens

This proxy wallet has four owner keys: three checked with ECDSA and one with P-256. An ECDSA owner whose account takes real code loses its signed user operations, relayed calls and ERC-1271 replies, but can still call execute directly from its address. An EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when its hash equals a stored owner key.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to a live owner key, with no signature.
- The [wallet](https://etherscan.io/address/0x9445885c0600f383f0c32aeea455c7e2799da66d) is a proxy to that logic with four owners (three ECDSA, one P-256); it holds no ETH and 9 raw units of USDT.

## Reviewer notes

### Mechanism

Proxy 0x9445… is 93 bytes: it reads the EIP-1967 implementation slot and delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator returns 1 for keccak256 of the own address, else the key hash's stored validator. Validator 1 takes the ECDSA branch (pc 0x2e50): it recovers the signer with a STATICCALL to precompile 1 with all gas and accepts when keccak of the packed recovery equals the key hash (pc 0x2ee8). Validator 2 takes the P-256 branch at pc 0x2f2f (precompile 0x100); others are external validators. At the block ownerCount is 4: 0xa8cf…, 0xb279… and 0xb281… resolve to validator 1, 0x8ddc… to validator 2; 0xb281… has a hook (0x4d8770…) in its settings. isValidSignature (0x1626ba7e), validateUserOp (0x19822f7c, EntryPoint only) and executeWithRelayer (0xa85a325c) check signatures through it. execute(Call[]) (0x3f707e6b) at pc 0x0d91 hashes the caller's address, looks its validator up and runs the calls when nonzero; an owner acts by calling it directly; a random address reverts InvalidCaller. addOwner, updateOwner, removeOwner and upgradeToAndCall (0x4f1ef286) need msg.sender == address(this): an owner rotates keys or upgrades via execute. The own-key hash resolves to validator 1, but this contract has no key to sign for it. Under EIP-8151 ecrecover returns nothing for an ECDSA owner whose account takes real code: its signed paths stop, the direct call stays, and a 7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only: the own address hash resolves to validator 1, but the wallet is a contract, so no key signs for it; four owner keys are the signers.
- Ruled out: stored-key lock: execute runs calls when the caller's address hashes to a live owner key, with no signature; a state override adding a fifth owner succeeds from it; a random caller reverts InvalidCaller.
- Ruled out: other keys: plain and owner-key-prefixed signatures by another key return 0xffffffff; a user operation fails; a relayed batch reverts InvalidSignature; an unadded key hash has no validator.
- Ruled out: non-owner exits: execute from a random address reverts InvalidCaller; transferFromNative reverts NativeAllowanceExceeded.
- Ruled out: P-256 owner: validator 2 checks P-256 without ecrecover, so EIP-8151 does not touch it.
- Ruled out: upgrade path: upgradeToAndCall needs the wallet itself as caller (others revert NotFromSelf); proxiableUUID returns the slot on the implementation, reverts on the proxy; admin slot zero.
- Ruled out: hook: key 0xb281… has hook 0x4d8770…; the other three owners have none.
- Ruled out: value: 0 ETH and 9 raw USDT (priced $0) at the block; unpriced tokens not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
