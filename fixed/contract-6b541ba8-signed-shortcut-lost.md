---
id: contract-6b541ba8-signed-shortcut-lost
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
  address: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b541ba8efebdae6860c332639acf3e9fff19f10#code
  proxy_of: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  copies: 114470
  family: 116a29a2fbac870e2d674ad40b02ef2e
  upgradeable: 'yes'
value:
  usd: 388
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell ECDSA owners to call execute directly, or rotate their key, before their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: contract
  bytes: 797
  says: 'the wallet has 797 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  has: 5b600036818037808036817f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d82803e156102e3573d90f35b3d90fd
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target with all gas
  for:
  - evidence-3
  - what
- id: initselector
  bytecode: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  has: 63d1f57894
  says: the proxy carries initialize(address,bytes), selector 0xd1f57894
  for:
  - notes
- id: initcall
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: initialize(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  reverts_with: '0xc28d69c7'
  says: 'initialize reverts WalletInitialized: the implementation slot is already set'
  for:
  - notes
- id: implslot
  storage: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the implementation slot holds the wallet logic 0x36d3...8c0d
  for:
  - evidence-3
  - what
- id: adminslot
  storage: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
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
  - what
- id: owners
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: ownerCount()(uint256)
  is: '2'
  says: the wallet has two owner keys
  for:
  - evidence-3
  - what
  - whose
- id: ownerkeys
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xda2f8895'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002a1acd6f2f2ed2e2cee65e013edad98939678ae503bb1ea845bafb2107c973a6708418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa94'
  says: 'getOwnerKeys returns two key hashes: 0xa1ac... and 0x0841...'
  for:
  - evidence-3
  - what
- id: key1
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xa1acd6f2f2ed2e2cee65e013edad98939678ae503bb1ea845bafb2107c973a67'
  is: '0x000000000000000000000000a9215f1afa5e2a5bb924f53186934b5da3459fe8'
  says: owner key 0xa1ac... is checked by the external validator contract 0xA921...9fe8
  for:
  - evidence-3
  - what
- id: key1code
  code: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  is: contract
  bytes: 176
  says: the external validator is a contract with 176 bytes of code
  for:
  - what
- id: extimpl
  storage: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000047f00fd16ccfdcec08617373f524a5e68ac8a29a'
  says: the external validator is a proxy whose implementation slot holds 0x47f00f...
  for:
  - notes
- id: key2
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x08418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa94'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner key 0x0841... uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - justification
  - what
- id: ownkey
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x0cababf689a2e771fb274bb198e0290c4211fef884c51ad7f628e5c4805d1926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - notes
- id: otherkey
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- id: set1
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xe7449fcda1acd6f2f2ed2e2cee65e013edad98939678ae503bb1ea845bafb2107c973a67'
  is: '0x000000000000000000000000a9215f1afa5e2a5bb924f53186934b5da3459fe80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0xa1ac... has validator 0xA921..., no hook, no expiry, admin set
  for:
  - notes
- id: set2
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xe7449fcd08418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa94'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x0841... has validator 1, no hook, no expiry, admin set
  for:
  - notes
- id: ecdsa
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA branch recovers the signer with a STATICCALL to the ecrecover precompile, forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: khcmp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff19606083901b16602082015290915087906034016040516020818303038152906040528051906020012014
  says: the ECDSA branch compares keccak of the recovered address with the key hash
  for:
  - action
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
- id: extsel
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: validateSignature(bytes32,bytes32,bytes)
  says: the external validator branch calls validateSignature(bytes32,bytes32,bytes), selector 0x9b2c81d3
  for:
  - notes
- id: selfkh
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  says: a key hash equal to keccak256 of the packed own address gets validator 1; others read the stored owner
  for:
  - notes
- id: selfsig
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f60e11b
  says: isValidSignature returns the magic value when a plain signature recovers to the wallet's own address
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
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - evidence-2
- id: execself
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - notes
- id: execowner
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x6b541ba8efebdae6860c332639acf3e9fff19f10':
      stateDiff:
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key for that address, execute called from the owner succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ovkey
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
  override:
    '0x6b541ba8efebdae6860c332639acf3e9fff19f10':
      stateDiff:
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: under the same override, the key hash of 0xbeef resolves to the ECDSA validator (1)
  for:
  - notes
- id: execrun
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000006b541ba8efebdae6860c332639acf3e9fff19f1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - action
- id: isig
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  for:
  - notes
- id: isigowner
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x08418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa94000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under an owner key signed by another key returns 0xffffffff
  for:
  - justification
  - what
- id: isigbad
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  for:
  - notes
- id: isigext
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xa1acd6f2f2ed2e2cee65e013edad98939678ae503bb1ea845bafb2107c973a67000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under the external-validator key signed by another key returns 0xffffffff
  for:
  - notes
- id: vuop
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b541ba8efebdae6860c332639acf3e9fff19f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data
  for:
  - justification
  - what
- id: vuopcaller
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b541ba8efebdae6860c332639acf3e9fff19f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than the EntryPoint
  for:
  - notes
- id: relayown
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006708418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa94000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - justification
  - what
- id: relaybad
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- id: addself
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - action
- id: addstr
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- id: updself
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xac4c5fcc08418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa9400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - action
- id: updstr
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xac4c5fcc08418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa9400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another address
  for:
  - notes
- id: remself
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xfccc314608418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa94'
  from: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - action
- id: remstr
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xfccc314608418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa94'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another address
  for:
  - notes
- id: upgself
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- id: upgrand
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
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
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: toksend
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xb4765db70000000000000000000000006b541ba8efebdae6860c332639acf3e9fff19f10000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts TokenAllowanceExceeded for a plain address
  for:
  - notes
- id: approve
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- id: initcall2
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x466e548300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xf92ee8a9'
  says: 'the wallet''s initialize reverts InvalidInitialization: it is already initialized'
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: '8606362047780684'
  says: the wallet holds 0.008606362047780684 ETH
  for:
  - evidence-3
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: '370815583'
  says: the wallet holds 370.815583 USDT
  for:
  - evidence-3
  - whose
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  is: '2000000'
  says: the wallet holds 2 USDC
  for:
  - evidence-3
  - whose
- id: usdtdec
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: '6'
  says: USDT has 6 decimals
  for:
  - evidence-3
- id: usdtsym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the token is USDT
  for:
  - evidence-3
- id: usdcdec
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: '6'
  says: USDC has 6 decimals
  for:
  - evidence-3
- id: usdcsym
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the token is USDC
  for:
  - evidence-3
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
- id: execrot
  call: '0x6b541ba8efebdae6860c332639acf3e9fff19f10'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000006b541ba8efebdae6860c332639acf3e9fff19f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcc08418f8994b860314b65109b9079bde7ffa994879f1deb3bdb0f995b5833fa940000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x6b541ba8efebdae6860c332639acf3e9fff19f10':
      stateDiff:
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key for that address, the owner's execute call updates an owner key
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-166"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy, owner keys, ECDSA key check, direct execute path, balances and amended-text coverage hold on the re-run checks; source fetch failed because Blockscout returned HTTP 403 and the card is bytecode evidence."
  claims: "52366f158c181a2595cfbacba78b70e6b9679bf9af9bc994c785c79dc55da86c"
- who: "reader-166, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy, owner keys, ECDSA key check, direct execute path, balances and amended-text coverage hold on the re-run checks; source fetch failed because Blockscout returned HTTP 403 and the card is bytecode evidence."
  claims: "52366f158c181a2595cfbacba78b70e6b9679bf9af9bc994c785c79dc55da86c"
related: []
---

## What happens

This proxy has two owner keys: one is checked by the built-in ECDSA validator and one by an external validator contract. An ECDSA owner whose account takes real code loses its signed operations and ERC-1271 replies, but can still call execute directly; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it when the recovered address's hash equals the key hash.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to an owner key, with no signature.
- The [wallet](https://etherscan.io/address/0x6b541ba8efebdae6860c332639acf3e9fff19f10) is a proxy to that logic with two owners (one ECDSA, one external validator); it holds 0.008606362047780684 ETH, 370.815583 USDT and 2 USDC.

## Reviewer notes

### Mechanism

Proxy 0x6b54... is 797 bytes: it reads the EIP-1967 slot and delegatecalls 0x36d3...8c0d (23,615 bytes); its initialize(address,bytes) (0xd1f57894) reverts WalletInitialized (0xc28d69c7) because the slot is set. getVerifiedValidator returns 1 for keccak256 of the packed own address, else the key hash's stored validator. Validator 1 is ECDSA: STATICCALL to precompile 1 with all gas, accepting when keccak256 of the packed recovery equals the key hash; validator 2 is P-256; others call an external validator's validateSignature(bytes32,bytes32,bytes) (0x9b2c81d3). ownerCount is 2: key 0xa1ac... has validator 0xA921... (a contract), key 0x0841... validator 1 (ECDSA); both admin, no hook, no expiry. isValidSignature, validateUserOp (EntryPoint only) and executeWithRelayer use this check. execute(Call[]) (0x3f707e6b) hashes CALLER, looks its validator up and runs the calls when nonzero. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this). Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: signed paths stop, direct execute stays, a 7702 delegation works.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): the own-key hash resolves to validator 1, but this proxy has two owners (one ECDSA, one external), so the issue is the ECDSA owner's lost signed shortcut.
- Ruled out: erc1271: the ECDSA branch compares keccak of the recovery to the key hash; no ERC-1271 branch stands beside it.
- Ruled out: direct path: execute runs calls when CALLER's hash has a validator; a random caller reverts InvalidCaller; an override owner succeeds.
- Ruled out: key rotation: the wallet itself can add, update and remove owner keys; addOwner, updateOwner and removeOwner revert NotFromSelf for others.
- Ruled out: other keys: ERC-1271 queries (plain, owner-prefixed, external-prefixed, unadded) return 0xffffffff; a user op returns nonzero; a relay reverts InvalidSignature; an unadded key InvalidKeyHash.
- Ruled out: exits: transferFromNative NativeAllowanceExceeded; transferFromToken TokenAllowanceExceeded; batchApproveToken NotFromSelf; initialize InvalidInitialization (logic) and WalletInitialized (proxy).
- Ruled out: fixed-gas-recovery: the ECDSA recovery forwards all gas, so the price change fails nothing; no replay.
- Ruled out: external validator: key 0xa1ac... uses contract 0xA921... (176-byte proxy to 0x47f00f...); the ECDSA claim rests on key 0x0841... (validator 1).
- Ruled out: upgrade: upgradeable stands: upgradeToAndCall succeeds only from the wallet itself (an owner via execute); proxiableUUID returns the slot on the implementation, reverts on the proxy.
- Ruled out: value: 0.008606362047780684 ETH, 370.815583 USDT and 2 USDC; unpriced tokens not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
