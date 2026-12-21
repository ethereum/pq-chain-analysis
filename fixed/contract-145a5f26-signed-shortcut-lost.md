---
id: contract-145a5f26-signed-shortcut-lost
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
  address: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  code: bytecode
  code_url: https://etherscan.io/address/0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca#code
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
- code: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  is: contract
  bytes: 93
  id: code
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  for:
  - evidence-3
  - what
- bytecode: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  id: proxy
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- storage: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  id: implslot
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  for:
  - evidence-3
  - what
- storage: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  id: adminslot
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- code: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  is: contract
  bytes: 23615
  id: implcode
  says: the implementation has 23,615 bytes of code
  for:
  - evidence-3
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: ownerCount()(uint256)
  is: '4'
  id: owners
  says: the wallet has four owner keys
  for:
  - evidence-3
  - what
  - whose
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xda2f8895'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000414a8e5a515b0fb7c82bd253f3ff92b5cf3ae735f12d948ff18b47829db85e571b73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c31eeb4c658c3350c4d1ea82b42f6976551308a8195cdf3bc532023ff06a3357e3fac80cb38239f660c819848d9b67cd17072b3400cb98d7c228ee992ce1a8dc7b'
  id: ownerkeys
  says: getOwnerKeys returns four key hashes
  for:
  - evidence-3
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x14a8e5a515b0fb7c82bd253f3ff92b5cf3ae735f12d948ff18b47829db85e571'
  is: '0x0000000000000000000000000000000000000002'
  id: key1
  says: owner key 0x14a8… uses the P-256 validator (2)
  for:
  - evidence-3
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xb73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c3'
  is: '0x0000000000000000000000000000000000000001'
  id: key2
  says: owner key 0xb73f… uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x1eeb4c658c3350c4d1ea82b42f6976551308a8195cdf3bc532023ff06a3357e3'
  is: '0x0000000000000000000000000000000000000001'
  id: key3
  says: owner key 0x1eeb… uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xfac80cb38239f660c819848d9b67cd17072b3400cb98d7c228ee992ce1a8dc7b'
  is: '0x0000000000000000000000000000000000000001'
  id: key4
  says: owner key 0xfac8… uses the built-in ECDSA validator (1)
  for:
  - evidence-3
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x88aa1518ffd2e3f8ab4d24b4b2469416ba798f3b1daadd2137d172d2514a32f4'
  is: '0x0000000000000000000000000000000000000001'
  id: ownkey
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  id: otherkey
  says: a key hash the wallet never added resolves to no validator
  for:
  - notes
- bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  id: selfkh
  says: a key hash equal to keccak256 of the packed own address gets validator 1; others read the stored owner (pc
    0x1078)
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xe7449fcd14a8e5a515b0fb7c82bd253f3ff92b5cf3ae735f12d948ff18b47829db85e571'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  id: set1
  says: owner key 0x14a8… has no hook, no expiry, admin set
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xe7449fcdb73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  id: set2
  says: owner key 0xb73f… has no hook, no expiry, admin set
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xe7449fcd1eeb4c658c3350c4d1ea82b42f6976551308a8195cdf3bc532023ff06a3357e3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d8770bdef4d28f1bb56433c85b0b699b4cba6b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  id: set3
  says: owner key 0x1eeb… has hook 0x4d8770…, no expiry, admin set
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xe7449fcdfac80cb38239f660c819848d9b67cd17072b3400cb98d7c228ee992ce1a8dc7b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  id: set4
  says: owner key 0xfac8… has no hook, no expiry, admin set
  for:
  - notes
- bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  id: ecdsa
  says: the ECDSA branch recovers the signer with a STATICCALL to the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff19606083901b16602082015290915087906034016040516020818303038152906040528051906020012014
  id: khcmp
  says: the ECDSA branch accepts a signature only when keccak of the recovered address equals the key hash
  for:
  - evidence-1
  - justification
  - what
- bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e5056
  id: vdisp
  says: validator 1 takes the ECDSA branch; validator 2 the P-256 branch; others an external validator
  for:
  - evidence-1
  - what
- bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551
  id: p256
  says: the second validator branch implements P-256 (the P-256 group order is in the code)
  for:
  - what
- bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f6101006001600160a01b0316
  id: p256pre
  says: the P-256 branch calls precompile 0x100
  for:
  - what
- bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff193360601b1660208201525f906034016040516020818303038152906040528051906020012090505f610dd382611078565b90506001600160a01b038116610e1c57
  id: execguard
  says: execute hashes the caller's address, looks its validator up, and runs the calls when it is nonzero
  for:
  - action
  - evidence-2
  - justification
  - what
- bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f60e11b
  id: selfsig
  says: isValidSignature returns the magic value when a plain signature recovers to the wallet's own address (pc
    0x0a03)
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e0'
  id: execrandom
  says: execute from an address with no owner key reverts InvalidCaller
  for:
  - evidence-2
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  is: 0x
  id: execself
  says: execute runs when the wallet itself calls it
  for:
  - evidence-2
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000b'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99257': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  id: execowner
  says: with an owner key added for that address, execute called from the owner succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000145a5f26f8814dbd2a61a1f66d13dc909abd93ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  from: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  reverts_with: '0x4e23d035'
  id: execrun
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  for:
  - evidence-2
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000145a5f26f8814dbd2a61a1f66d13dc909abd93ca000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fccb73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca':
      stateDiff:
        '0x9c4b9613fd40e55ea6b514294373108f296750d0658498d81ca11e2331366dac': '0x000000000000000000000000000000000000000000000000000000000000000b'
        '0x63b469ec02bf1aa1594aebd6bc8cef70d698af2f9a7b6727e35ee1dccec99257': '0x0bdc87366b295f669b3e2c2dd1bba5d06dbdba4132daeb657842f8c809ce62e0'
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  id: execrot
  says: with an owner key added, that owner's execute call updates an owner key
  for:
  - action
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067b73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c3000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  id: relayown
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  for:
  - justification
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d'
  id: relaybad
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145a5f26f8814dbd2a61a1f66d13dc909abd93ca000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  id: vuop
  says: a user operation signed by another key returns nonzero validation data
  for:
  - justification
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145a5f26f8814dbd2a61a1f66d13dc909abd93ca000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  id: vuopcaller
  says: validateUserOp reverts for a caller other than the EntryPoint
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  id: isig
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xb73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c3000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  id: isigowner
  says: an ERC-1271 query under an owner key signed by another key returns 0xffffffff
  for:
  - justification
  - what
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  id: isigbad
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  is: 0x
  id: addself
  says: the wallet can add an owner key by calling itself
  for:
  - action
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  id: addstr
  says: addOwner reverts NotFromSelf for another address
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xac4c5fccb73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  is: 0x
  id: updself
  says: the wallet can update an owner key by calling itself
  for:
  - action
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xac4c5fccb73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  id: updstr
  says: updateOwner reverts NotFromSelf for another address
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xfccc3146b73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c3'
  from: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  is: 0x
  id: remself
  says: the wallet can remove an owner key by calling itself
  for:
  - action
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xfccc3146b73f6c753d377d2e1d8d24fc742d83ccd9a13e337aeb2de73c3b321f50bc02c3'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  id: remstr
  says: removeOwner reverts NotFromSelf for another address
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  is: 0x
  id: upgself
  says: the wallet itself can call upgradeToAndCall
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  id: upgrand
  says: upgradeToAndCall reverts NotFromSelf for another address
  for:
  - notes
- call: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  data: '0x52d1902d'
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  id: proxuuid
  says: the implementation answers proxiableUUID with the EIP-1967 slot
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  id: proxuuidproxy
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  id: pull
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xb4765db7000000000000000000000000145a5f26f8814dbd2a61a1f66d13dc909abd93ca000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc95c2f23'
  id: toksend
  says: transferFromToken reverts for a plain address
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  id: approve
  says: batchApproveToken reverts NotFromSelf for another address
  for:
  - notes
- call: '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  data: '0x466e548300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xf92ee8a9'
  id: initcall
  says: 'initialize reverts InvalidInitialization: the wallet is already initialized'
  for:
  - notes
- call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  is: '0'
  id: ethbal
  says: the wallet holds no ETH
  for:
  - evidence-3
  - whose
- call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca'
  is: '2'
  id: usdtbal
  says: the wallet holds 2 raw units of USDT (0.000002 USDT)
  for:
  - evidence-3
  - whose
- ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  id: eip
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  id: amended
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its four owner keys (three ECDSA, one P-256), the ECDSA key check, the direct execute path and its 0 ETH and 2 raw USDT balance hold on the re-run checks."
  claims: "da15ab80cc33306f812c8e177b19c488eb047bd9953af8e0cadc05d76fd18575"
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
  claims: "1fb564d1d938556759b61154abbfb2d8768f73269d3b35a3ffcc691ddf716d1f"
related: []
---

## What happens

This proxy has four owner keys: three ECDSA and one P-256. An ECDSA owner whose account takes real code loses its signed operations and ERC-1271 replies. The owner can still call execute directly; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when the recovered address's hash equals the key hash.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to an owner key, with no signature.
- The [wallet](https://etherscan.io/address/0x145a5f26f8814dbd2a61a1f66d13dc909abd93ca) is a proxy to that logic with four owners (three ECDSA, one P-256); it holds 0 ETH and 2 raw USDT.

## Reviewer notes

### Mechanism

Proxy 0x145a… is 93 bytes: reads the EIP-1967 slot, delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator returns 1 for keccak256 of the packed own address, else the key hash's stored validator. Validator 1 is ECDSA: STATICCALL to precompile 1 with all gas, accepting when keccak256 of the packed recovery equals the key hash; validator 2 is P-256 (precompile 0x100); others external. ownerCount is 4: 0x14a8… uses validator 2; 0xb73f…, 0x1eeb…, 0xfac8… validator 1; 0x1eeb… has hook 0x4d8770…; all admins, no expiry. isValidSignature, validateUserOp (EntryPoint only) and executeWithRelayer use this check. execute(Call[]) (0x3f707e6b) hashes CALLER, looks its validator up and runs the calls when nonzero; an owner calls it directly. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this): owners rotate keys or upgrade via execute. The own-key hash resolves to validator 1 beside four owners. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: signed paths stop, direct execute stays, a 7702 delegation works.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): own hash resolves to validator 1, but this 93-byte contract has four owners (three ECDSA, one P-256); PQ-19.
- Ruled out: erc1271 fallback: the ECDSA branch compares keccak of the recovery to the key hash; there is no ERC-1271 call on a signer with code.
- Ruled out: direct path: execute runs calls when CALLER's hash has a validator; a random caller reverts InvalidCaller; an override owner succeeds and updates a key.
- Ruled out: key rotation: all four owners are admins; via execute the wallet updates, adds or removes keys; addOwner, updateOwner, removeOwner revert NotFromSelf for others.
- Ruled out: other keys: ERC-1271 queries (plain, owner-prefixed, unadded) return 0xffffffff; a user op with another key returns nonzero; a relay reverts InvalidSignature; an unadded key reverts InvalidKeyHash.
- Ruled out: exits: transferFromNative reverts NativeAllowanceExceeded; transferFromToken 0xc95c2f23; batchApproveToken NotFromSelf; initialize InvalidInitialization.
- Ruled out: P-256 owner: validator 2 uses precompile 0x100; ECDSA recovery forwards all gas, so the price change fails nothing; no replay; hook 0x4d8770… only on 0x1eeb….
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself (others revert NotFromSelf); proxiableUUID returns the slot on the implementation, reverts on the proxy.
- Ruled out: value: 0 ETH, 2 raw USDT (about $0.000002, rounds to $0); unpriced tokens not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3451: unbacked sentences dropped; moved to fixed/.
