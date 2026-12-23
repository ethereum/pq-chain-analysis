---
id: contract-2c8ce152-signed-shortcut-lost
format: 2
title: ECDSA wallet owners lose signed paths if their accounts take real code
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
  address: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c8ce152b323ca39cb57c93832833a2fffbc04bd#code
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
  code: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  is: contract
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  for:
  - evidence-3
  - what
- id: adminslot
  storage: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  says: the EIP-1967 admin slot is empty
  is: '0x0'
  for:
  - notes
- id: implcode
  code: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the implementation has 23,615 bytes of code
  is: contract
  bytes: 23615
  for:
  - evidence-3
  - what
- id: owners
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: ownerCount()(uint256)
  says: the wallet has four owner keys
  is: '4'
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
  - whose
- id: ownerkeys
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xda2f8895'
  says: getOwnerKeys returns four key hashes
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000044d17cf403b05f09e6a28f32770108878fc48f9bdb7db93dab409d965d66372bd5c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd301731178afccfd53e4785c88ceddc1e8dc091ff6d19ea8b0536aa2f3ffdd61fee70876ab0e50e4e2797582fa8c62fb75a37788e55eb5c0dd4eda00e8d9ef0bc7'
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: key1
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x4d17cf403b05f09e6a28f32770108878fc48f9bdb7db93dab409d965d66372bd'
  says: owner key 0x4d17… uses the P-256 validator (2)
  is: '0x0000000000000000000000000000000000000002'
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: key2
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x5c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd3'
  says: owner key 0x5c35… uses the built-in ECDSA validator (1)
  is: '0x0000000000000000000000000000000000000001'
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: key3
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x01731178afccfd53e4785c88ceddc1e8dc091ff6d19ea8b0536aa2f3ffdd61fe'
  says: owner key 0x0173… uses the built-in ECDSA validator (1)
  is: '0x0000000000000000000000000000000000000001'
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: key4
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xe70876ab0e50e4e2797582fa8c62fb75a37788e55eb5c0dd4eda00e8d9ef0bc7'
  says: owner key 0xe708… uses the built-in ECDSA validator (1)
  is: '0x0000000000000000000000000000000000000001'
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: ownkey
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xeac8f25cdf1dba85e1b04a2b94ad7795c172a562c9b3e7f50f9b9ee1e58610cd'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  is: '0x0000000000000000000000000000000000000001'
  for:
  - evidence-2
- id: otherkey
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  says: a key hash the wallet never added resolves to no validator
  is: '0x0000000000000000000000000000000000000000'
  for:
  - notes
- id: set1
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xe7449fcd4d17cf403b05f09e6a28f32770108878fc48f9bdb7db93dab409d965d66372bd'
  says: owner key 0x4d17… has no hook, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set2
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xe7449fcd5c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd3'
  says: owner key 0x5c35… has no hook, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set3
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xe7449fcd01731178afccfd53e4785c88ceddc1e8dc091ff6d19ea8b0536aa2f3ffdd61fe'
  says: owner key 0x0173… has hook 0x4d8770…, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d8770bdef4d28f1bb56433c85b0b699b4cba6b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set4
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xe7449fcde70876ab0e50e4e2797582fa8c62fb75a37788e55eb5c0dd4eda00e8d9ef0bc7'
  says: owner key 0xe708… has no hook, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: selfkh
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  says: a key hash equal to keccak256 of the packed own address gets validator 1; others read the stored owner (pc
    0x1078)
  for:
  - evidence-2
- id: khcmp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff19606083901b16602082015290915087906034016040516020818303038152906040528051906020012014
  says: the ECDSA branch accepts a signature only when keccak of the recovered address equals the key hash
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA branch recovers the signer with a STATICCALL to the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: vdisp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e5056
  says: validator 1 takes the ECDSA branch; validator 2 the P-256 branch; others an external validator
  for:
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
  - what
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
  - justification
  - what
- id: execself
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - evidence-2
  - what
- id: execrandom
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - notes
- id: execowner
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd':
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
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000002c8ce152b323ca39cb57c93832833a2fffbc04bd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - notes
- id: execrot
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000002c8ce152b323ca39cb57c93832833a2fffbc04bd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcc5c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000b'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99257': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key added, that owner's execute call updates an owner key
  for:
  - action
  - what
- id: relayown
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000675c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd3000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - what
- id: relaybad
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- id: vuop
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c8ce152b323ca39cb57c93832833a2fffbc04bd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data
  for:
  - what
- id: vuopcaller
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c8ce152b323ca39cb57c93832833a2fffbc04bd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than the EntryPoint
  for:
  - notes
- id: isig
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  for:
  - notes
- id: isigowner
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x5c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd3000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under an owner key signed by another key returns 0xffffffff
  for:
  - what
- id: isigbad
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  for:
  - notes
- id: addself
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - action
- id: addstr
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- id: updself
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xac4c5fcc5c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - action
- id: updstr
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xac4c5fcc5c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another address
  for:
  - notes
- id: remself
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xfccc31465c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd3'
  from: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - action
- id: remstr
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xfccc31465c35f3e4aff4f22148b602c0225b0604a697115453d6d3871a1f596bfd308fd3'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another address
  for:
  - notes
- id: upgself
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- id: upgrand
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: upgradeToAndCall reverts NotFromSelf for another address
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
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: toksend
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xb4765db70000000000000000000000002c8ce152b323ca39cb57c93832833a2fffbc04bd000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts for a plain address
  for:
  - notes
- id: approve
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- id: initcall
  call: '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  data: '0x466e548300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xf92ee8a9'
  says: 'initialize reverts InvalidInitialization: the wallet is already initialized'
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  is: '24'
  says: the wallet holds 24 raw units of USDT (0.000024 USDT)
  for:
  - evidence-3
  - whose
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c8ce152b323ca39cb57c93832833a2fffbc04bd'
  says: the wallet holds 41 raw units of USDC (0.000041 USDC)
  is: '41'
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
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its four owner keys (three ECDSA, one P-256), the ECDSA key check, the direct execute path and its 0 ETH, 24 raw USDT and 41 raw USDC balances hold on the re-run checks."
  claims: "28358c9f2ee6afcb30dfac7a5f06e51bcee71f4a27b08a11a072b1e4b883184c"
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
  claims: "04b2cbc9ad3b038f9bd213ecbb1d171d693188d90116152101a7bb89a10c3ff6"
related: []
---

## What happens

This proxy has four owner keys: three ECDSA and one P-256. An ECDSA owner whose account takes real code loses its signed operations and ERC-1271 replies. The owner can still call execute directly; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when the recovered address's hash equals the key hash.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to the wallet's own key or an owner key, with no signature.
- The [wallet](https://etherscan.io/address/0x2c8ce152b323ca39cb57c93832833a2fffbc04bd) is a proxy to that logic with four owners (three ECDSA, one P-256); it holds 0 ETH and 24 raw USDT and 41 raw USDC.

## Reviewer notes

### Mechanism

Proxy 0x2c8c… is 93 bytes: reads the EIP-1967 slot, delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator returns 1 for keccak256 of the own address, else the stored validator. Validator 1 is ECDSA: STATICCALL to precompile 1 with all gas, accepting when keccak256 of the recovery equals the key hash; validator 2 is P-256 (0x100); others external. ownerCount is 4: 0x4d17… uses validator 2; 0x5c35…, 0x0173…, 0xe708… validator 1; 0x0173… has hook 0x4d8770…; all admins, no expiry. Signed paths (isValidSignature 0x1626ba7e, validateUserOp 0x19822f7c from the EntryPoint, relayed batch 0xa85a325c) use it. execute(Call[]) (0x3f707e6b) hashes CALLER, looks its validator up and runs the calls when nonzero; an ECDSA owner calls it directly. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this); owners rotate or upgrade via execute. The own-key hash resolves to validator 1 beside four owners. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: signed paths stop, direct execute stays, a 7702 delegation works. Decompiled code was a lead only; statements rest on runtime bytecode and node calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only claim: own key hash resolves to validator 1, but this 93-byte contract has four owner keys (three ECDSA, one P-256); PQ-19 signed-shortcut fits.
- Ruled out: erc1271: the ECDSA branch compares keccak of the recovery to the key hash; no ERC-1271 branch.
- Ruled out: direct path: execute runs calls when CALLER's hash has a validator; an address with no owner key reverts InvalidCaller; an override owner succeeds.
- Ruled out: key rotation: all four owners are admins; via execute the wallet updates, adds or removes keys; the three setters revert NotFromSelf for another address.
- Ruled out: other keys: ERC-1271 queries (plain, owner-prefixed, unadded) return 0xffffffff; a user op with another key returns nonzero; a relay reverts InvalidSignature or InvalidKeyHash.
- Ruled out: exits: transferFromNative reverts NativeAllowanceExceeded; transferFromToken 0xc95c2f23; batchApproveToken NotFromSelf; initialize InvalidInitialization.
- Ruled out: P-256 owner: validator 2 uses precompile 0x100; ECDSA recovery forwards all gas, so the price change fails nothing; no replay; hook only on 0x0173….
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself (others revert NotFromSelf); proxiableUUID returns the slot on the implementation, reverts on the proxy.
- Ruled out: value: 0 ETH, 24 raw USDT, 41 raw USDC; unpriced tokens not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3451: unbacked sentences dropped; moved to fixed/.
