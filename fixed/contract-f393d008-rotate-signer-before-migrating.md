---
id: contract-f393d008-rotate-signer-before-migrating
format: 2
title: Bridge vault's three oracle keys must be replaced before they take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if two oracle keys' accounts take real code; the large oracle can approve a new oracle
  set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  code: decompiled
  code_url: code/0x34fa5845d4c3a3555e014f7c3c9c9cb8890ac6cff2ea10ae338520b0d9eaec5b.sol
  proxy_of: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
value:
  usd: 241755
  whose: users
  basis: held
activity:
  txs_90d: 79
impact: liveness
action: Install a new oracle set with 0x2333ad8b, approved by the large oracle, before any oracle key's account
  takes real code.
evidence_level: executed
checks:
- id: rp-today
  replay: '0xbf1acd042db24beb517c25f06e19611195a609a905ce6bad83477f58257763b3'
  run: today
  ok: true
  says: a real withdrawal succeeds as sent
  for:
  - what
- id: rp-8151
  replay: '0xbf1acd042db24beb517c25f06e19611195a609a905ce6bad83477f58257763b3'
  run: eip8151
  ok: true
  says: it also succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-1
  - justification
- id: rp-code
  replay: '0xbf1acd042db24beb517c25f06e19611195a609a905ce6bad83477f58257763b3'
  run: eip8151_signer_code
  ok: false
  says: it reverts when oracle 0xe3be9de4f2e10c0bc863a4a44977226ed6ffb2a8 has real code
  for:
  - evidence-1
  - justification
  - what
- id: rp-deleg
  replay: '0xbf1acd042db24beb517c25f06e19611195a609a905ce6bad83477f58257763b3'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when that oracle holds an EIP-7702 delegation
  for:
  - notes
- id: tx
  tx: '0xbf1acd042db24beb517c25f06e19611195a609a905ce6bad83477f58257763b3'
  to: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  ok: true
  says: the withdrawal was sent to this vault and succeeded
  for:
  - evidence-1
  - whose
- id: rec
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 5b60006001878787876040516000815260200160405260405161209f949392919061315b565b6020604051602081039080840390855afa
  says: the signature routine is a STATICCALL to address 1 given all remaining gas
  for:
  - what
- id: wd-sim
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x465c4d1500000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Could not verify signature
  says: a withdrawal signed by a key that is not an oracle reverts
  for:
  - what
- id: no-1271
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: size
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: getOracleSize()(uint256)
  is: 3
  says: the vault stores three oracle keys
  for:
  - what
- id: or0
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: oracles(uint256)(address)
  args:
  - 0
  is: '0xE3Be9De4f2e10c0bc863A4A44977226Ed6fFB2A8'
  says: oracle 0 is 0xe3be9de4f2e10c0bc863a4a44977226ed6ffb2a8
  for:
  - evidence-1
  - evidence-3
  - what
- id: or1
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: oracles(uint256)(address)
  args:
  - 1
  is: '0xEbB5eD123c4C2fB273c4c6dD222091847c136815'
  says: oracle 1 is 0xebb5ed123c4c2fb273c4c6dd222091847c136815
  for:
  - evidence-3
  - what
- id: or2
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: oracles(uint256)(address)
  args:
  - 2
  is: '0x4A5e3CD9098A050a140248d789d8F0e3Ce06b5E4'
  says: oracle 2 is 0x4a5e3cd9098a050a140248d789d8f0e3ce06b5e4
  for:
  - evidence-3
  - what
- id: code0
  code: '0xe3be9de4f2e10c0bc863a4a44977226ed6ffb2a8'
  is: empty
  says: oracle 0 has no code
  for:
  - evidence-3
- id: nonce0
  nonce: '0xe3be9de4f2e10c0bc863a4a44977226ed6ffb2a8'
  is: 0
  says: oracle 0 has nonce 0
  for:
  - evidence-3
- id: code1
  code: '0xebb5ed123c4c2fb273c4c6dd222091847c136815'
  is: empty
  says: oracle 1 has no code
  for:
  - evidence-3
- id: nonce1
  nonce: '0xebb5ed123c4c2fb273c4c6dd222091847c136815'
  is: 0
  says: oracle 1 has nonce 0
  for:
  - evidence-3
- id: code2
  code: '0x4a5e3cd9098a050a140248d789d8f0e3ce06b5e4'
  is: empty
  says: oracle 2 has no code
  for:
  - evidence-3
- id: nonce2
  nonce: '0x4a5e3cd9098a050a140248d789d8f0e3ce06b5e4'
  is: 0
  says: oracle 2 has nonce 0
  for:
  - evidence-3
- id: upd-nonce
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 5b600660149054906101000a900467ffffffffffffffff1667ffffffffffffffff168667ffffffffffffffff161015
  says: 0x2333ad8b first compares its nonce argument with the stored large-oracle nonce
  for:
  - action
  - evidence-2
- id: upd-call
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 600660009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16631d574bc6
  says: it then asks the stored large oracle through 0x1d574bc6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upd-write
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 5b5080600590805190602001906109e092919061233156
  says: it then writes the new list into the oracle array (slot 5)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upd-inc
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: '60016007600082828290'
  says: and adds one to the oracle nonce (slot 7)
  for:
  - action
  - evidence-2
- id: upd-old
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x2333ad8b00000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000040111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Invalid nonce for oracle update
  says: from any address, an update with a stale nonce reverts on the nonce
  for:
  - action
  - evidence-2
- id: upd-sig
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x2333ad8b00000000000000000000000000000000000000000000000000000000000000250000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000040111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Could not verify signature
  says: with the current nonce it gets past the nonce and fails only on the large oracle's signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lo
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: largeOracle()(address)
  is: '0x3435359Df1D8C126ea1b68BB51E958fdf43F8272'
  says: the large oracle is 0x3435359df1d8c126ea1b68bb51e958fdf43f8272
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: lo-nonce
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: largeOracleNonce()(uint64)
  is: 37
  says: the stored large-oracle nonce is 37
  for:
  - notes
- id: or-nonce
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: oracleNonce()(uint64)
  is: 10
  says: the oracle nonce is 10
  for:
  - what
- id: lo-code
  code: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  is: contract
  says: the large oracle is a contract
  for:
  - notes
- id: lo-impl
  storage: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  says: it is an EIP-1967 proxy of 0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d
  for:
  - notes
- id: lo-slot2
  storage: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000025'
  says: its slot 2 holds 37, matching the vault's large-oracle nonce
  for:
  - notes
- id: up-sel
  selector: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  fn: upgradeTo(bytes,address)
  says: the code has upgradeTo(bytes,address)
  for:
  - upgradeable
- id: up-lo
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 611420611a2d565b73ffffffffffffffffffffffffffffffffffffffff1663a7c5b111
  says: the upgrade path asks the large oracle through 0xa7c5b111
  for:
  - admin
  - upgradeable
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  is: '133968799360333901662'
  says: the vault holds 133.968799360333901662 ETH
  for:
  - what
- id: deposits
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: depositNonce()(uint64)
  is: 5450
  says: the deposit counter is 5,450
  for:
  - whose
- id: dep-sel
  selector: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  fn: deposit(bytes21)
  says: the code has deposit(bytes21)
  for:
  - whose
- id: sendvalue
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 416464726573733a20756e61626c6520746f2073656e642076616c75652c2072
  says: the code carries OpenZeppelin sendValue's revert text
  for:
  - notes
- id: payout-gas
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 6040518083038185875af1
  says: the ETH payout CALL is given all remaining gas
  for:
  - notes
- id: two-01
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x465c4d15000000000000000000000000000000000000000000000000000000000000005000000000000000000000000008fdcc28728ec79353919f7b8c4182b0d1acf7e0000000000000000000000000000000000000000000000000012a21284af8c000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000082cdb4397edca107de87f3c472f6f30429114985318accc8323c4c83daa3ae9f2e39acba8ef2edd3f20a5506c074630c2ecc1ba4c218401ddf6d037e72b48f74c11cd4b8b69762e0a6fee9ec4941d2da9e2d5987026ad32b481e70485adf1d206d1a670a64996ea48af9efe04ddb7713094c658c8a95c7611bf661123b39890bcc201c000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Withdrawal already processed
  says: withdrawal 80 re-sent with only oracles 0 and 1 signing passes the signature checks and stops only as already
    processed
  for:
  - justification
  - what
- id: two-12
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x465c4d15000000000000000000000000000000000000000000000000000000000000005000000000000000000000000008fdcc28728ec79353919f7b8c4182b0d1acf7e0000000000000000000000000000000000000000000000000012a21284af8c000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000082d4b8b69762e0a6fee9ec4941d2da9e2d5987026ad32b481e70485adf1d206d1a670a64996ea48af9efe04ddb7713094c658c8a95c7611bf661123b39890bcc201c6e4cad41e06bf21e3755261da025a3f7a93f7dfe5e308d8e7968bdcc5b68b8502ed54e8790e3a1eb7a6af685091557d4f1522dee7fc38b28e026540fce6a69981b000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Withdrawal already processed
  says: the same with only oracles 1 and 2 signing
  for:
  - what
- id: one-0
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x465c4d15000000000000000000000000000000000000000000000000000000000000005000000000000000000000000008fdcc28728ec79353919f7b8c4182b0d1acf7e0000000000000000000000000000000000000000000000000012a21284af8c000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041cdb4397edca107de87f3c472f6f30429114985318accc8323c4c83daa3ae9f2e39acba8ef2edd3f20a5506c074630c2ecc1ba4c218401ddf6d037e72b48f74c11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Not enough signatures
  says: with oracle 0's signature alone it reverts 'Not enough signatures'
  for:
  - justification
  - what
- id: one-2
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x465c4d15000000000000000000000000000000000000000000000000000000000000005000000000000000000000000008fdcc28728ec79353919f7b8c4182b0d1acf7e0000000000000000000000000000000000000000000000000012a21284af8c000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000416e4cad41e06bf21e3755261da025a3f7a93f7dfe5e308d8e7968bdcc5b68b8502ed54e8790e3a1eb7a6af685091557d4f1522dee7fc38b28e026540fce6a69981b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Not enough signatures
  says: with oracle 2's signature alone it reverts 'Not enough signatures'
  for:
  - what
- id: quorum
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 5b60016002600580549050610d4491906137da565b610d4e9190613746565b841015610d9057
  says: the count of valid signatures is compared with the oracle array's length divided by two, plus one
  for:
  - justification
  - what
- id: slot-match
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff1660058563ffffffff1681548110610c6a57610c69613bbc565b5b9060005260206000200160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614610ceb57
  says: each recovered address must equal the oracle at its bitmask position
  for:
  - what
- id: past-sel
  selector: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  fn: withdrawFromPastEpoch(uint64,address,uint256,uint64,bytes32[])
  says: the code has withdrawFromPastEpoch, whose arguments carry a proof and no signature
  for:
  - what
- id: past-sim
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  data: '0x612411100000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Unable to verify proof
  says: a past-epoch withdrawal for epoch 9 with a wrong proof reverts 'Unable to verify proof'
  for:
  - what
- id: epoch0
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: epochs(uint64)(bytes32)
  args:
  - 0
  is: '0x464347244bc23721f73a8bc3dffa5e357227c06888710c5dba53709a1f936092'
  says: epoch 0 has a stored root
  for:
  - what
- id: epoch9
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: epochs(uint64)(bytes32)
  args:
  - 9
  is: '0xd8175a633b66cdba3b98a0516a11d8295683b807b41f030fba1d654ee013983e'
  says: epoch 9 has a stored root
  for:
  - what
- id: epoch10
  call: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  fn: epochs(uint64)(bytes32)
  args:
  - 10
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the current epoch, 10, has no root yet
  for:
  - what
- id: upd-root
  bytecode: '0x6191d13860d792487bbd89e63e4c877dbb56d397'
  has: 5b8560086000600760009054906101000a900467ffffffffffffffff1667ffffffffffffffff1667ffffffffffffffff168152602001908152602001600020819055
  says: after the large oracle approves, an update writes the root it was given into epochs[oracleNonce]
  for:
  - what
- id: impl-slot
  storage: '0xf393d008077c97f2632fa04a910969ac58f88e3c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006191d13860d792487bbd89e63e4c877dbb56d397'
  says: the vault's EIP-1967 slot holds 0x6191d13860d792487bbd89e63e4c877dbb56d397
  for:
  - upgradeable
- id: lo-verify
  bytecode: '0x1f0f3a80549fbaf6a616399bfd24ad8223a9cf7d'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff16600360008767ffffffffffffffff1667ffffffffffffffff16815260200190815260200160002060020160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff161490
  says: the large oracle's update check compares the recovered address with the key stored for the given nonce (slot
    3 map, field 2)
  for:
  - notes
- id: lo-key
  call: '0x3435359df1d8c126ea1b68bb51e958fdf43f8272'
  data: '0xd4eec37f0000000000000000000000000000000000000000000000000000000000000025'
  is: '0x0000000000000000000000000000000000000000000000000000000000000025ea07c6162e278d7ceb342b15212dc4f38bd8612bc28bab30e3881e90244d9b9e000000000000000000000000cb444a1892721d9aa7a075c92a67051134033ccd'
  says: the large oracle's record for nonce 37 holds key 0xcb444a1892721d9aa7a075c92a67051134033ccd
  for:
  - notes
- id: lo-key-code
  code: '0xcb444a1892721d9aa7a075c92a67051134033ccd'
  is: empty
  says: that key has no code
  for:
  - notes
- id: lo-key-nonce
  nonce: '0xcb444a1892721d9aa7a075c92a67051134033ccd'
  is: 0
  says: that key has nonce 0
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
- who: r-f393d008-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified vault proxy (impl 0x6191...d397, bytecode). Moved signer-upgrade-only (LOW) -> rotate-signer-before-migrating,
    INFORMATIONAL PQ-17, liveness: current-epoch withdrawals need 2 of 3 stored oracle ECDSA keys (none with code);
    anyone can submit an oracle-set update approved by the large oracle 0x3435...8272 (its nonce-37 key 0xcb44...3ccd,
    no code), so it is not upgrade-only; past epochs pay by Merkle proof without signatures, and a new set writes
    the stalled epoch''s root, so pending withdrawals need no re-signing (not PQ-15). Upgradeable via the large
    oracle. Holds 133.97 ETH of users. Replay with code at oracle 0xe3be...b2a8 fails; with a 7702 delegation passes.
    First refuter objected (epoch scope, proof payouts, upgradeable, large-oracle key); author redid; the same refuter
    agreed. Large oracle 0x3435 added as a row; sibling 0x74c0 queued for the next batch.'
related: []
---

## What happens

Withdrawals of the current oracle epoch need ECDSA signatures from two of the vault's three stored oracle keys; it holds 133.97 ETH. Past epochs pay by proof. Once two oracles have real code, current-epoch withdrawals stop until the large oracle approves a new set and that epoch's root.

## Evidence

- [A real withdrawal](https://etherscan.io/tx/0xbf1acd042db24beb517c25f06e19611195a609a905ce6bad83477f58257763b3) passes under EIP-8151 and reverts once oracle 0xe3be9de4f2e10c0bc863a4a44977226ed6ffb2a8 has real code.
- [0x2333ad8b](https://etherscan.io/address/0x6191d13860d792487bbd89e63e4c877dbb56d397#code) replaces the oracle list when the large oracle 0x3435359df1d8c126ea1b68bb51e958fdf43f8272 approves it.
- The [three oracle keys](https://etherscan.io/address/0xe3be9de4f2e10c0bc863a4a44977226ed6ffb2a8) have no code and nonce 0.

## Reviewer notes

### Mechanism

Unverified UUPS proxy; bytecode read. withdraw 0x465c4d15(nonce, destination, amount, bitmask, signatures) checks limits, hashes the withdrawal with sha256 and recovers each signature in the bitmask with OpenZeppelin ECDSA (address 1, all gas), matching it to the oracle at its bitmask position; a mismatch reverts 'Could not verify signature'; the count must reach oracles.length / 2 + 1, two of three, else 'Not enough signatures'. The three oracles (slot 5) have no code and nonce 0. Oracle update 0x2333ad8b(largeOracleNonce, oracle keys, ..., signature) has no caller check: it requires the nonce argument not below the stored large-oracle nonce (37), sha256-hashes the update, calls largeOracle 0x3435359d...8272 at 0x1d574bc6, and on success writes the new oracle array, adds one to oracleNonce (now 10), stores the large-oracle nonce and zeroes withdrawSum. upgradeTo(bytes,address) 0xb81f853c is gated the same way through 0xa7c5b111. Replay of 0xbf1acd04...b3 (bitmask 7, all three signatures): ok today and under EIP-8151, reverts with code at oracle 0, ok with a delegation there. withdrawFromPastEpoch 0x61241110 pays epochs 0-9 against their stored roots by proof, with no signature; an update writes the root it receives into epochs[oracleNonce] before moving to the next epoch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Upgrade only: 0x2333ad8b replaces the oracle set without an upgrade, so the root issue is rotate-signer-before-migrating; the filed card f393d008-signer-upgrade-only (LOW) placed it as upgrade-only.
- Ruled out: ERC-1271: the implementation holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: A 2,300-gas exit: payouts use OpenZeppelin sendValue, a CALL given all remaining gas.
- Ruled out: One migrated oracle alone: the other two still reach the quorum; a signature from an oracle with real code makes the call revert (replay), so it has to be left out of the bitmask.
- Ruled out: An EIP-7702 delegation at an oracle still recovers (replay of 0xbf1acd04...b3 passes with a delegation at oracle 0).
- Ruled out: The large oracle approves an update with the key it stores for that nonce; for nonce 37, the vault's stored large-oracle nonce, that key is 0xcb444a1892721d9aa7a075c92a67051134033ccd, with no code and nonce 0. The remedy needs that key to stay without code too; the large oracle is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132. Holds.
