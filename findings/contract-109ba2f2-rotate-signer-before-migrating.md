---
id: contract-109ba2f2-rotate-signer-before-migrating
format: 2
title: NodeOpsWaveOne claims fail if the signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signing key's account takes real code; the admin can give the role to another key
  by a direct call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  code: bytecode
  code_url: https://etherscan.io/address/0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7#code
  proxy_of: '0xecd7b32489164072a62e7d7927a19bc8aa992b97'
  copies: 1
  upgradeable: 'yes'
  admin: '0x15bff8b380a86534bf4bbae625e804318ebdc173'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before reopening claims, give the signing role to a key that stays without real code; replace it with grantRole
  before that changes.
evidence_level: bytecode
checks:
- id: gate
  bytecode: '0xecd7b32489164072a62e7d7927a19bc8aa992b97'
  has: 5b6106ad610c4d565b60006106ba8333846109ee565b90506106e67fc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e82610aee56
  says: claim refuses a paused contract, recovers the signer and looks that address up in the signing role
  for:
  - justification
  - what
- id: refuse
  bytecode: '0xecd7b32489164072a62e7d7927a19bc8aa992b97'
  has: 5b6107265760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e617475726560781b604482015260640161042656
  says: claim reverts with 'Invalid signature' when the recovered address lacks the role
  for:
  - justification
  - what
- id: message
  bytecode: '0xecd7b32489164072a62e7d7927a19bc8aa992b97'
  has: 5b6040516bffffffffffffffffffffffff19606084901b166020820152603481018490526000908190605401604051602081830303815290604052805190602001209050600081604051602001610a709190
  says: the signed message packs the user's address and the amount
  for:
  - what
- id: recover
  bytecode: '0xecd7b32489164072a62e7d7927a19bc8aa992b97'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a staticcall to the precompile at address 1, with all remaining gas
  for:
  - justification
  - what
- id: pay
  bytecode: '0xecd7b32489164072a62e7d7927a19bc8aa992b97'
  has: 3360008181526001602052604081208590555461079e916001600160a01b039091169085610c8556
  says: claim records the amount for the caller and sends the caller that amount of the token
  for:
  - what
- id: no1271
  bytecode: '0xecd7b32489164072a62e7d7927a19bc8aa992b97'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: direct
  bytecode: '0xecd7b32489164072a62e7d7927a19bc8aa992b97'
  has: 5b7fc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e61036981610c0d565b610371610c1a565b610379610c4d56
  says: transferTo, the payout without a signature, is gated on the same signing role and on the contract not being
    paused
  for:
  - notes
- id: token
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  fn: tokenAddress()(address)
  is: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  says: the token the contract pays
  for:
  - what
- id: tokenname
  call: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  fn: name()(string)
  is: NodeOpsWaveOne
  says: the token's name on chain
  for:
  - what
- id: pool
  call: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  is: '21289665230000000028049408'
  says: the contract holds about 21.29 million of the token (18 decimals), which the price list does not cover
  for:
  - notes
- id: claimtx
  tx: '0x018c3f24b1bf5f8078691e464a679b07adae629acb1602bc72805abc63db42f8'
  to: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  ok: true
  says: a user sent this signed claim directly and it succeeded
  for:
  - evidence-1
  - what
- id: pastsigner
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  fn: getSigner(uint256,address,bytes)(address)
  args:
  - '677340000000000000000'
  - '0x93ed2114fdbfdebd25df6a174c1113e70b025cbd'
  - '0xf1d02e57923607483dfe20209898c81a2414cb526a42a6794b15b9da454b8eed1677f8b1e717bba5b8dc2feafcd8b7bdd6e5a99e754da96f68b695bb25efbb991b'
  is: '0x5e9ef95693a5fd096e4c87f6574d08f9c96a8f9d'
  says: the signature in that claim recovers to 0x5e9e…8f9d
  for:
  - evidence-1
  - what
- id: heldthen
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  - '0x5e9ef95693a5fd096e4c87f6574d08f9c96a8f9d'
  is: true
  says: 0x5e9e…8f9d held the signing role at the block of that claim
  at: 22014820
  for:
  - evidence-1
  - what
- id: lostnow
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  - '0x5e9ef95693a5fd096e4c87f6574d08f9c96a8f9d'
  is: false
  says: 0x5e9e…8f9d no longer holds the signing role at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-eoa
  code: '0x5e9ef95693a5fd096e4c87f6574d08f9c96a8f9d'
  is: empty
  says: the past signer is an account without code
  for:
  - notes
- id: revoked
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  from: 22287936
  to: 22287936
  has: 5e9ef95693a5fd096e4c87f6574d08f9c96a8f9d
  says: a RoleRevoked event in block 22,287,936 names the past signer
  for:
  - evidence-2
- id: paused
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - action
  - evidence-2
  - what
- id: claimpaused
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  fn: claim(uint256,bytes)()
  args:
  - '1'
  - '0x00'
  reverts_with: '0xd93c0665'
  says: claim reverts with EnforcedPause at the block
  for:
  - what
- id: unpause
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  data: '0x3f4ba83a'
  from: '0x164318b72d46124284623d827c9c9f429632d096'
  is: 0x
  says: unpause from the admin succeeds at the block
  for:
  - evidence-3
- id: roleadmin
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signing role is administered by the default admin role
  for:
  - action
  - justification
  - what
- id: adminhas
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x164318b72d46124284623d827c9c9f429632d096'
  is: true
  says: 0x1643…d096 holds the default admin role at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  data: '0x2f2ff15dc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x164318b72d46124284623d827c9c9f429632d096'
  is: 0x
  says: grantRole of the signing role to a new address, sent by the admin, succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grantother
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  data: '0x2f2ff15dc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f'
  says: the same call from an account without the admin role reverts
  for:
  - notes
- id: safe
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin is a multisig that needs 3 signatures
  for:
  - evidence-3
- id: safenonce1
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  is: 13
  at: 22287936
  says: the admin multisig had run 13 numbered steps when it revoked the signer
  for:
  - notes
- id: safenonce2
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  is: 16
  says: it has run three more since
  for:
  - notes
- id: later1
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22444936
  to: 22444936
  count: 0
  says: no role was granted here in the block of the first of the three
  for:
  - notes
- id: later2
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22787966
  to: 22787966
  count: 0
  says: no role was granted here in the block of the second
  for:
  - notes
- id: later3
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22788339
  to: 22788339
  count: 0
  says: no role was granted here in the block of the third
  for:
  - notes
- id: withdraw
  call: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000119c43108fb45466670000'
  from: '0x164318b72d46124284623d827c9c9f429632d096'
  is: 0x
  says: withdraw of the whole token balance, sent by the admin, succeeds at the block while the contract is paused
  for:
  - notes
- id: revoketx
  tx: '0xfb68f8f568f3cf9109152c3a484261447a96fea36514c789feea866f9b248c5c'
  to: '0x164318b72d46124284623d827c9c9f429632d096'
  ok: true
  says: the admin multisig ran the transaction that revoked the role
  for:
  - evidence-2
- id: modules
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  data: '0xcc2f845200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000014'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the multisig module list is empty at the block (raw answer: an empty list, end marker 1)'
  for:
  - what
- id: admin0
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  to: 21387243
  count: 1
  has: 164318b72d46124284623d827c9c9f429632d096
  from: 21387243
  says: in the deployment block the default admin role is granted once, to the multisig
  for:
  - what
- id: sign0
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  to: 21387243
  count: 0
  from: 21387243
  says: no signing role is granted in the deployment block
  for:
  - what
- id: g2role
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  - '0x0000000000000000000000005e9ef95693a5fd096e4c87f6574d08f9c96a8f9d'
  to: 21387273
  count: 1
  from: 21387273
  says: the grant in block 21387273 is of the signing role, to the past signer
  for:
  - what
- id: g6role
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xc8a41221bcd7fcf2c225f5a9265e1d4d39949d89197159d59e5f4b87b62c419e'
  to: 21387408
  count: 0
  from: 21387408
  says: the grant in block 21387408 is not of the signing role
  for:
  - what
- id: n1a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387243
  is: 1
  says: the multisig nonce is 1 at block 21387243
  for:
  - what
- id: n1b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387272
  is: 1
  says: the multisig nonce is still 1 at block 21387272, so it executed nothing in between
  for:
  - what
- id: n2a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387273
  is: 2
  says: the multisig nonce is 2 at block 21387273
  for:
  - what
- id: n2b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387320
  is: 2
  says: the multisig nonce is still 2 at block 21387320, so it executed nothing in between
  for:
  - what
- id: g2
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 21387273
  count: 1
  from: 21387273
  has: 5e9ef95693a5fd096e4c87f6574d08f9c96a8f9d
  says: 1 role grant(s) in block 21387273, of the signing role to the past signer
  for:
  - what
- id: n3a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387321
  is: 3
  says: the multisig nonce is 3 at block 21387321
  for:
  - what
- id: n3b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387340
  is: 3
  says: the multisig nonce is still 3 at block 21387340, so it executed nothing in between
  for:
  - what
- id: g3
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 21387321
  count: 0
  from: 21387321
  says: 0 role grant(s) in block 21387321
  for:
  - what
- id: n4a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387341
  is: 4
  says: the multisig nonce is 4 at block 21387341
  for:
  - what
- id: n4b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387369
  is: 4
  says: the multisig nonce is still 4 at block 21387369, so it executed nothing in between
  for:
  - what
- id: g4
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 21387341
  count: 0
  from: 21387341
  says: 0 role grant(s) in block 21387341
  for:
  - what
- id: n5a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387370
  is: 5
  says: the multisig nonce is 5 at block 21387370
  for:
  - what
- id: n5b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387407
  is: 5
  says: the multisig nonce is still 5 at block 21387407, so it executed nothing in between
  for:
  - what
- id: g5
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 21387370
  count: 0
  from: 21387370
  says: 0 role grant(s) in block 21387370
  for:
  - what
- id: n6a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21387408
  is: 6
  says: the multisig nonce is 6 at block 21387408
  for:
  - what
- id: n6b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21816376
  is: 6
  says: the multisig nonce is still 6 at block 21816376, so it executed nothing in between
  for:
  - what
- id: g6
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 21387408
  count: 1
  from: 21387408
  says: 1 role grant(s) in block 21387408, of the pauser role
  for:
  - what
- id: n7a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 21816377
  is: 7
  says: the multisig nonce is 7 at block 21816377
  for:
  - what
- id: n7b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22008058
  is: 7
  says: the multisig nonce is still 7 at block 22008058, so it executed nothing in between
  for:
  - what
- id: g7
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 21816377
  count: 0
  from: 21816377
  says: 0 role grant(s) in block 21816377
  for:
  - what
- id: n8a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22008059
  is: 8
  says: the multisig nonce is 8 at block 22008059
  for:
  - what
- id: n8b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287321
  is: 8
  says: the multisig nonce is still 8 at block 22287321, so it executed nothing in between
  for:
  - what
- id: g8
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22008059
  count: 0
  from: 22008059
  says: 0 role grant(s) in block 22008059
  for:
  - what
- id: n9a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287322
  is: 9
  says: the multisig nonce is 9 at block 22287322
  for:
  - what
- id: n9b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287331
  is: 9
  says: the multisig nonce is still 9 at block 22287331, so it executed nothing in between
  for:
  - what
- id: g9
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22287322
  count: 0
  from: 22287322
  says: 0 role grant(s) in block 22287322
  for:
  - what
- id: n10a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287332
  is: 10
  says: the multisig nonce is 10 at block 22287332
  for:
  - what
- id: n10b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287359
  is: 10
  says: the multisig nonce is still 10 at block 22287359, so it executed nothing in between
  for:
  - what
- id: g10
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22287332
  count: 0
  from: 22287332
  says: 0 role grant(s) in block 22287332
  for:
  - what
- id: n11a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287360
  is: 11
  says: the multisig nonce is 11 at block 22287360
  for:
  - what
- id: n11b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287371
  is: 11
  says: the multisig nonce is still 11 at block 22287371, so it executed nothing in between
  for:
  - what
- id: g11
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22287360
  count: 0
  from: 22287360
  says: 0 role grant(s) in block 22287360
  for:
  - what
- id: n12a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287372
  is: 12
  says: the multisig nonce is 12 at block 22287372
  for:
  - what
- id: n12b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287935
  is: 12
  says: the multisig nonce is still 12 at block 22287935, so it executed nothing in between
  for:
  - what
- id: g12
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22287372
  count: 0
  from: 22287372
  says: 0 role grant(s) in block 22287372
  for:
  - what
- id: n13a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22287936
  is: 13
  says: the multisig nonce is 13 at block 22287936
  for:
  - what
- id: n13b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22444935
  is: 13
  says: the multisig nonce is still 13 at block 22444935, so it executed nothing in between
  for:
  - what
- id: g13
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22287936
  count: 0
  from: 22287936
  says: 0 role grant(s) in block 22287936
  for:
  - what
- id: n14a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22444936
  is: 14
  says: the multisig nonce is 14 at block 22444936
  for:
  - what
- id: n14b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22787965
  is: 14
  says: the multisig nonce is still 14 at block 22787965, so it executed nothing in between
  for:
  - what
- id: g14
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22444936
  count: 0
  from: 22444936
  says: 0 role grant(s) in block 22444936
  for:
  - what
- id: n15a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22787966
  is: 15
  says: the multisig nonce is 15 at block 22787966
  for:
  - what
- id: n15b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22788338
  is: 15
  says: the multisig nonce is still 15 at block 22788338, so it executed nothing in between
  for:
  - what
- id: g15
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22787966
  count: 0
  from: 22787966
  says: 0 role grant(s) in block 22787966
  for:
  - what
- id: n16a
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 22788339
  is: 16
  says: the multisig nonce is 16 at block 22788339
  for:
  - what
- id: n16b
  call: '0x164318b72d46124284623d827c9c9f429632d096'
  fn: nonce()(uint256)
  at: 26438999
  is: 16
  says: the multisig nonce is still 16 at block 26438999, so it executed nothing in between
  for:
  - what
- id: g16
  logs: '0x109ba2f213c5f8a6ebec289be7c1b5ed0a9799a7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  to: 22788339
  count: 0
  from: 22788339
  says: 0 role grant(s) in block 22788339
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-109ba2f2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: no key holds the signing role at the block, so there is no signing key to replace; say
    what to do before reopening claims; what-3 (wording): say ''no key holds the role'' instead of ''its past signer
    lost the role''; reads at the multisig''s nonce blocks show it; notes: close the open question on current signers
    with those reads; mention transferTo, the role holder''s payout without a signature (the card was edited after
    this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NodeOpsWaveOne claims: users submit a claim signed by a key that holds a role. Moved from the upgrade-only
    issue to rotate-signer: PQ-17, INFORMATIONAL, covered, because the 3-confirmation admin multisig gives the role
    to another key with grantRole, a direct call. Dormant: paused, and no key holds the role. The census had read
    a source that is not the code that runs. A candidate on bytecode evidence, which the refuter read again and
    agreed with. Mine after its objection: the action (there is no signing key to replace now), the sentence on
    the role, and its checks of every block where the multisig acted, which answer both open questions.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. NodeOpsWaveOne claims: users submit a claim signed by a key that holds a role. Moved from the upgrade-only issue to rotate-signer: PQ-17, INFORMATIONAL"
  claims: "c1c6fd6db67e9b3693f65df647ffd9264bfaa11d13e3285987631cd6bad8722a"
related: []
---

## What happens

This contract pays NodeOpsWaveOne tokens to users who submit a claim signed by a key with the signing role. If that key's account takes real code, signed claims fail until the admin grants the role to another key. Claims are dormant: the contract is paused and no key holds the role.

## Evidence

- [A user's claim](https://etherscan.io/tx/0x018c3f24b1bf5f8078691e464a679b07adae629acb1602bc72805abc63db42f8) carries a signature by a key that held the signing role then.
- The admin [revoked that key's role](https://etherscan.io/tx/0xfb68f8f568f3cf9109152c3a484261447a96fea36514c789feea866f9b248c5c); the contract is now paused.
- [The admin](https://etherscan.io/address/0x164318b72d46124284623d827c9c9f429632d096), a multisig, can grant the role to a new key and unpause.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation has no verified source, so this is read from bytecode. claim(uint256,bytes) refuses a paused contract, recovers the signer of the packed caller address and amount (as an Ethereum signed message), and reverts with 'Invalid signature' unless that address holds role 0xc8a41221…419e. It then records the claim, once per caller, and sends the tokens to the caller. The claimant sends the call, so the claimant loses when it fails. The role is not fixed: grantRole and revokeRole change it behind a plain check that the caller holds the default admin role, which a 3-signature multisig holds. That is a direct call that needs no signature of the replaced key, so no upgrade is needed. transferTo(address,uint256) pays a user without a signed claim, but only when sent by a holder of the same role and while not paused. At the block the contract is paused; the admin can unpause it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier claim about this row (an NFT mint with a stored signer that only an upgrade replaces): the verified source is the proxy's build and contains other contracts; the running implementation has claim and roles, not mint or signer.
- Ruled out: a path closed for good: unpause and grantRole both succeed from the admin at the block, so signed claims can run again.
- Ruled out: a key that still holds the signing role: the multisig is the only admin set at deployment and has no modules. In the deployment block and the 15 blocks where its nonce moved, the role was granted once, to the past signer in block 21,387,273, and revoked in block 22,287,936.
- Ruled out: tokens locked: the admin can withdraw the whole balance while the contract is paused.
- Ruled out: a signer with code asked through ERC-1271: that selector is not in the code.
- Ruled out: a fixed gas amount: the recovery gets all remaining gas.
- Ruled out: an unsigned payout for users: transferTo needs a sender with the same role and an unpaused contract.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
