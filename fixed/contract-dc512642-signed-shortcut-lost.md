---
id: contract-dc512642-signed-shortcut-lost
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
  address: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  code: bytecode
  code_url: https://etherscan.io/address/0xdc512642be8c0e829ead0546ee51061b2b2f472d#code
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
  code: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  is: contract
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  for:
  - evidence-3
  - what
- id: adminslot
  storage: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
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
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: ownerCount()(uint256)
  is: '4'
  says: the wallet has four owner keys
  for:
  - evidence-3
  - what
  - whose
- id: ownerkeys
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xda2f8895'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004c8b3f536eff4541fd4155f8398cee81c30b127c301289ec1a9c3da4c77d7f18797bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e88124d0a48a6fbc361535fc6e1b595fd3cc09f58da3ec9ceea1ed24dc433ddd65404f59eb8808303255b0aeaee235e1970ba850e064315c3ff87fc4277b22c99e42cf'
  says: getOwnerKeys returns four key hashes
  for:
  - evidence-3
  - what
- id: key1
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xc8b3f536eff4541fd4155f8398cee81c30b127c301289ec1a9c3da4c77d7f187'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0xc8b3… uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: key2
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x97bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e88124'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x97bd… uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: key3
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xd0a48a6fbc361535fc6e1b595fd3cc09f58da3ec9ceea1ed24dc433ddd65404f'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xd0a4… uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: key4
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x59eb8808303255b0aeaee235e1970ba850e064315c3ff87fc4277b22c99e42cf'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x59eb… uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: ownkey
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xd5eb7a3e98174d29b07968e515ef3decc95400b47887df1d1c4837f70e3e868c'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - notes
- id: otherkey
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- id: set1
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xe7449fcdc8b3f536eff4541fd4155f8398cee81c30b127c301289ec1a9c3da4c77d7f187'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0xc8b3… has no hook, no expiry, admin set
  for:
  - notes
- id: set2
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xe7449fcd97bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e88124'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x97bd… has no hook, no expiry, admin set
  for:
  - notes
- id: set3
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xe7449fcdd0a48a6fbc361535fc6e1b595fd3cc09f58da3ec9ceea1ed24dc433ddd65404f'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d8770bdef4d28f1bb56433c85b0b699b4cba6b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0xd0a4… has hook 0x4d8770…, no expiry, admin set
  for:
  - notes
- id: set4
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xe7449fcd59eb8808303255b0aeaee235e1970ba850e064315c3ff87fc4277b22c99e42cf'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x59eb… has no hook, no expiry, admin set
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
  - notes
- id: execrandom
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - evidence-2
  - justification
  - what
- id: execself
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - notes
- id: execowner
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xdc512642be8c0e829ead0546ee51061b2b2f472d':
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
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dc512642be8c0e829ead0546ee51061b2b2f472d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - notes
- id: execrot
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dc512642be8c0e829ead0546ee51061b2b2f472d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcc97bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e881240000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xdc512642be8c0e829ead0546ee51061b2b2f472d':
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
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006797bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e88124000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - justification
  - what
- id: relaybad
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- id: vuop
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dc512642be8c0e829ead0546ee51061b2b2f472d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data
  for:
  - justification
  - what
- id: vuopcaller
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dc512642be8c0e829ead0546ee51061b2b2f472d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than the EntryPoint
  for:
  - notes
- id: isig
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  for:
  - notes
- id: isigowner
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x97bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e88124000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under an owner key signed by another key returns 0xffffffff
  for:
  - justification
  - what
- id: isigbad
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  for:
  - notes
- id: addself
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - action
- id: addstr
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- id: updself
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xac4c5fcc97bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e8812400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - action
- id: updstr
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xac4c5fcc97bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e8812400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another address
  for:
  - notes
- id: remself
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xfccc314697bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e88124'
  from: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - action
- id: remstr
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xfccc314697bd03d5511e5eeda8ae28ebadef5f617a3da0bd36a10603ebf3aff566e88124'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another address
  for:
  - notes
- id: upgself
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- id: upgrand
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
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
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x52d1902d'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: toksend
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xb4765db7000000000000000000000000dc512642be8c0e829ead0546ee51061b2b2f472d000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts TokenAllowanceExceeded for a plain address
  for:
  - notes
- id: approve
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- id: initcall
  call: '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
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
  - '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdc512642be8c0e829ead0546ee51061b2b2f472d'
  is: '2'
  says: the wallet holds 2 raw units of USDT (0.000002 USDT)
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
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its four owner keys (three ECDSA, one P-256), the ECDSA key check, the direct execute path and its 0 ETH and 2 raw USDT balance hold on the re-run checks."
  claims: "3f15552479e69653ae3b02c1d4cbda11e40c0bb41bee5d2c6dad7a6a6128ce5b"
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
  claims: "d279aaef54411cfc6f8a0d9e7ec833c7a3662e4d8505ec93cec6f67fafad04ab"
related: []
---

## What happens

This proxy has four owner keys: three ECDSA and one P-256. An ECDSA owner whose account takes real code loses its signed operations and ERC-1271 replies. The owner can still call execute directly; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when the recovered address's hash equals the key hash.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to an owner key, with no signature.
- The [wallet](https://etherscan.io/address/0xdc512642be8c0e829ead0546ee51061b2b2f472d) is a proxy to that logic with four owners (three ECDSA, one P-256); it holds 0 ETH and 2 raw USDT.

## Reviewer notes

### Mechanism

Proxy 0xdc51… is 93 bytes: it reads the EIP-1967 implementation slot and delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator (pc 0x1078) returns 1 for keccak256 of the packed own address, else the owner's validator: 1 ECDSA, 2 P-256 (precompile 0x100), others external. Validator 1 (pc 0x2e50) recovers with a STATICCALL to precompile 1 with all gas, accepting only when keccak256 of the packed recovery equals the key hash (pc 0x2ee8). isValidSignature, validateUserOp (EntryPoint 0x0000000071727de22e5e9d8baf0edac6f37da032 only) and executeWithRelayer use it. execute(Call[]) (0x3f707e6b, pc 0x0d91) hashes CALLER and runs the calls when its validator is nonzero; owners call it directly. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this): owners rotate keys or upgrade through execute. ownerCount is 4: 0xc8b3… uses validator 2; 0x97bd…, 0xd0a4…, 0x59eb… validator 1; 0xd0a4… has hook 0x4d8770…; all have no expiry and admin set. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: signed paths stop, direct execute stays, a 7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): own hash resolves to validator 1, but this proxy has four owner keys (three ECDSA, one P-256); direct execute stays, so PQ-19 signed-shortcut-lost.
- Ruled out: erc1271: the ECDSA branch compares keccak of the recovered address to the key hash; no ERC-1271 branch for owners.
- Ruled out: direct path: execute hashes the caller and runs calls when its validator is nonzero; no owner key reverts InvalidCaller; an override owner succeeds and updates a key.
- Ruled out: key rotation: all four owners have admin set; via execute the wallet updates, adds or removes keys; those functions revert NotFromSelf for others.
- Ruled out: other keys: ERC-1271 queries (plain, owner-prefixed, unadded) return 0xffffffff; a user op with another key returns nonzero; a relay reverts InvalidSignature; an unadded key InvalidKeyHash.
- Ruled out: exits: transferFromNative NativeAllowanceExceeded; transferFromToken TokenAllowanceExceeded; batchApproveToken NotFromSelf; initialize InvalidInitialization.
- Ruled out: P-256 owner: validator 2 uses precompile 0x100; ECDSA recovery forwards all gas, so the price change fails nothing; no replay; hook 0x4d8770… only on 0xd0a4….
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself (others revert NotFromSelf); proxiableUUID returns the slot on the implementation, reverts on the proxy.
- Ruled out: value: 0 ETH, 2 raw USDT (about $0.000002, rounds to $0); unpriced tokens and NFTs not scanned.
- Ruled out: decompiled listing was a lead; every sentence rests on bytecode or node-call checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
