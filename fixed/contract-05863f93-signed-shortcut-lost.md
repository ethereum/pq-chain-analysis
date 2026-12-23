---
id: contract-05863f93-signed-shortcut-lost
format: 2
title: Wallet's ECDSA owners lose signed paths if their accounts take real code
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
  address: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  code: bytecode
  code_url: https://etherscan.io/address/0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8#code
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
  code: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: contract
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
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
  storage: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is zero
  for:
  - notes
- id: initslot
  storage: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '1'
  says: 'the wallet''s initialization slot is 1: it is already initialized'
  for:
  - notes
- id: vdisp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e5056
  says: validator 1 takes the ECDSA branch; validator 2 the P-256 branch; others an external validator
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
- id: execguard
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff193360601b1660208201525f906034016040516020818303038152906040528051906020012090505f610dd382611078565b90506001600160a01b038116610e1c57
  says: execute hashes the caller's address, looks its validator up, and runs the calls when it is nonzero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selfkh
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  says: getVerifiedValidator returns 1 for the hash of the wallet's own address
  for:
  - notes
- id: selfsig
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f60e11b
  says: isValidSignature accepts a plain signature only when it recovers to the wallet itself
  for:
  - notes
- id: owners
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: ownerCount()(uint256)
  is: '6'
  says: the wallet has six owner keys
  for:
  - evidence-3
  - what
- id: ownerkeys
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0xda2f8895'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000006f4c13026ca49640705ecb2d735f463b9e66cef7980b45589d7e20d1f4f7942f1838e955fef4ea4572b0e8e772be1e3e226da59b0a250e99af668c49b8c66992701a239032d9690a128fb8d25d7e453bec8440ebee8df2442fad1ffbb4e19988a9b57fa4726b8e9ad67dce356a74b3e024b85690896467af003e5490bf1e91e3acace3d20872f5a567405d3f3f50612ab7cef70fc38608c3de328f5ce9580b630d325918cd3bd2a81739fc42f35be312a342ee40ba0327246f3227f1380b051cf'
  says: getOwnerKeys returns six key hashes
  for:
  - evidence-1
  - evidence-3
  - what
- id: val1
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xf4c13026ca49640705ecb2d735f463b9e66cef7980b45589d7e20d1f4f7942f1'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0xf4c1… uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: val2
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x838e955fef4ea4572b0e8e772be1e3e226da59b0a250e99af668c49b8c669927'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0x838e… uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: val3
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x01a239032d9690a128fb8d25d7e453bec8440ebee8df2442fad1ffbb4e19988a'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0x01a2… uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- id: val4
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x9b57fa4726b8e9ad67dce356a74b3e024b85690896467af003e5490bf1e91e3a'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x9b57… uses the ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - what
- id: val5
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xcace3d20872f5a567405d3f3f50612ab7cef70fc38608c3de328f5ce9580b630'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xcace… uses the ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - what
- id: val6
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xd325918cd3bd2a81739fc42f35be312a342ee40ba0327246f3227f1380b051cf'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xd325… uses the ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - what
- id: ownkey
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x6f9a40c50da9959b11d976b41d6905f6b7d829c0fc5786b50b5b2b52b51f85f6'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - evidence-2
- id: otherkey
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- id: set1
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0x9b57fa4726b8e9ad67dce356a74b3e024b85690896467af003e5490bf1e91e3a'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0x9b57… has no hook, no expiry, is an admin and is not expired
  for:
  - notes
- id: set4
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0xcace3d20872f5a567405d3f3f50612ab7cef70fc38608c3de328f5ce9580b630'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x4d8770bdef4d28f1bb56433c85b0b699b4cba6b9'
  - 0
  - true
  - false
  says: owner key 0xcace… has hook 0x4d8770…, no expiry, is an admin and is not expired
  for:
  - notes
- id: set6
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0xd325918cd3bd2a81739fc42f35be312a342ee40ba0327246f3227f1380b051cf'
  is:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0xd325… has no hook, no expiry, is an admin and is not expired
  for:
  - notes
- id: setp
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  fn: getOwnerSettings(bytes32)(address,address,uint40,bool,bool)
  args:
  - '0xf4c13026ca49640705ecb2d735f463b9e66cef7980b45589d7e20d1f4f7942f1'
  is:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - true
  - false
  says: owner key 0xf4c1… uses validator 2 with no hook, no expiry, admin set
  for:
  - notes
- id: execrandom
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - evidence-2
  - justification
  - what
- id: execself
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execowner
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000f'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99259': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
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
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005863f93263cc16b8c2cfe8c0147ecd3d59215a8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcc9b57fa4726b8e9ad67dce356a74b3e024b85690896467af003e5490bf1e91e3a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000f'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99259': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with an owner key added, that owner's execute call updates an owner key
  for:
  - action
- id: addself
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - notes
- id: addstr
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- id: updself
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0xac4c5fcc9b57fa4726b8e9ad67dce356a74b3e024b85690896467af003e5490bf1e91e3a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - notes
- id: remself
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0xfccc31469b57fa4726b8e9ad67dce356a74b3e024b85690896467af003e5490bf1e91e3a'
  from: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - notes
- id: upgself
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- id: upgrand
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: upgradeToAndCall reverts NotFromSelf for another address
  for:
  - notes
- id: pull
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: toksend
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0xb4765db700000000000000000000000005863f93263cc16b8c2cfe8c0147ecd3d59215a8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts for a plain address
  for:
  - notes
- id: approve
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- id: initcall
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x466e548300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xf92ee8a9'
  says: 'initialize reverts InvalidInitialization: the wallet is already initialized'
  for:
  - notes
- id: isig
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x1626ba7e222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  for:
  - notes
- id: isigowner
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x1626ba7e2222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000679b57fa4726b8e9ad67dce356a74b3e024b85690896467af003e5490bf1e91e3a000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: an ERC-1271 query under an ECDSA owner key signed by another key returns 0xffffffff
  for:
  - what
- id: isigbad
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x1626ba7e2222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  for:
  - notes
- id: vuop
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000602222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005863f93263cc16b8c2cfe8c0147ecd3d59215a8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data
  for:
  - what
- id: vuopcaller
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000602222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005863f93263cc16b8c2cfe8c0147ecd3d59215a8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than the EntryPoint
  for:
  - notes
- id: relay
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000679b57fa4726b8e9ad67dce356a74b3e024b85690896467af003e5490bf1e91e3a000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - what
- id: relaybad
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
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
  call: '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: '78'
  says: the wallet holds 78 raw units of USDT (0.000078 USDT)
  for:
  - evidence-3
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8'
  is: '2100'
  says: the wallet holds 2,100 raw units of USDC (0.0021 USDC)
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
  note: "tools/verify_card.py, another model, from --prepare: The proxy and its six owner keys, the ECDSA owner check and the direct execute path, and the wallet's 0 ETH, 78 raw USDT and 2,100 raw USDC balance all hold on the re-run checks."
  claims: "53c8a8ce86068fcfb060283992cc34140555104d73c17c9632ed7e0894e7c448"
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
  claims: "c6fa5aa2344d024429233236b4cf3a572405bf689131a6179a738887b8a7771d"
related: []
---

## What happens

This proxy wallet has six owner keys: three checked with ECDSA and three with P-256. An ECDSA owner whose account takes real code loses its signed user operations, relayed calls and ERC-1271 replies, but can still call execute directly from its address. An EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when its hash equals a stored owner key.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to a live owner key, with no signature.
- The [wallet](https://etherscan.io/address/0x05863f93263cc16b8c2cfe8c0147ecd3d59215a8) is a proxy to that logic with six owners (three ECDSA, three P-256); it holds 0 ETH, 78 raw USDT and 2,100 raw USDC.

## Reviewer notes

### Mechanism

Proxy 0x0586… is 93 bytes: it reads the EIP-1967 slot and delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator returns 1 for keccak256 of the packed own address, else the key hash's stored validator. Validator 1 is the ECDSA branch (pc 0x2e50): it recovers the signer with a STATICCALL to precompile 1 with all gas and accepts when keccak256 of the packed recovery equals the key hash. Validator 2 is the P-256 branch at pc 0x2f2f (precompile 0x100); others external validators. ownerCount is 6: 0xf4c1…, 0x838e…, 0x01a2… resolve to validator 2; 0x9b57…, 0xcace…, 0xd325… to validator 1; 0xcace… has hook 0x4d8770…, others none; the ECDSA owners are admins with no expiry. isValidSignature, validateUserOp (EntryPoint only) and executeWithRelayer check signatures through it. execute(Call[]) (0x3f707e6b) at pc 0x0d91 hashes CALLER, looks its validator up and runs the calls when nonzero; a self-call needs admin. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this): an owner rotates keys or upgrades via execute. The own-key hash resolves to validator 1, but the address is a contract, so no key signs for it; six owners stand beside it. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: its signed paths stop, the direct execute call stays, and a 7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only: own hash resolves to validator 1, but this is a 93-byte contract with six owners; PQ-19, not PQ-20.
- Ruled out: erc1271 for owners: the ECDSA branch recovers with ecrecover and compares keccak of the recovery to the key hash; no ERC-1271 branch.
- Ruled out: direct path: execute runs calls when CALLER's hash has a validator; a random caller reverts InvalidCaller; an override owner succeeds.
- Ruled out: key rotation: the three ECDSA owners are admins; via execute the wallet updates or adds an owner key.
- Ruled out: other keys: plain and owner-key-prefixed queries return 0xffffffff; a user op returns nonzero; a relay reverts InvalidSignature; an unadded key has no validator.
- Ruled out: non-owner exits: transferFromNative reverts NativeAllowanceExceeded; transferFromToken reverts; batchApproveToken reverts NotFromSelf; initialize reverts InvalidInitialization.
- Ruled out: P-256 owners: validator 2 checks P-256 via precompile 0x100 without ecrecover; fixed gas: the ECDSA recovery forwards all gas.
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself (others revert NotFromSelf); admin slot zero; hook 0x4d8770… on 0xcace… only.
- Ruled out: value: 0 ETH, 78 raw USDT, 2,100 raw USDC (priced $0); unpriced tokens not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
