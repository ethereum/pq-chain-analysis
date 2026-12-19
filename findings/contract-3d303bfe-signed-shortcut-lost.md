---
id: contract-3d303bfe-signed-shortcut-lost
format: 2
title: ECDSA wallet owners who take real code lose signed shortcuts
status: candidate
severity: INFORMATIONAL
justification: An ECDSA owner whose account takes real code loses the signed paths; direct execute still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1#code
  proxy_of: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  copies: 114470
  family: 116a29a2fbac870e2d674ad40b02ef2e
  upgradeable: 'yes'
value:
  usd: 16
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Tell ECDSA owners: signed relayed calls, user operations and ERC-1271 replies stop once their account takes
  real code; execute still works.'
evidence_level: bytecode
checks:
- id: proxy
  code: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  is: contract
  bytes: 93
  says: the wallet is a 93-byte contract
  for:
  - evidence-2
  - what
- id: impl
  storage: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the EIP-1967 implementation slot points to 0x36d3cbd83961868398d056efbf50f5ce15528c0d
  for:
  - evidence-2
- id: pcode
  bytecode: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af43d6000803e6038573d6000fd5b3d6000f3
  says: the proxy reads the implementation slot and delegatecalls it
  for:
  - evidence-2
- id: init
  storage: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet's initialization slot is 1
  for:
  - notes
- id: owners
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  fn: ownerCount()(uint256)
  is: '4'
  says: the wallet has four owner keys
  for:
  - evidence-2
  - what
  - whose
- id: keys
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  fn: getOwnerKeys()(bytes32[])
  is:
  - '0x70954ee284a5e789ad1785275ca7867f39bc120af9f1c0cb9915913be4fb2156'
  - '0xe1b7a9f2d8a3ef8708acc74e8add80e221ad16724218764f96806c6b8ee7157e'
  - '0x955f4685dd7ed414e3b285c77852825cc07f6e77579b691722a7bbcf36f2b436'
  - '0x2aa8cde5e45880269f242ef8a4838174f47a4a84a5e80b09b1221698fe881695'
  says: getOwnerKeys returns the four owner key hashes
  for:
  - evidence-2
  - what
- id: v0
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x70954ee284a5e789ad1785275ca7867f39bc120af9f1c0cb9915913be4fb2156'
  is: '0x0000000000000000000000000000000000000002'
  says: owner key 0 resolves to validator 2
  for:
  - evidence-2
  - what
- id: v1
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xe1b7a9f2d8a3ef8708acc74e8add80e221ad16724218764f96806c6b8ee7157e'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 1 resolves to validator 1 (ECDSA)
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: v2
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x955f4685dd7ed414e3b285c77852825cc07f6e77579b691722a7bbcf36f2b436'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 2 resolves to validator 1 (ECDSA)
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: v3
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x2aa8cde5e45880269f242ef8a4838174f47a4a84a5e80b09b1221698fe881695'
  is: '0x0000000000000000000000000000000000000001'
  says: owner key 3 resolves to validator 1 (ECDSA)
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: selfv
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8605400452710762029aad9616acc108f59f13b3c0c44cf24fcd5212b8de72d2'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the wallet's own address resolves to validator 1
  for:
  - notes
- id: vdisp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e5056
  says: validator 1 takes the ECDSA branch, validator 2 the P-256 branch, others an external validator
  for:
  - what
- id: ec
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA branch recovers the signer with a STATICCALL to address 1 using all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: khcmp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff19606083901b16602082015290915087906034016040516020818303038152906040528051906020012014
  says: validator 1 accepts only when keccak256 of the recovered address equals the owner key hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: p256ord
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60027fffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551
  says: the validator 2 branch uses the P-256 curve order
  for:
  - what
- id: exechash
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193360601b1660208201525f906034016040516020818303038152906040528051906020012090505f610dd38261107856
  says: execute hashes the caller's address and calls getVerifiedValidator with it
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: execok
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5b90506001600160a01b038116610e1c576040517fcbd9d2e0
  says: execute proceeds when the validator is nonzero; otherwise it reverts InvalidCaller (0xcbd9d2e0)
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: execbad
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: execute reverts InvalidCaller for a caller whose address hash has no live owner key
  for:
  - notes
- id: execself
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  is: 0x
  says: execute runs when the wallet itself calls it
  for:
  - notes
- id: v1271
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f610a6b8361107856
  says: isValidSignature calls getVerifiedValidator with the signature's key hash
  for:
  - evidence-1
  - what
- id: vuop
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f610bb58361107856
  says: validateUserOp calls getVerifiedValidator with the signature's key hash
  for:
  - evidence-1
  - what
- id: vrelay
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f6127a78461107856
  says: the relayed call path calls getVerifiedValidator with the signature's key hash
  for:
  - evidence-1
  - what
- id: r1271
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0x1626ba7e222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature by another key is refused by the wallet's ERC-1271 reply
  for:
  - evidence-3
- id: ruop
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000003d303bfe9f63ffafcc0f9d9b3e345b910737d6c1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067e1b7a9f2d8a3ef8708acc74e8add80e221ad16724218764f96806c6b8ee7157e000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed with another key fails validation
  for:
  - evidence-3
- id: relay
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067e1b7a9f2d8a3ef8708acc74e8add80e221ad16724218764f96806c6b8ee7157e000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed call signed with another key reverts InvalidSignature
  for:
  - evidence-3
- id: relaykh
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  says: a relayed call naming a key hash the wallet does not hold reverts InvalidKeyHash
  for:
  - evidence-3
- id: baleth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: balweth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  is: '8683884356104282'
  says: the wallet holds 0.00868 WETH
  for:
  - evidence-2
  - what
- id: balusdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  is: '84'
  says: the wallet holds 0.000084 USDT
  for:
  - evidence-2
  - what
- id: nonce114
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  - 0
  is: '114'
  says: the wallet's EntryPoint nonce is 114
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing when the recovered account has real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: selfsig
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f60e11b
  says: isValidSignature returns the magic value when a plain signature recovers to the wallet's own address
  for:
  - notes
- id: set1
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0xe7449fcde1b7a9f2d8a3ef8708acc74e8add80e221ad16724218764f96806c6b8ee7157e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 1's settings hold no hook contract
  for:
  - notes
- id: set2
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0xe7449fcd955f4685dd7ed414e3b285c77852825cc07f6e77579b691722a7bbcf36f2b436'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d8770bdef4d28f1bb56433c85b0b699b4cba6b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 2's settings name the hook contract 0x4d8770bdef4d28f1bb56433c85b0b699b4cba6b9
  for:
  - notes
- id: hooksel
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: affbb22500000000000000000000000000000000000000000000000000000000
  says: execute calls a key's hook contract with selector 0xaffbb225 when its settings name one
  for:
  - notes
- id: addstr
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts unless the wallet itself is the caller
  for:
  - notes
- id: upg
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0x4f1ef286000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: upgradeToAndCall reverts unless the wallet itself is the caller
  for:
  - notes
- id: pull
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: transferFromNative reverts for a plain address with no native allowance
  for:
  - notes
- id: factory
  bytecode: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  has: 0000000000000000000000005c328f3b5f117ffc693378a2c5b16c4f80f86295
  says: the proxy code carries the factory address 0x5c328f3b5f117ffc693378a2c5b16c4f80f86295
  for:
  - notes
- id: set0
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0xe7449fcd70954ee284a5e789ad1785275ca7867f39bc120af9f1c0cb9915913be4fb2156'
  is: '0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 0's settings hold no hook contract
  for:
  - notes
- id: set3
  call: '0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1'
  data: '0xe7449fcd2aa8cde5e45880269f242ef8a4838174f47a4a84a5e80b09b1221698fe881695'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: owner key 3's settings hold no hook contract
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
  note: "tools/verify_card.py, another model, from --prepare: The proxy to the shared logic, its four owner keys (three ECDSA, one P-256), the ECDSA checks, the direct execute path, its balances and nonce 114 hold on the re-run checks."
  claims: "eb6b52f3c770922686302f2986e0f4fa2a1c58250707ddbdd9db5fe13ce3a0ef"
related: []
---

## What happens

This wallet proxy holds 0.00868 WETH and 0.000084 USDT. It has four owner keys: three ECDSA, one P-256. An ECDSA owner can call execute directly, or act via a signed relayed call, user operation or ERC-1271 reply. With real code at its account, the owner loses the signed paths; execute still works.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) hashes the caller for execute and recovers the owner with ECDSA for signed calls.
- The [wallet](https://etherscan.io/address/0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1#code) is a proxy to that logic with four owner keys (three ECDSA, one P-256); it holds 0.00868 WETH and 0.000084 USDT and its EntryPoint nonce is 114.
- A signature by another key is refused: the [ERC-1271 reply](https://etherscan.io/address/0x3d303bfe9f63ffafcc0f9d9b3e345b910737d6c1#code) returns failure, a user operation fails validation and a relayed call reverts InvalidSignature.

## Reviewer notes

### Mechanism

The address is a 93-byte EIP-1967 proxy (implementation slot 0x36d3cbd83961868398d056efbf50f5ce15528c0d, factory 0x5c328f3b5f117ffc693378a2c5b16c4f80f86295 appended); its initialization slot is 1. The logic stores owner key hashes with a validator and settings: ownerCount is 4; ownerAt(0..3) are four keys, the first with validator 2 (P-256 branch, curve order at 0x3534), the other three with validator 1 (ECDSA: ecrecover with all gas, then keccak256(recovered) == keyHash). execute(Call[]) hashes msg.sender and calls getVerifiedValidator: a nonzero validator runs the calls, else InvalidCaller. executeWithRelayer, validateUserOp (EntryPoint v0.7) and isValidSignature parse keyHash + uint48 expiry + signature, then call getVerifiedValidator and the validator dispatch; a wrong signature is refused. getVerifiedValidator also returns 1 for keccak256(address(this)), the copied card's own-key path, and isValidSignature accepts a plain 65-byte signature recovering to address(this); this address is a proxy contract with four owner keys, so the copied card's own-key-only state does not hold and the notice is PQ-19: an ECDSA owner whose account takes real code loses the signed paths, while its address still hashes to its owner key and execute runs directly. Owner key 2's settings name a hook contract 0x4d8770bdef4d28f1bb56433c85b0b699b4cba6b9 called during execute; the other keys have none.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: the copied card's own-key-only fault: this address is an initialized proxy contract with four owner keys (ownerCount 4), not an EOA whose only key is its own address; keccak256(address(this)) resolves to validator 1, but the wallet is controlled through its owner keys.
- Ruled out: an unused address: it holds 0.00868 WETH and 0.000084 USDT and its EntryPoint nonce is 114.
- Ruled out: a signature-free exit for a non-owner: execute from 0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a reverts InvalidCaller, transferFromNative reverts 0xc98f1814, and addOwner and upgradeToAndCall revert 0xa575ba1c unless the wallet itself calls them.
- Ruled out: a fixed gas amount or a break with nobody migrating: the ECDSA recovery forwards all gas (STATICCALL with GAS to address 1), the wallet fixes no gas amount, and the P-256 branch does not use ecrecover.
- Ruled out: a P-256 owner loss or an expired key: validator 2 verifies with P-256 curve arithmetic, not ecrecover; getVerifiedValidator returns 1 or 2 for all four keys at the block.
- Ruled out: a signature path bypassing the key: isValidSignature, validateUserOp and the relayed call all call getVerifiedValidator with the signature's key hash; a random key's ERC-1271 reply fails, a user operation fails validation and a relayed call reverts InvalidSignature or InvalidKeyHash.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
