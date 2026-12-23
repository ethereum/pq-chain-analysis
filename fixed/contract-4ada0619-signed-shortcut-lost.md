---
id: contract-4ada0619-signed-shortcut-lost
format: 2
title: Wallet owners lose signed operations if their accounts take real code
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
  address: '0x4ada061981691da34dd1998e67f143824c065941'
  code: bytecode
  code_url: https://etherscan.io/address/0x4ada061981691da34dd1998e67f143824c065941#code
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
  code: '0x4ada061981691da34dd1998e67f143824c065941'
  is: contract
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0x4ada061981691da34dd1998e67f143824c065941'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0x4ada061981691da34dd1998e67f143824c065941'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  for:
  - evidence-3
  - what
- id: adminslot
  storage: '0x4ada061981691da34dd1998e67f143824c065941'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: initslot
  storage: '0x4ada061981691da34dd1998e67f143824c065941'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the wallet''s initialization slot is 1: it is already initialized'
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
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: ownerCount()(uint256)
  is: '4'
  says: the wallet has four owner keys
  for:
  - evidence-3
  - what
  - whose
- id: ownerkeys
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xda2f8895'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000042c03431d20f957ba6b04d50622568030e01d76b5c508d3abdbd72d914c05c2441fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb117ed66d2c1aafe4c79d67309faf777cbe4f0c1c21ac1ad8cefd5b0bf5fc9510cf6c6f315c2461604cc19f107ecfcd94d05c4e671ab03997a0c67348d28a7800'
  says: getOwnerKeys returns four key hashes
  for:
  - evidence-1
  - evidence-3
  - what
  - whose
- id: val1
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x2c03431d20f957ba6b04d50622568030e01d76b5c508d3abdbd72d914c05c244'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0x2c03… uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: val2
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x1fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x1fe9… uses the built-in ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - what
- id: val3
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x117ed66d2c1aafe4c79d67309faf777cbe4f0c1c21ac1ad8cefd5b0bf5fc9510'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x117e… uses the built-in ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - what
- id: val4
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xcf6c6f315c2461604cc19f107ecfcd94d05c4e671ab03997a0c67348d28a7800'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xcf6c… uses the built-in ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - what
- id: set1
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0x2c03431d20f957ba6b04d50622568030e01d76b5c508d3abdbd72d914c05c244'
  is:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0x2c03… uses validator 2 with no hook, no expiry, admin set
  for:
  - notes
- id: set2
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0x1fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0x1fe9… has no hook, no expiry, is an admin and is not expired
  for:
  - notes
- id: set3
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0x117ed66d2c1aafe4c79d67309faf777cbe4f0c1c21ac1ad8cefd5b0bf5fc9510'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x4D8770bdeF4d28F1bb56433C85b0b699B4cba6B9'
  - 0
  - true
  - false
  says: owner key 0x117e… has hook 0x4D87…, no expiry, is an admin and is not expired
  for:
  - notes
- id: set4
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0xcf6c6f315c2461604cc19f107ecfcd94d05c4e671ab03997a0c67348d28a7800'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0xcf6c… has no hook, no expiry, is an admin and is not expired
  for:
  - notes
- id: ownkey
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x6ffba9fa8d8feda5e055c2340e3e6a62ffe492158ff3a55c66e475d4fcf064ae'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - notes
- id: otherkey
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- id: ecdsa
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA branch recovers the signer with a STATICCALL to precompile 1, forwarding all gas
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
  says: validator 1 takes the ECDSA branch; validator 2 the P-256 branch
  for:
  - what
- id: p256
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551
  says: the second validator branch carries the P-256 group order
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
  says: isValidSignature accepts a plain signature only when it recovers to the wallet itself
  for:
  - notes
- id: execrandom
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - evidence-2
- id: execself
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4ada061981691da34dd1998e67f143824c065941'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - evidence-2
- id: execowner
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x4ada061981691da34dd1998e67f143824c065941':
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
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000004ada061981691da34dd1998e67f143824c06594100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0x4ada061981691da34dd1998e67f143824c065941'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - notes
- id: execrot
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000004ada061981691da34dd1998e67f143824c065941000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcc1fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x4ada061981691da34dd1998e67f143824c065941':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000b'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99257': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key added, that owner's execute call updates an owner key
  for:
  - action
- id: addself
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4ada061981691da34dd1998e67f143824c065941'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - notes
- id: addstr
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- id: updself
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xac4c5fcc1fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4ada061981691da34dd1998e67f143824c065941'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - notes
- id: updstr
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xac4c5fcc1fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another address
  for:
  - notes
- id: remself
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xfccc31461fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb'
  from: '0x4ada061981691da34dd1998e67f143824c065941'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - notes
- id: remstr
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xfccc31461fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another address
  for:
  - notes
- id: upgself
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4ada061981691da34dd1998e67f143824c065941'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- id: upgrand
  call: '0x4ada061981691da34dd1998e67f143824c065941'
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
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: toksend
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xb4765db70000000000000000000000004ada061981691da34dd1998e67f143824c065941000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts for a plain address
  for:
  - notes
- id: approve
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- id: initcall
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x466e548300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xf92ee8a9'
  says: 'initialize reverts InvalidInitialization: the wallet is already initialized'
  for:
  - notes
- id: isig
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query with a plain signature by another key is refused
  for:
  - what
- id: isigowner
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x1fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under an owner key hash signed by another key is refused
  for:
  - notes
- id: isigbad
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under a key hash the wallet never added is refused
  for:
  - notes
- id: vuop
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000004ada061981691da34dd1998e67f143824c065941000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data
  for:
  - what
- id: vuopcaller
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000004ada061981691da34dd1998e67f143824c065941000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts NotEntryPoint from another address
  for:
  - notes
- id: relay
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000671fe9be77ca2f2b83b0d370d8f537e08161404c51dd7d9595162e30f7d1622ddb000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - what
- id: relaybad
  call: '0x4ada061981691da34dd1998e67f143824c065941'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4ada061981691da34dd1998e67f143824c065941'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ada061981691da34dd1998e67f143824c065941'
  is: '9'
  says: the wallet holds 9 raw units of USDT (0.000009 USDT)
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
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its four owner keys (three ECDSA, one P-256), the ECDSA key check, the direct execute path and its 0 ETH and 9 raw USDT balance hold on the re-run checks."
  claims: "ec78f85f32924535b0956011c63636f3c661f4cc376f339119a27f3340b5a057"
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
  claims: "cb1ff7e660c978f479f02fc2fcb9a7eea917ecc07bdcf2dba1b00a35c743eaf4"
related: []
---

## What happens

This proxy wallet has four owner keys: three checked with ECDSA and one with P-256. An ECDSA owner whose account takes real code loses its signed user operations, relayed calls and ERC-1271 replies, but can still call execute directly from its address; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when its hash equals a stored owner key.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to a live owner key, with no signature.
- The [wallet](https://etherscan.io/address/0x4ada061981691da34dd1998e67f143824c065941) is a proxy to that logic with four owners (three ECDSA, one P-256); it holds 0 ETH and 9 raw units of USDT (0.000009 USDT).

## Reviewer notes

### Mechanism

Proxy 0x4ada…c941 is 93 bytes: it reads the EIP-1967 slot and delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator returns 1 for keccak256 of the packed own address, else a stored owner's validator. Validator 1 is the ECDSA branch: a STATICCALL to precompile 1 with all gas, accepted when keccak of the packed recovery equals the key hash. Validator 2 is the P-256 branch (precompile 0x100). ownerCount is 4: 0x1fe9…, 0x117e…, 0xcf6c… use validator 1, 0x2c03… validator 2; 0x117e… has hook 0x4D8770…. isValidSignature, validateUserOp and executeWithRelayer check signatures through it. execute(Call[]) (0x3f707e6b) hashes CALLER and runs the calls when its validator is nonzero; a random address reverts InvalidCaller. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this); an owner rotates keys or upgrades via execute. Under EIP-8151 ecrecover returns nothing for an ECDSA owner whose account takes real code: its signed paths stop, the direct execute call stays, and an EIP-7702 delegation works.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): this 93-byte proxy has four owner keys (three ECDSA, one P-256); its own address hash resolves to validator 1, but owners sign and can call execute directly, so this is a signed-shortcut notice, not own-key-only.
- Ruled out: erc1271 for owners: the ECDSA branch recovers with ecrecover and compares keccak of the recovery to the key hash; a query signed by another key returns 0xffffffff.
- Ruled out: direct path: execute runs calls when the caller's address hashes to a live owner key; a random address reverts InvalidCaller; with a test owner key added, execute succeeds.
- Ruled out: key rotation: all four owners are admins; via execute the wallet adds, updates or removes an owner key (self-calls succeed; another address reverts NotFromSelf).
- Ruled out: other keys: a user operation or relayed batch signed by another key fails; an unadded key has no validator.
- Ruled out: non-owner exits: transferFromNative reverts NativeAllowanceExceeded; transferFromToken and batchApproveToken revert; initialize reverts InvalidInitialization (already initialized).
- Ruled out: P-256 owners: validator 2 checks P-256 via precompile 0x100 without ecrecover; fixed gas: the ECDSA recovery forwards all gas.
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself (others revert NotFromSelf); proxiableUUID returns the slot on the implementation, reverts on the proxy; admin slot zero.
- Ruled out: hook: owner 0x117e… has hook 0x4D8770…; the other three owners have none.
- Ruled out: value: 0 ETH and 9 raw USDT (0.000009 USDT, priced $0); unpriced tokens not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
