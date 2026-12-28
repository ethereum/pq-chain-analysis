---
id: contract-0892eca8-fixed-signer
format: 2
title: "Large wallet locks if 13 of its 15 fixed signers take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Payments need three of 15 signers that no function replaces; it locks only when fewer than three plain keys remain."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 78275145
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep at least three signer accounts free of real code, or move the funds to a new wallet first."
evidence_level: bytecode
checks:
- id: sender-tx
  tx: '0x2e65afc60cecda2d1001548f4e026e05340faf195b1b48315387cffbf30d52d3'
  to: '0x0892eca88e3967fe1148b982df1376a8c6367815'
  ok: true
  says: "the latest payment; 0xe43554fe sent it"
  for: [notes]
- id: sender-tx-first
  tx: '0x4a9bfb17ea6a8319c6eaa5dabe96d3e6f2402abcb1944a66cf21d45e4dadb228'
  to: '0x0892eca88e3967fe1148b982df1376a8c6367815'
  ok: true
  says: "the first payment; 0xe43554fe sent it"
  for: [notes]
- id: "signers"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "getSigners()(address[])"
  is: ["0x72af848998ac5688aaa4634299e0a91bb687c41d", "0x95e10934c535f01071887dfcb2c497a5d1916bb6", "0xc54d3cbdbd6eb20e7cbde72b3ca4149eaeae0ffc", "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b", "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02", "0xbd6b5be318f6f574d9726c23633ce9bb5d794487", "0xe3a58cebbc884d66ebee676797e2ed1303861f9d", "0x5851b599a1b96f964b694471a691dcd445a3e88b", "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4", "0x4901f7cec3b80ea67bff3907f78278ba6985973a", "0x4ac7dc69b0d8c3028d3228706947baca061b66e6", "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c", "0xd5f2602f20cc56b4e301b8ca03649875993587dc", "0xeb36dbefae166a9334865fe63769f84f2d01a6dd", "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248"]
  says: "the wallet lists 15 signers"
  for:
  - what
  - evidence-1
  - justification
- id: "threshold"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "THRESHOLD()(uint256)"
  is: 3
  says: "three signatures are needed"
  for:
  - what
  - evidence-1
  - justification
- id: "pay-tx"
  tx: "0xc4f1135436da3d159f9d89b8efb39cabd5b5b7ce0799c1802b2208a630b0b5d8"
  to: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  ok: true
  says: "a payment of LINK with three signatures succeeded"
  for:
  - evidence-2
  - what
- id: "anyone"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b000000000000000000000000d871c03dd4e1ce40b51280ce58c6450b2e060d2e000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000002e640a58db03670b7e400000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000001a297e0f17d739b81842a6fd97309dd000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044c494e4b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041be009bf070826f0e7e87182049d39df73eb9648889e2afe130e337afac6444235d1883cc9914aeb51ee0c8f0099159fda9d5ec56f2a6c74a779fbce9b19019dd1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a8224466b09a18624143029953d8cca332544c8c6449994549bbf802305dc951264b3f613cf2be5494c8d3b8a7384c8048ce8df9bff20088a4920d2a35d5be261b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d72193e6a3bdad9bbea27842f4195f297547f19a618657958a1c23f7eea6258331ad85014feee8ae1bfd6c9c73108c6c06d998521eef3b5493b9afdd22e423261c00000000000000000000000000000000000000000000000000000000000000"
  at: 26678483
  from: "0x00000000000000000000000000000000000000aa"
  is: "0x"
  says: "one block earlier the same payment passes from any account: the sender is not checked"
  for:
  - notes
- id: "altered"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b000000000000000000000000d871c03dd4e1ce40b51280ce58c6450b2e060d2e000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000002e640a58db03670b7e400000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000001a297e0f17d739b81842a6fd97309dd000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044c494e4b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041be009bf070826f0e7e87182049d39df73eb9648889e2afe130e337afac6444235d1883cc9914aeb51ee0c8f0099159fda9d5ec56f2a6c74a779fbce9b19019dd1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a8224466b09a18624143029953d8cca332544c8c6449994549bbf802305dc951264b3f613cf2be5494c8d3b8a7384c8048ce8df9bff20088a4920d2a35d5be261b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c72193e6a3bdad9bbea27842f4195f297547f19a618657958a1c23f7eea6258331ad85014feee8ae1bfd6c9c73108c6c06d998521eef3b5493b9afdd22e423261c00000000000000000000000000000000000000000000000000000000000000"
  at: 26678483
  from: "0xe43554fe0605e3ba8243b2d0f0e63104e3cd1a98"
  reverts: true
  says: "with one digit of one signature changed, the same payment is refused"
  for:
  - evidence-2
  - what
- id: "recover"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "6020604051602081039080840390855afa"
  says: "signatures are recovered with the ecrecover precompile and all remaining gas"
  for:
  - what
  - justification
- id: "no-1271"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for:
  - notes
- id: "no-owner"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "owner()"
  absent: true
  says: "the wallet has no owner function"
  for:
  - what
  - notes
- id: "no-upgrade"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the wallet has no upgrade function"
  for:
  - what
  - notes
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0892eca88e3967fe1148b982df1376a8c6367815"]
  is: "45023473106558836507276"
  says: "the wallet holds 45,023 ETH"
  for:
  - evidence-3
  - what
- id: "link"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0892eca88e3967fe1148b982df1376a8c6367815"]
  is: "985683162799778000000001"
  says: "the wallet holds 985,683 LINK"
  for:
  - evidence-3
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: "s1-code"
  code: "0x72af848998ac5688aaa4634299e0a91bb687c41d"
  is: "empty"
  says: "signer 1 has no code at the block"
  for:
  - notes
- id: "s2-code"
  code: "0x95e10934c535f01071887dfcb2c497a5d1916bb6"
  is: "empty"
  says: "signer 2 has no code at the block"
  for:
  - notes
- id: "s3-code"
  code: "0xc54d3cbdbd6eb20e7cbde72b3ca4149eaeae0ffc"
  is: "empty"
  says: "signer 3 has no code at the block"
  for:
  - notes
- id: "s4-code"
  code: "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b"
  is: "empty"
  says: "signer 4 has no code at the block"
  for:
  - notes
- id: "s5-code"
  code: "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02"
  is: "empty"
  says: "signer 5 has no code at the block"
  for:
  - notes
- id: "s6-code"
  code: "0xbd6b5be318f6f574d9726c23633ce9bb5d794487"
  is: "empty"
  says: "signer 6 has no code at the block"
  for:
  - notes
- id: "s7-code"
  code: "0xe3a58cebbc884d66ebee676797e2ed1303861f9d"
  is: "empty"
  says: "signer 7 has no code at the block"
  for:
  - notes
- id: "s8-code"
  code: "0x5851b599a1b96f964b694471a691dcd445a3e88b"
  is: "empty"
  says: "signer 8 has no code at the block"
  for:
  - notes
- id: "s9-code"
  code: "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4"
  is: "empty"
  says: "signer 9 has no code at the block"
  for:
  - notes
- id: "s10-code"
  code: "0x4901f7cec3b80ea67bff3907f78278ba6985973a"
  is: "empty"
  says: "signer 10 has no code at the block"
  for:
  - notes
- id: "s11-code"
  code: "0x4ac7dc69b0d8c3028d3228706947baca061b66e6"
  is: "empty"
  says: "signer 11 has no code at the block"
  for:
  - notes
- id: "s12-code"
  code: "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c"
  is: "empty"
  says: "signer 12 has no code at the block"
  for:
  - notes
- id: "s13-code"
  code: "0xd5f2602f20cc56b4e301b8ca03649875993587dc"
  is: "empty"
  says: "signer 13 has no code at the block"
  for:
  - notes
- id: "s14-code"
  code: "0xeb36dbefae166a9334865fe63769f84f2d01a6dd"
  is: "empty"
  says: "signer 14 has no code at the block"
  for:
  - notes
- id: "s15-code"
  code: "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248"
  is: "empty"
  says: "signer 15 has no code at the block"
  for:
  - notes
- id: "test-three"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b00000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000014d1120d7b160000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000330f7f01403f94edb1812b1000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044c494e4b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000417c49342ac4f0292a58b6e867d5f27156c97dd0e6b4cc042ec895b399838396b54458679fe5aa0f82f812516a311b5d250fa941c4b079ed9e97b62093b7d9005c1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418d53a9a550d6feb65ed4a77355270fcfad3f45750276254063c7a2ff895c1b884e1ebb0432fc71e66c059cf67321fa258572a2c1a4858803f8b053c32f633e581b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004169a8f6c40b1c9739b103f97a83613d7e1f4eda2fd620090656ac19ae41a626ac172b9047a2af449f60fd1b6261786bff33bad3f2682a91412b685e6c80917fa81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0x0892eca88e3967fe1148b982df1376a8c6367815":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x000000000000000000000000681ce2f439fdc80e70c1eea8b8a085dfb976d32a"
    "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b":
      code: "0x00"
    "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02":
      code: "0x00"
    "0xbd6b5be318f6f574d9726c23633ce9bb5d794487":
      code: "0x00"
    "0xe3a58cebbc884d66ebee676797e2ed1303861f9d":
      code: "0x00"
    "0x5851b599a1b96f964b694471a691dcd445a3e88b":
      code: "0x00"
    "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4":
      code: "0x00"
    "0x4901f7cec3b80ea67bff3907f78278ba6985973a":
      code: "0x00"
    "0x4ac7dc69b0d8c3028d3228706947baca061b66e6":
      code: "0x00"
    "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c":
      code: "0x00"
    "0xd5f2602f20cc56b4e301b8ca03649875993587dc":
      code: "0x00"
    "0xeb36dbefae166a9334865fe63769f84f2d01a6dd":
      code: "0x00"
    "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248":
      code: "0x00"
  is: "0x"
  says: "with three listed signers swapped for test keys and the other 12 given code, a payment signed by the three test keys passes"
  for:
  - what
  - justification
- id: "test-no-recovery"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b00000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000014d1120d7b160000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000330f7f01403f94edb1812b1000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044c494e4b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000417c49342ac4f0292a58b6e867d5f27156c97dd0e6b4cc042ec895b399838396b54458679fe5aa0f82f812516a311b5d250fa941c4b079ed9e97b62093b7d9005c1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418d53a9a550d6feb65ed4a77355270fcfad3f45750276254063c7a2ff895c1b884e1ebb0432fc71e66c059cf67321fa258572a2c1a4858803f8b053c32f633e581b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0x0892eca88e3967fe1148b982df1376a8c6367815":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x000000000000000000000000681ce2f439fdc80e70c1eea8b8a085dfb976d32a"
    "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b":
      code: "0x00"
    "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02":
      code: "0x00"
    "0xbd6b5be318f6f574d9726c23633ce9bb5d794487":
      code: "0x00"
    "0xe3a58cebbc884d66ebee676797e2ed1303861f9d":
      code: "0x00"
    "0x5851b599a1b96f964b694471a691dcd445a3e88b":
      code: "0x00"
    "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4":
      code: "0x00"
    "0x4901f7cec3b80ea67bff3907f78278ba6985973a":
      code: "0x00"
    "0x4ac7dc69b0d8c3028d3228706947baca061b66e6":
      code: "0x00"
    "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c":
      code: "0x00"
    "0xd5f2602f20cc56b4e301b8ca03649875993587dc":
      code: "0x00"
    "0xeb36dbefae166a9334865fe63769f84f2d01a6dd":
      code: "0x00"
    "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248":
      code: "0x00"
  reverts_with: "Could not recover signer for signature at index: 2"
  says: "the same payment with two test signatures and a third that recovers nothing, as for a signer with real code, is refused"
  for:
  - what
  - justification
  - action
- id: "test-two"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b00000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000014d1120d7b160000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000330f7f01403f94edb1812b1000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044c494e4b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417c49342ac4f0292a58b6e867d5f27156c97dd0e6b4cc042ec895b399838396b54458679fe5aa0f82f812516a311b5d250fa941c4b079ed9e97b62093b7d9005c1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418d53a9a550d6feb65ed4a77355270fcfad3f45750276254063c7a2ff895c1b884e1ebb0432fc71e66c059cf67321fa258572a2c1a4858803f8b053c32f633e581b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0x0892eca88e3967fe1148b982df1376a8c6367815":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x000000000000000000000000681ce2f439fdc80e70c1eea8b8a085dfb976d32a"
    "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b":
      code: "0x00"
    "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02":
      code: "0x00"
    "0xbd6b5be318f6f574d9726c23633ce9bb5d794487":
      code: "0x00"
    "0xe3a58cebbc884d66ebee676797e2ed1303861f9d":
      code: "0x00"
    "0x5851b599a1b96f964b694471a691dcd445a3e88b":
      code: "0x00"
    "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4":
      code: "0x00"
    "0x4901f7cec3b80ea67bff3907f78278ba6985973a":
      code: "0x00"
    "0x4ac7dc69b0d8c3028d3228706947baca061b66e6":
      code: "0x00"
    "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c":
      code: "0x00"
    "0xd5f2602f20cc56b4e301b8ca03649875993587dc":
      code: "0x00"
    "0xeb36dbefae166a9334865fe63769f84f2d01a6dd":
      code: "0x00"
    "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248":
      code: "0x00"
  reverts_with: "Number of provided signatures does not match threshold"
  says: "the same payment with only the two test signatures is refused"
  for:
  - what
  - justification
  - action
- id: "from-multisig"
  logs: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  topics: ["0x0000000000000000000000003d9256ad37128e9f47b34a82e06e981719477c18"]
  from: 26499331
  to: 26499331
  count: 1
  has: "0x468852b7ef16f49928c"
  says: "the wallet logged a deposit of 20,817.52 ETH from the multisig 0x3d9256ad"
  for:
  - whose
  - notes
- id: "multisig-empty"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3d9256ad37128e9f47b34a82e06e981719477c18"]
  is: 0
  says: "the multisig that funded the wallet holds no ETH at the block"
  for:
  - whose
  - notes
- id: "to-payout"
  logs: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  topic: "0x6a8d791de51113f33daeab8c7fbbcbeca1cf9405d84e10cfd704204fe1133bb7"
  topics: [null, "0x0000000000000000000000000b0f7ebf967146566799229394171fc47f1a765a"]
  from: 26492217
  to: 26492217
  count: 3
  says: "the wallet logged three payments, of ETH, UNI and LINK, to the account 0x0b0f7ebf"
  for:
  - whose
  - notes
- id: "payout-nonce"
  nonce: "0x0b0f7ebf967146566799229394171fc47f1a765a"
  min: 100000
  says: "the account 0x0b0f7ebf has sent over 100,000 transactions"
  for:
  - whose
  - notes
- id: "sender-nonce"
  nonce: "0xe43554fe0605e3ba8243b2d0f0e63104e3cd1a98"
  is: 15
  says: "the account that deployed the wallet has sent 15 transactions: the deployment and 14 payments"
  for:
  - notes
- id: "s1-nonce"
  nonce: "0x72af848998ac5688aaa4634299e0a91bb687c41d"
  is: 0
  says: "signer 1 has never sent a transaction"
  for:
  - notes
- id: "s2-nonce"
  nonce: "0x95e10934c535f01071887dfcb2c497a5d1916bb6"
  is: 0
  says: "signer 2 has never sent a transaction"
  for:
  - notes
- id: "s3-nonce"
  nonce: "0xc54d3cbdbd6eb20e7cbde72b3ca4149eaeae0ffc"
  is: 0
  says: "signer 3 has never sent a transaction"
  for:
  - notes
- id: "s4-nonce"
  nonce: "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b"
  is: 0
  says: "signer 4 has never sent a transaction"
  for:
  - notes
- id: "s5-nonce"
  nonce: "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02"
  is: 0
  says: "signer 5 has never sent a transaction"
  for:
  - notes
- id: "s6-nonce"
  nonce: "0xbd6b5be318f6f574d9726c23633ce9bb5d794487"
  is: 0
  says: "signer 6 has never sent a transaction"
  for:
  - notes
- id: "s7-nonce"
  nonce: "0xe3a58cebbc884d66ebee676797e2ed1303861f9d"
  is: 0
  says: "signer 7 has never sent a transaction"
  for:
  - notes
- id: "s8-nonce"
  nonce: "0x5851b599a1b96f964b694471a691dcd445a3e88b"
  is: 0
  says: "signer 8 has never sent a transaction"
  for:
  - notes
- id: "s9-nonce"
  nonce: "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4"
  is: 0
  says: "signer 9 has never sent a transaction"
  for:
  - notes
- id: "s10-nonce"
  nonce: "0x4901f7cec3b80ea67bff3907f78278ba6985973a"
  is: 0
  says: "signer 10 has never sent a transaction"
  for:
  - notes
- id: "s11-nonce"
  nonce: "0x4ac7dc69b0d8c3028d3228706947baca061b66e6"
  is: 0
  says: "signer 11 has never sent a transaction"
  for:
  - notes
- id: "s12-nonce"
  nonce: "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c"
  is: 0
  says: "signer 12 has never sent a transaction"
  for:
  - notes
- id: "s13-nonce"
  nonce: "0xd5f2602f20cc56b4e301b8ca03649875993587dc"
  is: 0
  says: "signer 13 has never sent a transaction"
  for:
  - notes
- id: "s14-nonce"
  nonce: "0xeb36dbefae166a9334865fe63769f84f2d01a6dd"
  is: 0
  says: "signer 14 has never sent a transaction"
  for:
  - notes
- id: "s15-nonce"
  nonce: "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248"
  is: 0
  says: "signer 15 has never sent a transaction"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5c2-fb3d-764f-b11f-9652b1492d93, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 15 signers, threshold 3, no setter (selectors, getSigners); test-key calls: three keys pay with 12 signers given code, a third empty recovery or two signatures revert"
  claims: "7bb3e9e693ef7dd737f0b918ed7e869a752b8424a58421ac07003394099825aa"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the custodian's own account sends every payment and carries the signatures, no signer has ever sent a transaction, and a lock leaves the custodian owing its customers. One party runs the keys and sends, so its signers' wallets vouch first in its own payment."
related: []
---

## What happens

This wallet pays out on signatures by three of its 15 signers, all set at deployment. A signer whose account takes real code stops counting, and no function replaces one. Once 13 have moved, nothing can leave unless their wallets vouch in the same transaction. An EIP-7702 delegation keeps working.

## Evidence

- The [wallet](https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815#code) lists 15 signers and a threshold of three.
- [A payment](https://etherscan.io/tx/0xc4f1135436da3d159f9d89b8efb39cabd5b5b7ce0799c1802b2208a630b0b5d8) carried three signatures; with one digit of one changed, the call is refused.
- The [wallet](https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815) holds 45,023 ETH and 985,683 LINK.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode, a decompilation and calls. The payment 0x92e2d31b takes a recipient, a token, an amount, its decimals, a symbol, a nonce and exactly THRESHOLD signatures over a text message (recipient, wallet, token, amount, chain id, decimals, nonce). It recovers each with ecrecover, wants different listed signers, and reverts when a recovery returns nothing. The code does not check who sends it; the account that deployed the wallet, 0xe43554fe, had sent all 15 payments by 2026-12-28. Of its eight functions, 0x3bb4d99e and 0x248876ef add and remove a nonce-blocking authority with signatures, blockNonce burns a nonce, and the rest are the payment and views. None writes the signer list.

Whose money: the wallet took 39,537 ETH from the multisig 0x3d9256ad, which it emptied, and 5,641 ETH from 0x0b0f7ebf, an account that pays out to many accounts and takes deposits from many; its payments went only to 0x0b0f7ebf and to 0xd871c03d, a wallet of the same kind deployed in the same block. It is a custodian's reserve, holding deposits its customers take back through 0x0b0f7ebf: `users`. The customers neither sign nor send, and a lock leaves the custodian owing them what it cannot move: the custodian loses. Its account sends every payment with the signatures, and no signer has ever sent a transaction: one party runs the keys, so its signer wallets vouch in its own payment: covered, no `unfixed`.

### Checks

- eth_getCode at block 26,690,000: 15,967 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty
- not a proxy: no DELEGATECALL opcode and no upgrade selector
- Sourcify and Routescan for 0x0892eca88e3967fe1148b982df1376a8c6367815: not verified
- value at block 26,690,000: 45,023.47 ETH + 2 priced tokens = $78,275,145
- Test keys: with three signer entries (slot 1's array) set to test keys by stateDiff and the other 12 signers given one byte of code, a payment of 1.5 LINK signed by the three passes; with a third signature that recovers nothing it reverts ("Could not recover signer"); with two it reverts (threshold).
- One account funded the deployers of this wallet and of 0xd871c03d, two blocks apart.
- Funding and payments: Xatu's transfer and log tables, by address; the wallet's own Deposit and Payment logs back them.
- Ruled out: a signer setter, an owner or an upgrade: none of the eight functions is one, and the code has no DELEGATECALL.
- Ruled out: that one or two migrations lock it: 12 signers can move and three plain keys still pay.
- Ruled out: copies: no other address has its init code hash or code hash; 0xd871c03d differs (eight signers, threshold four).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: whose set to users from the wallet's funding and payments; confirmed by a second reader.
- 2026-12-24: #4980: moved to fixed/: one party signs and sends.
- 2026-12-28: who sends the payments is checked; stays covered (the census on #6156).
