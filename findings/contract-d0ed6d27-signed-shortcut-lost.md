---
id: contract-d0ed6d27-signed-shortcut-lost
format: 2
title: Wallet ECDSA owner loses its signed path if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: If the ECDSA owner's account takes real code its signatures stop, but execute still works from its
  address.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  code: bytecode
  code_url: https://etherscan.io/address/0xd0ed6d27c58278048126cfdd37713a4ac9084a7b#code
  proxy_of: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  copies: 114470
  family: 116a29a2fbac870e2d674ad40b02ef2e
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell the ECDSA owner to add a new key and remove the old one through execute before its account takes real
  code.
evidence_level: bytecode
checks:
- id: implslot
  storage: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the proxy's EIP-1967 implementation slot names 0x36d3...8c0d
  for:
  - evidence-3
  - what
- id: proxycode
  code: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  is: contract
  bytes: 93
  says: the address runs 93 bytes of proxy code, not an EOA delegation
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
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  is: '0'
  says: the wallet holds 0 ETH at the block
  for:
  - evidence-3
  - what
- id: owners
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  fn: ownerCount()(uint256)
  is: '2'
  says: the wallet has two owner keys
  for:
  - evidence-2
  - what
- id: keys
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0xda2f8895'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000026ba35de4f26f742d6df9fd5ae61069ae2d8832b490252519c70b2dc98bc7cfd23f5400b79b9dc26f3fc31f1e21e411ae0619347978b1565702d8d1ba9b6307e4'
  says: the owner list holds two key hashes
  for:
  - evidence-2
  - what
- id: v1
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x6ba35de4f26f742d6df9fd5ae61069ae2d8832b490252519c70b2dc98bc7cfd2'
  is: '0x0000000000000000000000000000000000000002'
  says: the first owner key resolves to validator 2 (P-256)
  for:
  - evidence-2
  - what
- id: v2
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x3f5400b79b9dc26f3fc31f1e21e411ae0619347978b1565702d8d1ba9b6307e4'
  is: '0x0000000000000000000000000000000000000001'
  says: the second owner key resolves to validator 1 (ECDSA)
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ownv
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xf0e56ade2c4389b6e4eee26001dca20461c9fd4086a382d171de4dd0411c1c73'
  is: '0x0000000000000000000000000000000000000001'
  says: the wallet's own address hash resolves to validator 1
  for:
  - notes
- id: k2set
  storage: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  slot: '0x37113d12219a370d2cc3cbb5ca9943c9de459c06e8baf7ef712faf3b49ef1eb4'
  is: '0x0000000000000100000000000000000000000000000000000000000000000000'
  says: the ECDSA owner key's settings word has the admin bit and no expiry
  for:
  - evidence-2
  - what
- id: vdisp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e50565b9050611dbc565b7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe6001600160a01b03871601611d2a57611ce785858585612f2f56
  says: validator 1 goes to the ecrecover branch and validator 2 to the P-256 branch
  for:
  - evidence-1
  - what
- id: ec
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA branch STATICCALLs the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: khcmp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff19606083901b16602082015290915087906034016040516020818303038152906040528051906020012014
  says: the ECDSA branch accepts only when keccak256 of the recovered address equals the key hash
  for:
  - evidence-1
  - justification
  - what
- id: p256ord
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551
  says: the P-256 branch carries the P-256 group order constant
  for:
  - what
- id: p256call
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f6101006001600160a01b0316836040516138509190615b48565b5f60405180830381855afa
  says: the P-256 branch STATICCALLs the P-256 precompile at 0x100
  for:
  - what
- id: selfsig
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f
  says: isValidSignature accepts a plain signature that recovers to the wallet address
  for:
  - notes
- id: callerhash
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff193360601b1660208201525f906034016040516020818303038152906040528051906020012090
  says: execute hashes the caller address to look up its validator
  for:
  - evidence-2
  - justification
  - what
- id: execcheck
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 505f610dd382611078565b90506001600160a01b038116610e1c576040517fcbd9d2e00000000000000000000000000000000000000000000000000000000081523360048201526024015b60405180910390fd
  says: execute reverts InvalidCaller when the caller's key hash has no validator
  for:
  - evidence-2
  - justification
  - what
- id: execrev
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: execute reverts InvalidCaller for a caller that is not an owner
  for:
  - what
- id: execself
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  is: 0x
  says: execute runs when the wallet calls itself
  for:
  - what
- id: execowner
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b':
      stateDiff:
        '0x93a56c5d9bca120fa46eb51753f17c65ddb430eed23162ccb693069ec0ed9570': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc1b2aee473e27bc4dd99998517530aa042945c28faefa9f40510f27118c0fa0e': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with a live ECDSA owner key for that caller added by state override, execute runs
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execrot
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0x3f707e6b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000d0ed6d27c58278048126cfdd37713a4ac9084a7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000647935e145e2c07404b8c1df4c46226425cac68c28d27a766bbddce62309f36724839b22c00000000000000000000000000000000000000000000000000000000000000001000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d0ed6d27c58278048126cfdd37713a4ac9084a7b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000024fccc31463f5400b79b9dc26f3fc31f1e21e411ae0619347978b1565702d8d1ba9b6307e400000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b':
      stateDiff:
        '0x93a56c5d9bca120fa46eb51753f17c65ddb430eed23162ccb693069ec0ed9570': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc1b2aee473e27bc4dd99998517530aa042945c28faefa9f40510f27118c0fa0e': '0x0000000000000100000000000000000000000000000000000000000000000000'
  is: 0x
  says: with a live ECDSA owner key by state override, execute adds a new owner and removes the old key
  for:
  - action
- id: relay
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067f0e56ade2c4389b6e4eee26001dca20461c9fd4086a382d171de4dd0411c1c73000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch signed by another key is refused as InvalidSignature
  for:
  - what
- id: relaykh
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  says: a relayed batch naming an owner key the wallet does not hold is refused
  for:
  - what
- id: r1271
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query signed by another key is refused
  for:
  - what
- id: r1271kh
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xf0e56ade2c4389b6e4eee26001dca20461c9fd4086a382d171de4dd0411c1c73000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query under the wallet's own key hash from another key is refused
  for:
  - what
- id: ruop
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d0ed6d27c58278048126cfdd37713a4ac9084a7b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns failed validation data
  for:
  - what
- id: updrev
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0xac4c5fcc3f5400b79b9dc26f3fc31f1e21e411ae0619347978b1565702d8d1ba9b6307e400000000000000000000000000000000000000000000000000000000000000010000000000000100000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: updateOwner reverts for a caller other than the wallet itself
  for:
  - action
- id: addrev
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0x7935e145e2c07404b8c1df4c46226425cac68c28d27a766bbddce62309f36724839b22c000000000000000000000000000000000000000000000000000000000000000010000000000000100000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts for a caller other than the wallet itself
  for:
  - action
- id: remrev
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0xfccc31463f5400b79b9dc26f3fc31f1e21e411ae0619347978b1565702d8d1ba9b6307e4'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts for a caller other than the wallet itself
  for:
  - action
- id: p256kh
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5b604051602081830303815290604052805190602001201461
  says: the P-256 branch compares keccak256 of the public key with the key hash
  for:
  - what
- id: epaddr
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 71727de22e5e9d8baf0edac6f37da032
  says: the code carries the EntryPoint v0.7 address as the validateUserOp caller
  for:
  - what
- id: ruoprev
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d0ed6d27c58278048126cfdd37713a4ac9084a7b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xd663742a'
  says: validateUserOp reverts for a caller other than EntryPoint v0.7
  for:
  - what
- id: upgrev
  call: '0xd0ed6d27c58278048126cfdd37713a4ac9084a7b'
  data: '0x4f1ef28600000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: upgradeToAndCall reverts for a caller other than the wallet itself
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: The proxy and its two owner keys (ECDSA and P-256), the ECDSA signed paths and the direct execute path, and the wallet's 0 ETH balance all hold on the re-run checks."
  claims: "28af894c25ed8150f6b15adc12f62c25cab0032bceaae306b5b9f06b9ab91962"
related: []
---

## What happens

This proxy wallet holds 0 ETH and has two owner keys: a P-256 key and an ECDSA key. Its relayed, user-operation and ERC-1271 paths check the ECDSA owner with ecrecover; P-256 is unaffected. If the ECDSA owner's account takes real code, its signatures stop; execute still works from its address.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) recovers an ECDSA signer with ecrecover and accepts it only when its hash equals the key hash.
- The [wallet](https://etherscan.io/address/0xd0ed6d27c58278048126cfdd37713a4ac9084a7b#code) has two owner keys and its execute accepts an address whose hash is a live owner key, with no signature.
- The [proxy](https://etherscan.io/address/0xd0ed6d27c58278048126cfdd37713a4ac9084a7b#code) points at that logic through the EIP-1967 slot and holds 0 ETH.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot names implementation 0x36d3...8c0d (23,615 bytes). getVerifiedValidator (pc 0x1078) returns 1 for keccak256(abi.encodePacked(address(this))) and otherwise the stored validator; the owner keys resolve to 2 (P-256) and 1 (ECDSA). The dispatch (pc 0x1cc9) sends 1 to the ECDSA branch (pc 0x2e50), which STATICCALLs ecrecover with all gas and accepts only when keccak256(recovered) equals the key hash (pc 0x2ee8); 2 goes to the P-256 branch (pc 0x2f2f), which checks the public-key hash and calls the P-256 precompile at 0x100 (pc 0x3837). executeWithRelayer, validateUserOp (EntryPoint v0.7 only) and isValidSignature use that check; isValidSignature also accepts a plain signature recovering to the wallet address. execute (pc 0x0d91) instead hashes msg.sender and accepts when getVerifiedValidator returns nonzero, reverting InvalidCaller otherwise; the ECDSA owner address can call execute with no signature and, through self-calls, add or remove owner keys (addOwner, updateOwner, removeOwner and upgradeToAndCall require the wallet itself). The wallet's own address hash resolves to 1, but the proxy is a contract; that path only serves self-calls. Under EIP-8151 ecrecover returns nothing for an account with real code: the ECDSA owner loses the signed paths; its direct call and the P-256 owner stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 114,470 addresses run this code.
- Ruled out: not the copied card's state: this is a proxy wallet with two active owner keys (validators 2 and 1), not an EOA delegation with no owners.
- Ruled out: not own-key-only: the wallet's own address hash resolves to 1, but the proxy has 93 bytes of code, so it only serves self-calls (execute from the wallet succeeds); the holder key is the ECDSA owner key.
- Ruled out: no ERC-1271 fallback for an owner with code: validator 1 goes only to the ecrecover branch and compares keccak256(recovered) to the key hash; no ERC-1271 call on that path.
- Ruled out: not fixed-gas: the ecrecover STATICCALL forwards all remaining gas (GAS then STATICCALL at pc 0x2ded).
- Ruled out: the direct path exists: with a live ECDSA owner key for 0x19e7... added by state override, execute runs from that address and adds a new owner and removes the old key; without it execute reverts InvalidCaller.
- Ruled out: the P-256 owner is unaffected: validator 2 uses the P-256 precompile at 0x100, not ecrecover.
- Ruled out: the amended text's vouch covers the lost signed path: the ECDSA owner's account can vouch for its signature from its code, and the direct call was never lost; no unfixed reason applies.
- Ruled out: holdings: 0 ETH and no priced token at the block (all 54 priced tokens read 0; ETH balance 0); unpriced balances were not read (no log scan). The copy note's $9,363 is not this block's value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
