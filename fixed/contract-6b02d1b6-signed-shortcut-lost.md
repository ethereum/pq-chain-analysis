---
id: contract-6b02d1b6-signed-shortcut-lost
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
  address: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b02d1b667c080f4fd3f2000099b901d9fdeb366#code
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
action: Tell ECDSA owners to call execute directly, or have an admin owner rotate their key, before their accounts
  take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: contract
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  for:
  - evidence-3
  - what
- id: adminslot
  storage: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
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
- id: getfactory
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xfdfdca0f'
  is: '0x0000000000000000000000005c328f3b5f117ffc693378a2c5b16c4f80f86295'
  says: getImmutableFactory returns the address appended after the proxy code
  for:
  - notes
- id: owners
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: ownerCount()(uint256)
  is: '4'
  says: the wallet has four owner keys
  for:
  - evidence-3
  - what
  - whose
- id: ownerkeys
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xda2f8895'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000049f0887edb513a258f269d6cb500ffa2091be6277cf7f66d805405b3ba0079b37224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e1819e13eaef716b8a9db0cb2119e79bccd634be8ddcbe233fa0c86274f9c0b8e330af55465b02636e53c027fc01ba75c15101a60c21bea8b6b70acac2e851db4903'
  says: getOwnerKeys returns four key hashes
  for:
  - evidence-3
  - what
- id: key1
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x9f0887edb513a258f269d6cb500ffa2091be6277cf7f66d805405b3ba0079b37'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0x9f08… uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: key2
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e181'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x224e… uses the ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: key3
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x9e13eaef716b8a9db0cb2119e79bccd634be8ddcbe233fa0c86274f9c0b8e330'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x9e13… uses the ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: key4
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xaf55465b02636e53c027fc01ba75c15101a60c21bea8b6b70acac2e851db4903'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xaf55… uses the ECDSA validator (1)
  for:
  - evidence-3
  - what
- id: ownkey
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xbab892efbe0c066caa17c5684fb318ac9ac53092edc44ba323f6211c242391c2'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - notes
- id: otherkey
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- id: set1
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xe7449fcd9f0887edb513a258f269d6cb500ffa2091be6277cf7f66d805405b3ba0079b37'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x9f08… uses validator 2, no hook, no expiry, admin flag set
  for:
  - action
- id: set2
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xe7449fcd224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e181'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x224e… uses validator 1, no hook, no expiry, admin flag set
  for:
  - action
- id: set3
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xe7449fcd9e13eaef716b8a9db0cb2119e79bccd634be8ddcbe233fa0c86274f9c0b8e330'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d8770bdef4d28f1bb56433c85b0b699b4cba6b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x9e13… uses validator 1, hook 0x4d8770…, no expiry, admin flag set
  for:
  - action
- id: set4
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xe7449fcdaf55465b02636e53c027fc01ba75c15101a60c21bea8b6b70acac2e851db4903'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0xaf55… uses validator 1, no hook, no expiry, admin flag set
  for:
  - action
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
  says: execute hashes the caller's address, looks its validator up, and reverts InvalidCaller when it has none
  for:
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
- id: selfkh
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  says: a key hash equal to keccak of the packed own address gets validator 1; others read the stored owner (pc
    0x107c)
  for:
  - notes
- id: execrandom
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - evidence-2
- id: execself
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - notes
- id: execowner
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366':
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
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000006b02d1b667c080f4fd3f2000099b901d9fdeb36600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - notes
- id: execrot
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000006b02d1b667c080f4fd3f2000099b901d9fdeb366000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcc224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e1810000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366':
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
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e181000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - what
- id: relaybad
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- id: vuop
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b02d1b667c080f4fd3f2000099b901d9fdeb366000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data
  for:
  - what
- id: vuopcaller
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b02d1b667c080f4fd3f2000099b901d9fdeb366000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than the EntryPoint
  for:
  - notes
- id: isig
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  for:
  - notes
- id: isigowner
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e181000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under an owner key signed by another key returns 0xffffffff
  for:
  - what
- id: isigbad
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  for:
  - notes
- id: addself
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - action
- id: addstr
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- id: updself
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xac4c5fcc224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e18100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - action
- id: updstr
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xac4c5fcc224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e18100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another address
  for:
  - notes
- id: remself
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xfccc3146224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e181'
  from: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - action
- id: remstr
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xfccc3146224e641837ca6d450c6a14abd5a17d63ad6439d50624b9b8e68b8ad5f021e181'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another address
  for:
  - notes
- id: upgself
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- id: upgrand
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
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
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: toksend
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xb4765db70000000000000000000000006b02d1b667c080f4fd3f2000099b901d9fdeb366000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts for a plain address
  for:
  - notes
- id: approve
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- id: initcall
  call: '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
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
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet holds 0 ETH
  for:
  - evidence-3
  - what
  - whose
- id: tok-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USDT balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USDC balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's WETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's stETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's wstETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's WBTC balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's DAI balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USDS balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USDe balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-susde
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's sUSDe balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's weETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's cbBTC balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-susds
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's sUSDS balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's sDAI balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's rETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-cbeth
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's cbETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's LINK balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-pyusd
  call: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's PYUSD balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-fdusd
  call: '0xc5f0f7b66764f6ec8c8dff7ba683102295e16409'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's FDUSD balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-usd1
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USD1 balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USDtb balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-tbtc
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's tBTC balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-lbtc
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's LBTC balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's UNI balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's AAVE balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's MKR balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's SKY balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's LDO balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's SHIB balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's CRV balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's crvUSD balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-gho
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's GHO balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-frax
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's FRAX balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's LUSD balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's TUSD balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-usdp
  call: '0x8e870d67f660d95d5be530380d0ec0bd388289e1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USDP balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's ezETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-meth
  call: '0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's mETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's PAXG balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's XAUt balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's RLUSD balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-usd0
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USD0 balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-comp
  call: '0xc00e94cb662c3520282e6f5717214004a7f26888'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's COMP balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-snx
  call: '0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's SNX balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's 1INCH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's GRT balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's APE balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's ARB balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's BNB balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-wlfi
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's WLFI balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-rseth
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's rsETH balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-apxusd
  call: '0x98a878b1cd98131b271883b390f68d2c90674665'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's apxUSD balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-apyusd
  call: '0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's apyUSD balance is 0 raw units
  for:
  - evidence-3
  - what
  - whose
- id: tok-usdf
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b02d1b667c080f4fd3f2000099b901d9fdeb366'
  is: '0'
  says: the wallet's USDf balance is 0 raw units
  for:
  - evidence-3
  - what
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
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-166"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its four owner keys (three ECDSA, one P-256), the ECDSA key check, the direct execute path and its 0 ETH and none of the 54 priced tokens hold on the re-run checks."
  claims: "0eea7c45cbe413780e32c9f7a1d95199ae04d1fef5b6da395af77f31458d6379"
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
  claims: "e05520e29d8a66722d5d44f27e09014c9020ce898ef9d2b4faad2199230aa372"
related: []
---

## What happens

This proxy has four owners: three ECDSA, one P-256. An ECDSA owner whose account takes real code loses its signed replies, user operations and relayed batches, but can still call execute directly; an EIP-7702 delegation works. The address holds 0 ETH.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when the recovered address's hash equals the key hash.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet with no signature when the caller's address hashes to an owner key.
- The [wallet](https://etherscan.io/address/0x6b02d1b667c080f4fd3f2000099b901d9fdeb366) is a proxy to that logic with four owners (three ECDSA, one P-256); it holds 0 ETH and none of the 54 priced tokens at the block.

## Reviewer notes

### Mechanism

Proxy 0x6b02… is 93 bytes: a 61-byte EIP-1967 proxy that delegatecalls its slot's target, then a 32-byte word. The slot holds 0x36d3…8c0d (23,615 bytes). getVerifiedValidator returns 1 for keccak of the packed own address, else the key hash's stored validator. Validator 1 is ECDSA: a STATICCALL to precompile 1 with all gas accepts when keccak256 of the packed recovery equals the key hash (pc 0x2ee8). Validator 2 is P-256 (precompile 0x100); others external. ownerCount is 4: 0x9f08… validator 2; 0x224e…, 0x9e13…, 0xaf55… validator 1; all four admins; 0x9e13… hook 0x4d8770…; no expiry. isValidSignature, validateUserOp (EntryPoint only) and executeWithRelayer use this check. execute(Call[]) (0x3f707e6b) hashes CALLER and runs the calls when its validator is nonzero; a self-call needs the caller's admin flag. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this); an admin owner rotates keys or upgrades via execute. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: signed paths stop, direct execute stays, a 7702 delegation works.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): a 93-byte proxy with four owners (three ECDSA, one P-256), not a 7702 delegation; own key hash also validator 1; PQ-19.
- Ruled out: erc1271: the ECDSA branch compares keccak of the recovery to the key hash; ERC-1271 queries return 0xffffffff; a user op with another key returns nonzero; a relay reverts InvalidSignature; an unadded key reverts InvalidKeyHash.
- Ruled out: direct path: execute runs calls when CALLER's hash has a validator; a random caller reverts InvalidCaller; an admin override succeeds; ownerAt(99) reverts IndexOutOfBounds.
- Ruled out: key rotation: addOwner, updateOwner, removeOwner and upgradeToAndCall need the wallet itself; all four owners are admins; execute rotates a key.
- Ruled out: exits: transferFromNative, transferFromToken, batchApproveToken and initialize revert (0xc98f1814, 0xc95c2f23, 0xa575ba1c, 0xf92ee8a9).
- Ruled out: P-256: validator 2 uses precompile 0x100, not ecrecover; ECDSA recovery forwards all gas; no replay; hook 0x4d8770… on 0x9e13… only.
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself; proxiableUUID returns the slot on the implementation, reverts on the proxy; an admin owner upgrades.
- Ruled out: value: 0 ETH; the old $1,338 is not the block state; unpriced tokens not scanned.
- Ruled out: breaks-by-itself: no replay and no fixed gas amount; the ECDSA recovery forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
