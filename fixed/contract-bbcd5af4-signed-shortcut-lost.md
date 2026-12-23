---
id: contract-bbcd5af4-signed-shortcut-lost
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
  address: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  code: bytecode
  code_url: https://etherscan.io/address/0xbbcd5af4d153e2468e30460d2259119484c64be2#code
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
  code: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  bytes: 93
  says: 'the wallet has 93 bytes of code: a contract, not an EOA'
  is: contract
  for:
  - evidence-3
  - what
- id: proxy
  bytecode: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the EIP-1967 implementation slot and delegatecalls its target
  for:
  - evidence-3
  - what
- id: implslot
  storage: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation slot holds the wallet logic 0x36d3…8c0d
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  for:
  - evidence-3
  - what
- id: adminslot
  storage: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  says: the EIP-1967 admin slot is empty
  is: '0x0'
  for:
  - notes
- id: implcode
  code: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  bytes: 23615
  says: the implementation has 23,615 bytes of code
  is: contract
  for:
  - evidence-3
  - what
- id: owners
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: ownerCount()(uint256)
  says: the wallet has six owner keys
  is: '6'
  for:
  - evidence-3
  - what
- id: ownerkeys
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xda2f8895'
  says: getOwnerKeys returns six key hashes
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000626a4752780c64e7549032d673fc690ee9cbcd2b0c287313984089e5fd2d1ac90df8307979a06d1700661b55fd598353878e5ad5e877044f8d9ca352fcd414ea3d0a9e1bac1ff6dc2041d80d0a5c7541f1786087df3e74d529f2d65a2cd6af725ad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c925fce651647774748614bb5272906cf327bc2b2d3ce42d10f77a4b335fefbc6d27bd552bbdf76fb4be75f0d85a2e2b8bc469b60f08e86f17395c7ac6f20d97e0a'
  for:
  - evidence-3
  - what
- id: key1
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x26a4752780c64e7549032d673fc690ee9cbcd2b0c287313984089e5fd2d1ac90'
  says: owner key 0x26a4… uses the P-256 validator (2)
  is: '0x0000000000000000000000000000000000000002'
  for:
  - evidence-3
  - what
- id: key2
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xdf8307979a06d1700661b55fd598353878e5ad5e877044f8d9ca352fcd414ea3'
  says: owner key 0xdf83… uses the P-256 validator (2)
  is: '0x0000000000000000000000000000000000000002'
  for:
  - evidence-3
  - what
- id: key3
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xd0a9e1bac1ff6dc2041d80d0a5c7541f1786087df3e74d529f2d65a2cd6af725'
  says: owner key 0xd0a9… uses the P-256 validator (2)
  is: '0x0000000000000000000000000000000000000002'
  for:
  - evidence-3
  - what
- id: key4
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c92'
  says: owner key 0xad04… uses the built-in ECDSA validator (1)
  is: '0x0000000000000000000000000000000000000001'
  for:
  - evidence-3
  - what
- id: key5
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x5fce651647774748614bb5272906cf327bc2b2d3ce42d10f77a4b335fefbc6d2'
  says: owner key 0x5fce… uses the built-in ECDSA validator (1)
  is: '0x0000000000000000000000000000000000000001'
  for:
  - evidence-3
  - what
- id: key6
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x7bd552bbdf76fb4be75f0d85a2e2b8bc469b60f08e86f17395c7ac6f20d97e0a'
  says: owner key 0x7bd5… uses the built-in ECDSA validator (1)
  is: '0x0000000000000000000000000000000000000001'
  for:
  - evidence-3
  - what
- id: ownkey
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x0caab82aeaf8dedc4b80bb381521f250d61ecbe592e5b4c4b016de5d3c968e1a'
  says: the hash of the wallet's own address resolves to the ECDSA validator (1)
  is: '0x0000000000000000000000000000000000000001'
  for:
  - notes
- id: otherkey
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  says: a key hash the wallet never added resolves to no validator
  is: '0x0000000000000000000000000000000000000000'
  for:
  - notes
- id: set1
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xe7449fcd26a4752780c64e7549032d673fc690ee9cbcd2b0c287313984089e5fd2d1ac90'
  says: owner key 0x26a4… has no hook, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set2
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xe7449fcddf8307979a06d1700661b55fd598353878e5ad5e877044f8d9ca352fcd414ea3'
  says: owner key 0xdf83… has no hook, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set3
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xe7449fcdd0a9e1bac1ff6dc2041d80d0a5c7541f1786087df3e74d529f2d65a2cd6af725'
  says: owner key 0xd0a9… has no hook, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set4
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xe7449fcdad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c92'
  says: owner key 0xad04… has no hook, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set5
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xe7449fcd5fce651647774748614bb5272906cf327bc2b2d3ce42d10f77a4b335fefbc6d2'
  says: owner key 0x5fce… has hook 0x4d8770…, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d8770bdef4d28f1bb56433c85b0b699b4cba6b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: set6
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xe7449fcd7bd552bbdf76fb4be75f0d85a2e2b8bc469b60f08e86f17395c7ac6f20d97e0a'
  says: owner key 0x7bd5… has no hook, no expiry, admin set
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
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
- id: selfkh
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  says: a key hash equal to keccak256 of the packed own address gets validator 1; others read the stored owner (pc
    0x1078)
  for:
  - notes
- id: selisig
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  says: the code has the ERC-1271 isValidSignature selector 0x1626ba7e
  for:
  - what
- id: seluop
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code has the EntryPoint v0.7 validateUserOp selector 0x19822f7c
  for:
  - what
- id: selcount
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: ownerCount()(uint256)
  says: the code has the ownerCount selector 0x0db02622
  for:
  - notes
- id: selval
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: getVerifiedValidator(bytes32)(address)
  says: the code has the getVerifiedValidator selector 0x4911df19
  for:
  - notes
- id: selexec
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: execute((address,uint256,bytes)[])
  says: the code has the execute selector 0x3f707e6b
  for:
  - notes
- id: seladd
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: addOwner(bytes32,address,uint256)
  says: the code has the addOwner selector 0x7935e145
  for:
  - notes
- id: selupd
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: updateOwner(bytes32,address,uint256)
  says: the code has the updateOwner selector 0xac4c5fcc
  for:
  - notes
- id: selrem
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: removeOwner(bytes32)
  says: the code has the removeOwner selector 0xfccc3146
  for:
  - notes
- id: selupg
  selector: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  fn: upgradeToAndCall(address,bytes)
  says: the code has the upgradeToAndCall selector 0x4f1ef286
  for:
  - notes
- id: execrandom
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xcbd9d2e0'
  says: execute from an address with no owner key reverts InvalidCaller
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - evidence-2
  - what
- id: execself
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: execute runs when the wallet itself calls it
  is: 0x
  from: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  for:
  - evidence-2
  - what
- id: execowner
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xbbcd5af4d153e2468e30460d2259119484c64be2':
      stateDiff:
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  says: with an owner key added for that address, execute called from the owner succeeds with no signature
  is: 0x
  from: '0x000000000000000000000000000000000000beef'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execrot
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000bbcd5af4d153e2468e30460d2259119484c64be2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064ac4c5fccad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c920000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xbbcd5af4d153e2468e30460d2259119484c64be2':
      stateDiff:
        '0x33560eb49921d556bb1ea0542384f17a761301a62ae91305091faa249b44bcab': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd90adf1cf8e94a94f52e23696b25d0e8db1613907695623a7902a124458fd60c': '0x0000000000000100000000000000000000000000000000000000000000000000'
  says: with an owner key added, that owner's execute call updates an owner key
  is: 0x
  from: '0x000000000000000000000000000000000000beef'
  for:
  - action
- id: execrun
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000bbcd5af4d153e2468e30460d2259119484c64be200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002424359879000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x4e23d035'
  says: 'execute runs its calls: a call to ownerAt(99) reverts IndexOutOfBounds'
  from: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  for:
  - evidence-2
  - what
- id: isig
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  says: an ERC-1271 query with a plain signature by another key returns 0xffffffff
  is: '0xffffffff'
  for:
  - notes
- id: isigowner
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c92000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  says: an ERC-1271 query under an owner key signed by another key returns 0xffffffff
  is: '0xffffffff'
  for:
  - justification
  - what
- id: isigbad
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  says: an ERC-1271 query under a key hash the wallet never added returns 0xffffffff
  is: '0xffffffff'
  for:
  - notes
- id: vuop
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bbcd5af4d153e2468e30460d2259119484c64be2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  for:
  - justification
  - what
- id: vuopcaller
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bbcd5af4d153e2468e30460d2259119484c64be2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than the EntryPoint
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: relayown
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067ad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c92000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a relayed batch under an owner key signed by another key reverts InvalidSignature
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - justification
  - what
- id: relaybad
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  reverts_with: '0xc954459d'
  says: a relayed batch naming a key the wallet never added reverts InvalidKeyHash
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: addself
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the wallet can add an owner key by calling itself
  is: 0x
  from: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  for:
  - action
- id: addstr
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts NotFromSelf for another address
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: updself
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xac4c5fccad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c9200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the wallet can update an owner key by calling itself
  is: 0x
  from: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  for:
  - action
- id: updstr
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xac4c5fccad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c9200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts NotFromSelf for another address
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: remself
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xfccc3146ad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c92'
  says: the wallet can remove an owner key by calling itself
  is: 0x
  from: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  for:
  - action
- id: remstr
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xfccc3146ad04f6d701f780bf329182e52465138081645f7f7511a4303fb67100ff904c92'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts NotFromSelf for another address
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: upgself
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: the wallet itself can call upgradeToAndCall
  is: 0x
  from: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  for:
  - notes
- id: upgrand
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa575ba1c'
  says: upgradeToAndCall reverts NotFromSelf for another address
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: proxuuid
  call: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  data: '0x52d1902d'
  says: the implementation answers proxiableUUID with the EIP-1967 slot
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  for:
  - notes
- id: proxuuidproxy
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x52d1902d'
  reverts_with: '0x9f03a026'
  says: proxiableUUID reverts UnauthorizedCallContext through the proxy
  for:
  - notes
- id: pull
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts NativeAllowanceExceeded for a plain address
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: toksend
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xb4765db7000000000000000000000000bbcd5af4d153e2468e30460d2259119484c64be2000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xc95c2f23'
  says: transferFromToken reverts for a plain address
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: approve
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0xae7dbde100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa575ba1c'
  says: batchApproveToken reverts NotFromSelf for another address
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: initcall
  call: '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  data: '0x466e548300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf92ee8a9'
  says: 'initialize reverts InvalidInitialization: the wallet is already initialized'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  says: the wallet holds no ETH
  is: '0'
  for:
  - evidence-3
  - whose
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbbcd5af4d153e2468e30460d2259119484c64be2'
  says: the wallet holds 39 raw units of USDT (0.000039 USDT)
  is: '39'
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
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 93-byte proxy, its six owner keys (three ECDSA, three P-256), the ECDSA key check, the direct execute path and its 0 ETH and 39 raw USDT balance hold on the re-run checks."
  claims: "b3a25a1006bff2bc04b65f51ddc9992c74a638c8eec806848fd7c3e036e8b51e"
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
  claims: "a5cc5637cd69e5b5c6ebac2e7c0f5af55bea8dcddfb052ab28677f93b47b3c1b"
related: []
---

## What happens

This proxy has six owner keys: three ECDSA and three P-256. An ECDSA owner whose account takes real code loses its signed operations and ERC-1271 replies. The owner can still call execute directly; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when its address hashes to the key hash.
- [Its direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs calls from the wallet when the caller's address hashes to an owner key, with no signature.
- [The wallet](https://etherscan.io/address/0xbbcd5af4d153e2468e30460d2259119484c64be2) is a proxy to that logic with six owners (three ECDSA, three P-256); it holds 0 ETH and 39 raw USDT.

## Reviewer notes

### Mechanism

Proxy 0xbbcd… is 93 bytes: it reads the EIP-1967 implementation slot and delegatecalls 0x36d3…8c0d (23,615 bytes). getVerifiedValidator (0x4911df19, pc 0x1078) returns 1 for keccak256 of the packed own address, else the key hash's stored validator. Validator 1 is ECDSA: STATICCALL to precompile 1 with all gas (pc 0x2e50), accepting when keccak256 of the packed recovery equals the key hash (pc 0x2ee8); validator 2 is P-256 (precompile 0x100); others external. ownerCount is 6: keys 0x26a4…, 0xdf83…, 0xd0a9… use validator 2; 0xad04…, 0x5fce…, 0x7bd5… validator 1; 0x5fce… has hook 0x4d8770…; all admins, no expiry. isValidSignature (0x1626ba7e), validateUserOp (0x19822f7c, EntryPoint only) and executeWithRelayer (0xa85a325c) use this check. execute(Call[]) (0x3f707e6b, pc 0x0d91) hashes CALLER, looks its validator up and runs the calls when nonzero; an owner calls it directly. addOwner, updateOwner, removeOwner and upgradeToAndCall need msg.sender == address(this): owners rotate keys or upgrade via execute. The own-key hash resolves to validator 1; six owners stand beside it on this contract. Under EIP-8151 ecrecover returns nothing for an ECDSA owner with real code: signed paths stop, direct execute stays, a 7702 delegation works.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: own-key-only (copied claim): the wallet's own hash resolves to validator 1, but this 93-byte proxy has six owner keys (three ECDSA, three P-256); PQ-19.
- Ruled out: erc1271: the ECDSA branch compares keccak of the recovery to the key hash; no ERC-1271 branch for an owner's key.
- Ruled out: direct path: execute hashes the caller and runs calls when its validator is nonzero; a random caller reverts InvalidCaller; an override owner succeeds.
- Ruled out: key rotation: all six owners are admins, no expiry; via execute the wallet adds, updates and removes keys; setters and upgrade revert NotFromSelf for others.
- Ruled out: other keys: ERC-1271 queries (plain, owner, unadded) return 0xffffffff; a user op with another key returns nonzero; relays revert InvalidSignature or InvalidKeyHash.
- Ruled out: exits: transferFromNative reverts NativeAllowanceExceeded; transferFromToken 0xc95c2f23; batchApproveToken NotFromSelf; initialize InvalidInitialization.
- Ruled out: P-256 owners: validator 2 uses precompile 0x100; ECDSA recovery forwards all gas; no replay in the dossier; hook 0x4d8770… only on owner 0x5fce….
- Ruled out: upgrade: upgradeToAndCall needs the wallet itself; proxiableUUID returns the slot on the implementation, reverts through the proxy.
- Ruled out: value: 0 ETH, 39 raw USDT (about $0.000039, rounds to $0); unpriced tokens not scanned.
- Ruled out: amended text: a vouch by the owner's own code is the separate fix.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
