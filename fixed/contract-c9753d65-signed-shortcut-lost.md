---
id: contract-c9753d65-signed-shortcut-lost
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
  address: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  code: bytecode
  code_url: https://etherscan.io/address/0xc9753d651df92c05eca0307c87aebfb0dbd714fc#code
  proxy_of: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  copies: 114470
  family: 116a29a2fbac870e2d674ad40b02ef2e
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell ECDSA owners to call execute directly, or rotate their key, before their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: contract
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  for:
  - evidence-3
  - what
- id: adminslot
  storage: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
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
- id: owners
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: ownerCount()(uint256)
  is: '4'
  says: the wallet has four owner keys
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: ownerkeys
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xda2f8895'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000045479c9aaaf7f19d906dd03a25fd562b4ea1808d072837d885e683e6305fdbe746469a15b80894facc7cb7753bb097fca17481e7f61c0892e0a7a7a3ec06b58eedd5a5ddb5b1eb8f37849eb0e4707a0edce16310bbb693d3c02e10964cbb3b70b7ddf6020e03a4a58b3552314347b189745910c2ee14dfd77ede220ec4c382b51'
  says: getOwnerKeys returns four key hashes
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: key1
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x5479c9aaaf7f19d906dd03a25fd562b4ea1808d072837d885e683e6305fdbe74'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0x5479… uses the P-256 validator (2)
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: key2
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x6469a15b80894facc7cb7753bb097fca17481e7f61c0892e0a7a7a3ec06b58ee'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x6469… uses the built-in ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: key3
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xdd5a5ddb5b1eb8f37849eb0e4707a0edce16310bbb693d3c02e10964cbb3b70b'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0xdd5a… uses the built-in ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: key4
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x7ddf6020e03a4a58b3552314347b189745910c2ee14dfd77ede220ec4c382b51'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 0x7ddf… uses the built-in ECDSA validator (1)
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: ownkey
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xadc9e577586e43745d82811b88f75e0cf121c2bf9f26665d69b8741ae7711e37'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - notes
- id: otherkey
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- id: set1
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xe7449fcd5479c9aaaf7f19d906dd03a25fd562b4ea1808d072837d885e683e6305fdbe74'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x5479… has no hook, no expiry, admin set
  for:
  - notes
- id: set2
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xe7449fcd6469a15b80894facc7cb7753bb097fca17481e7f61c0892e0a7a7a3ec06b58ee'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x6469… has no hook, no expiry, admin set
  for:
  - notes
- id: set3
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xe7449fcddd5a5ddb5b1eb8f37849eb0e4707a0edce16310bbb693d3c02e10964cbb3b70b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d8770bdef4d28f1bb56433c85b0b699b4cba6b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0xdd5a… has hook 0x4d8770… in its settings, no expiry, admin set
  for:
  - notes
- id: set4
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xe7449fcd7ddf6020e03a4a58b3552314347b189745910c2ee14dfd77ede220ec4c382b51'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0x7ddf… has no hook, no expiry, admin set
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
- id: execrandom
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - evidence-2
  - justification
  - what
- id: execself
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - evidence-2
- id: execowner
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xc9753d651df92c05eca0307c87aebfb0dbd714fc':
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
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c9753d651df92c05eca0307c87aebfb0dbd714fc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - evidence-2
  - what
- id: execrot
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c9753d651df92c05eca0307c87aebfb0dbd714fc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fcc6469a15b80894facc7cb7753bb097fca17481e7f61c0892e0a7a7a3ec06b58ee000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xc9753d651df92c05eca0307c87aebfb0dbd714fc':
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
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000676469a15b80894facc7cb7753bb097fca17481e7f61c0892e0a7a7a3ec06b58ee000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - what
- id: relaybad
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- id: vuop
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c9753d651df92c05eca0307c87aebfb0dbd714fc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data
  for:
  - what
- id: vuopcaller
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c9753d651df92c05eca0307c87aebfb0dbd714fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than the EntryPoint
  for:
  - notes
- id: isig
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  for:
  - notes
- id: isigowner
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x6469a15b80894facc7cb7753bb097fca17481e7f61c0892e0a7a7a3ec06b58ee000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under an owner key signed by another key returns 0xffffffff
  for:
  - what
- id: isigbad
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  for:
  - notes
- id: addself
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: 0x
  says: the wallet can add an owner key by calling itself
  for:
  - action
- id: addstr
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- id: updself
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xac4c5fcc5479c9aaaf7f19d906dd03a25fd562b4ea1808d072837d885e683e6305fdbe7400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: 0x
  says: the wallet can update an owner key by calling itself
  for:
  - action
- id: updstr
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xac4c5fcc5479c9aaaf7f19d906dd03a25fd562b4ea1808d072837d885e683e6305fdbe7400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another address
  for:
  - notes
- id: remself
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xfccc31465479c9aaaf7f19d906dd03a25fd562b4ea1808d072837d885e683e6305fdbe74'
  from: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: 0x
  says: the wallet can remove an owner key by calling itself
  for:
  - action
- id: remstr
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xfccc31465479c9aaaf7f19d906dd03a25fd562b4ea1808d072837d885e683e6305fdbe74'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another address
  for:
  - notes
- id: upgself
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: 0x
  says: the wallet itself can call upgradeToAndCall
  for:
  - action
- id: upgrand
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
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
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- id: toksend
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xb4765db7000000000000000000000000c9753d651df92c05eca0307c87aebfb0dbd714fc000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts for a plain address
  for:
  - notes
- id: approve
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- id: initcall
  call: '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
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
  - '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: '3'
  says: the wallet holds 3 raw units of USDT (0.000003 USDT)
  for:
  - evidence-3
  - whose
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9753d651df92c05eca0307c87aebfb0dbd714fc'
  is: '803037'
  says: the wallet holds 803,037 raw units of USDC (0.803037 USDC)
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
  note: "tools/verify_card.py, another model, from --prepare: The proxy and its four owner keys, the ECDSA owner check and the direct execute path, and the wallet's 0 ETH, 3 raw USDT and 803,037 raw USDC balance all hold on the re-run checks."
  claims: "d0862fe361f76536e4ee0a418329129e8159b8e45de9459e58adc32e20b0ab0b"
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
  claims: "2946bff99fa023c6dd70076f58950fd81228f26c8196287f66fc61baf87453b1"
related: []
---

## What happens

This proxy wallet has four owner keys: three checked with ECDSA and one with P-256. An ECDSA owner whose account takes real code loses its signed user operations, relayed calls and ERC-1271 replies, but can still call execute directly from its address; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when its hash equals a stored owner key.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to a live owner key, with no signature.
- The [wallet](https://etherscan.io/address/0xc9753d651df92c05eca0307c87aebfb0dbd714fc) is a proxy to that logic with four owners (three ECDSA, one P-256); it holds 0 ETH, 3 raw USDT and 803,037 raw USDC (0.803037 USDC).

## Reviewer notes

### Mechanism

Proxy 0xc975… is 93 bytes: it reads the EIP-1967 slot and delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator returns 1 for keccak256 of the packed own address, else a stored validator. Validator 1 is ECDSA (pc 0x2e50): STATICCALL to precompile 1 with all gas, accepting when keccak256 of the packed recovery equals the key hash (pc 0x2ee8). Validator 2 is P-256 (precompile 0x100); others external validators. ownerCount is 4: 0x6469…, 0x7ddf…, 0xdd5a… use validator 1, 0x5479… validator 2; 0xdd5a… has hook 0x4d8770…; all four admins, no expiry. isValidSignature, validateUserOp (EntryPoint only) and executeWithRelayer use this validator. execute(Call[]) (0x3f707e6b, pc 0x0d91) hashes CALLER, looks its validator up and runs the calls when nonzero; an owner calls it directly. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this): an owner rotates keys or upgrades via execute. The own-key hash resolves to validator 1, but the address is a contract; four owners stand beside it. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: signed paths stop, direct execute stays, a 7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): own hash resolves to validator 1, but this 93-byte contract has four owners (three ECDSA, one P-256); owners sign; PQ-19, not PQ-20.
- Ruled out: erc1271: the ECDSA branch compares keccak of the packed ecrecover result to the key hash; no ERC-1271 branch.
- Ruled out: direct: execute runs calls when CALLER's hash has a validator; a random address reverts InvalidCaller; an override adding an owner key for 0x…beef succeeds from it.
- Ruled out: rotation: an owner updates or removes keys via execute; addOwner, updateOwner, removeOwner need the wallet as caller; others revert NotFromSelf.
- Ruled out: ERC-1271 (plain, owner-prefixed, unadded key) returns 0xffffffff; a user op with another key's signature returns nonzero; a relay under an owner key reverts InvalidSignature; an unadded key reverts InvalidKeyHash.
- Ruled out: exits: transferFromNative reverts NativeAllowanceExceeded; transferFromToken 0xc95c2f23; batchApproveToken NotFromSelf; initialize InvalidInitialization (already initialized).
- Ruled out: P-256: validator 2 uses precompile 0x100, not ecrecover; fixed gas: the ECDSA recovery forwards all gas.
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself; admin slot empty; proxiableUUID returns the slot on the implementation, reverts on the proxy.
- Ruled out: hook: owner key 0xdd5a… has hook 0x4d8770…; the other three have none.
- Ruled out: value: 0 ETH, 3 raw USDT, 803,037 raw USDC (about $0.80, rounded to $1); unpriced tokens not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
