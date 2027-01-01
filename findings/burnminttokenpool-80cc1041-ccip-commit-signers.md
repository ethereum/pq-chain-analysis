---
id: burnminttokenpool-80cc1041-ccip-commit-signers
format: 2
title: "CCIP's old xSolvBTC pool could mint again if its role returns"
status: confirmed
severity: LOW
justification: "xSolvBTC no longer lets it mint, and CCIP can drop this replaced pool from the four old lists with one setting each."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x80cc104119901fd66088c9a8219e50d9547de2d4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take this pool off the four old off-ramps' lists; the current xSolvBTC pool already serves the same chains."
evidence_level: executed
checks:
- id: pays
  source: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 52
  has: 'IBurnMintERC20(address(i_token)).mint(receiver, amount);'
  says: "releaseOrMint mints the message's amount to its receiver"
  for: [what, evidence-1]
- id: offramp-only
  source: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 267
  has: 'if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);'
  says: "only an off-ramp the pool's router lists for that source chain may call it"
  for: [what, evidence-1]
- id: token
  call: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  fn: "getToken()(address)"
  is: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  says: "the pool's token is xSolvBTC"
  for: [what]
- id: symbol
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "symbol()(string)"
  is: "xSolvBTC"
  says: "that token's symbol"
  for: [what]
- id: balance
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "balanceOf(address)(uint256)"
  args: ["0x80cc104119901fd66088c9a8219e50d9547de2d4"]
  is: 0
  says: "the pool holds no xSolvBTC"
  for: [what, notes]
- id: owner
  call: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock 0x44835bbb owns the pool"
  for: [notes, admin]
- id: registry
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x779a9dc99636053de16f7c357376935cef4afff7"
  says: "CCIP's token registry names 0x779a9dc9 as the xSolvBTC pool, not this one"
  for: [what, notes]
- id: router
  call: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  fn: "getRouter()(address)"
  is: "0x6d1e0c4de3ff4bb980f725305919ea31aa7d38bb"
  says: "the pool asks 0x6d1e0c4d which off-ramps may call it"
  for: [what, notes]
- id: names-1
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "the v1.2 off-ramp 0xdf85c838, for messages from Base, names this pool for xSolvBTC"
  for: [what, evidence-2, notes]
- id: store-1
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x8dc27d621c41a32140e22e2a4daf1259639bae04", 5009297550715157269, 15971525489660198786, "0xdea286dc0e01cb4755650a6cf8d1076b454ea1cb", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x8dc27d62"
  for: [what, evidence-3, notes]
- id: store-live-1
  call: "0x8dc27d621c41a32140e22e2a4daf1259639bae04"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-1
  storage: "0x8dc27d621c41a32140e22e2a4daf1259639bae04"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-1
  call: "0x6d1e0c4de3ff4bb980f725305919ea31aa7d38bb"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0xdf85c8381954694e74abd07488f452b4c2cddfb3"]
  is: true
  says: "the pool's router lists that off-ramp for Base"
  for: [what, notes]
- id: source-token-1
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0xc26c9099bd3789107888c35bb41178079b282561"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "a message carrying 0xc26c9099, xSolvBTC on Base, reaches this pool"
  for: [notes]
- id: refused-1
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c26c9099bd3789107888c35bb41178079b2825610000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  reverts: true
  says: "calling itself, as it does for a committed message, the Base off-ramp finds this pool, and the mint is refused"
  for: [what, notes]
- id: drop-1
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  data: "0x3a87ac53000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c26c9099bd3789107888c35bb41178079b28256100000000000000000000000080cc104119901fd66088c9a8219e50d9547de2d40000000000000000000000000000000000000000000000000000000000000000"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "CCIP's timelock can take this pool off that off-ramp's list with one call"
  for: [justification, action, notes]
- id: current-1
  call: "0x779a9dc99636053de16f7c357376935cef4afff7"
  fn: "isSupportedChain(uint64)(bool)"
  args: ["15971525489660198786"]
  is: true
  says: "the current xSolvBTC pool 0x779a9dc9 also serves Base"
  for: [justification, action, notes]
- id: names-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "the v1.2 off-ramp 0xefc4a18a, for messages from Arbitrum, names this pool for xSolvBTC"
  for: [what, evidence-2, notes]
- id: store-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749", 5009297550715157269, 4949039107694359620, "0xce11020d56e5fdbfe46d9fc3021641ffbbb5adee", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x9b2eed6a"
  for: [what, evidence-3, notes]
- id: store-live-2
  call: "0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-2
  storage: "0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-2
  call: "0x6d1e0c4de3ff4bb980f725305919ea31aa7d38bb"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4949039107694359620", "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"]
  is: true
  says: "the pool's router lists that off-ramp for Arbitrum"
  for: [what, notes]
- id: source-token-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0x346c574c56e1a4aaa8dc88cda8f7eb12b39947ab"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "a message carrying 0x346c574c, xSolvBTC on Arbitrum, reaches this pool"
  for: [notes]
- id: refused-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000044ae84d8e9a3744400000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000346c574c56e1a4aaa8dc88cda8f7eb12b39947ab0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  reverts: true
  says: "the Arbitrum off-ramp's delivery is refused the same way"
  for: [what, notes]
- id: drop-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  data: "0x3a87ac53000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000346c574c56e1a4aaa8dc88cda8f7eb12b39947ab00000000000000000000000080cc104119901fd66088c9a8219e50d9547de2d40000000000000000000000000000000000000000000000000000000000000000"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "CCIP's timelock can take this pool off that off-ramp's list with one call"
  for: [justification, action, notes]
- id: current-2
  call: "0x779a9dc99636053de16f7c357376935cef4afff7"
  fn: "isSupportedChain(uint64)(bool)"
  args: ["4949039107694359620"]
  is: true
  says: "the current xSolvBTC pool 0x779a9dc9 also serves Arbitrum"
  for: [justification, action, notes]
- id: names-3
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "the v1.2 off-ramp 0x569940e0, for messages from Avalanche, names this pool for xSolvBTC"
  for: [what, evidence-2, notes]
- id: store-3
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x2aa101bf99caef7fc1355d4c493a1fe187a007ce", 5009297550715157269, 6433500567565415381, "0xd0701fcc7818c31935331b02eb21e91ec71a1704", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x2aa101bf"
  for: [what, evidence-3, notes]
- id: store-live-3
  call: "0x2aa101bf99caef7fc1355d4c493a1fe187a007ce"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-3
  storage: "0x2aa101bf99caef7fc1355d4c493a1fe187a007ce"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-3
  call: "0x6d1e0c4de3ff4bb980f725305919ea31aa7d38bb"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["6433500567565415381", "0x569940e02d4425eac61a7601632ec00d69f75c17"]
  is: true
  says: "the pool's router lists that off-ramp for Avalanche"
  for: [what, notes]
- id: source-token-3
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0xcc0966d8418d412c599a6421b760a847eb169a8c"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "a message carrying 0xcc0966d8, xSolvBTC on Avalanche, reaches this pool"
  for: [notes]
- id: refused-3
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000594862ae1802b3d500000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cc0966d8418d412c599a6421b760a847eb169a8c0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  reverts: true
  says: "so is the Avalanche off-ramp's"
  for: [what, notes]
- id: drop-3
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  data: "0x3a87ac53000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cc0966d8418d412c599a6421b760a847eb169a8c00000000000000000000000080cc104119901fd66088c9a8219e50d9547de2d40000000000000000000000000000000000000000000000000000000000000000"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "CCIP's timelock can take this pool off that off-ramp's list with one call"
  for: [justification, action, notes]
- id: current-3
  call: "0x779a9dc99636053de16f7c357376935cef4afff7"
  fn: "isSupportedChain(uint64)(bool)"
  args: ["6433500567565415381"]
  is: true
  says: "the current xSolvBTC pool 0x779a9dc9 also serves Avalanche"
  for: [justification, action, notes]
- id: names-4
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "the v1.2 off-ramp 0x7afe7088, for messages from BNB Chain, names this pool for xSolvBTC"
  for: [what, evidence-2, notes]
- id: store-4
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x87c55d48df6ef7b08153ab079e76bfecbb793d75", 5009297550715157269, 11344663589394136015, "0x0bf40b034872d0b364f3dcec04c7434a4da1c8d9", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x87c55d48"
  for: [what, evidence-3, notes]
- id: store-live-4
  call: "0x87c55d48df6ef7b08153ab079e76bfecbb793d75"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-4
  storage: "0x87c55d48df6ef7b08153ab079e76bfecbb793d75"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-4
  call: "0x6d1e0c4de3ff4bb980f725305919ea31aa7d38bb"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["11344663589394136015", "0x7afe7088aff57173565f4b034167643aa8b9171c"]
  is: true
  says: "the pool's router lists that off-ramp for BNB Chain"
  for: [what, notes]
- id: source-token-4
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0x1346b618dc92810ec74163e4c27004c921d446a5"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "a message carrying 0x1346b618, xSolvBTC on BNB Chain, reaches this pool"
  for: [notes]
- id: refused-4
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002200101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001346b618dc92810ec74163e4c27004c921d446a50000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  reverts: true
  says: "and the BNB Chain off-ramp's"
  for: [what, notes]
- id: drop-4
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  data: "0x3a87ac53000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001346b618dc92810ec74163e4c27004c921d446a500000000000000000000000080cc104119901fd66088c9a8219e50d9547de2d40000000000000000000000000000000000000000000000000000000000000000"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "CCIP's timelock can take this pool off that off-ramp's list with one call"
  for: [justification, action, notes]
- id: current-4
  call: "0x779a9dc99636053de16f7c357376935cef4afff7"
  fn: "isSupportedChain(uint64)(bool)"
  args: ["11344663589394136015"]
  is: true
  says: "the current xSolvBTC pool 0x779a9dc9 also serves BNB Chain"
  for: [justification, action, notes]
- id: recover
  source: "0x8dc27d621c41a32140e22e2a4daf1259639bae04"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: 'address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);'
  says: "the v1.2 commit store recovers each commit signature with ECDSA"
  for: [what, evidence-3, justification]
- id: quorum
  source: "0x8dc27d621c41a32140e22e2a4daf1259639bae04"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  lines: [219, 225]
  has: 'if (rs.length != expectedNumSignatures) revert WrongNumberOfSignatures();'
  says: "a commit report needs F+1 signatures"
  for: [what, justification]
- id: v12-own-list
  source: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  lines: [527, 530]
  has: '(bool success, address pool) = s_poolsByDestToken.tryGet(address(destToken));'
  says: "the v1.2 off-ramp looks the pool up in its own token list"
  for: [what, notes]
- id: role-gone
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e9044", "0x80cc104119901fd66088c9a8219e50d9547de2d4"]
  is: false
  says: "the pool no longer holds xSolvBTC's SOLVBTC_MINTER role"
  for: [what, evidence-1, justification, notes]
- id: mint-role
  source: "0xa45716a26274d4c5f12ced534fb6b1fa9ef7acf8"
  file: "contracts/SolvBTC.sol"
  line: 87
  has: 'function mint(address account_, uint256 value_) external virtual nonReentrant onlyRole(SOLVBTC_MINTER_ROLE) {'
  says: "xSolvBTC mints only for an account with that role"
  for: [what, evidence-1]
- id: beacon-impl
  call: "0xb49de2a621c8540874ae4b2ae9a2e59c948645f1"
  fn: "implementation()(address)"
  is: "0xa45716a26274d4c5f12ced534fb6b1fa9ef7acf8"
  says: "xSolvBTC's beacon points at that implementation"
  for: [notes]
- id: token-admin
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"]
  is: true
  says: "Solv's timelock 0xfd4b809a holds xSolvBTC's default admin role"
  for: [what, notes]
- id: regrant
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  data: "0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e904400000000000000000000000080cc104119901fd66088c9a8219e50d9547de2d4"
  from: "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"
  is: "0x"
  says: "called by that timelock, xSolvBTC grants the pool the role again"
  for: [what, notes]
- id: regrant-other
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  data: "0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e904400000000000000000000000080cc104119901fd66088c9a8219e50d9547de2d4"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: token-delay
  call: "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"
  fn: "getMinDelay()(uint256)"
  is: 259200
  says: "the timelock waits three days"
  for: [notes]
- id: token-proposer
  call: "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"]
  is: true
  says: "Solv's Safe 0x0c2bc4d2 proposes its orders"
  for: [notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the token refuses this pool's mint and only Solv's timelock can grant the role again; the current pool serves all four chains, so keeping it shut strands nobody: LOW by the closed-path rule."
  claims: "d598019512d60837b935a5ee73979b11ad2d957ccf67ac83db3f56aabd4d95b0"
related: [commitstore-2aa101bf-ocr-don-ecdsa-signers, commitstore-87c55d48-ocr-don-ecdsa-signers, commitstore-8dc27d62-ocr-don-ecdsa-signers, commitstore-9b2eed6a-ocr-don-ecdsa-signers]
---

## What happens

This older pool mints xSolvBTC when a CCIP message says so. Four old off-ramps still name it, but xSolvBTC took away its right to mint, so a delivery fails. Solv's timelock can grant that right again; then 6 of 16 forged signer keys and a sender would mint xSolvBTC.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x80cc104119901fd66088c9a8219e50d9547de2d4#code) mints for a listed off-ramp, but [xSolvBTC](https://etherscan.io/address/0xd9d920aa40f578ab794426f5c90f6c731d159def#code) no longer gives this pool its minter role.
- The old off-ramps [0xdf85c838](https://etherscan.io/address/0xdf85c8381954694e74abd07488f452b4c2cddfb3#code), [0xefc4a18a](https://etherscan.io/address/0xefc4a18af59398ff23bfe7325f2401ad44286f4d#code) and two more name this pool; their deliveries are refused.
- Their commit stores [0x8dc27d62](https://etherscan.io/address/0x8dc27d621c41a32140e22e2a4daf1259639bae04#code) and [0x9b2eed6a](https://etherscan.io/address/0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749#code) still accept reports and recover each signature with ECDSA.

## Reviewer notes

### Mechanism

releaseOrMint runs when the router the pool trusts, 0x6d1e0c4d (a 1.5.0 pool and proxy), lists the calling off-ramp, and mints. Four v1.2 off-ramps, for Base, Arbitrum, Avalanche and BNB Chain, keep their own token lists, which still name this pool. Solv revoked the pool's SOLVBTC_MINTER role at block 22,545,665, so each delivery is refused today.

Who can change it: Solv's timelock 0xfd4b809a holds xSolvBTC's default admin role and can grant the role again, after its three-day delay, on an order from Solv's Safe 0x0c2bc4d2. CCIP's timelock 0x44835bbb owns the pool and the four off-ramps; one applyPoolUpdates call on each takes the pool off its list (simulated), and the registry's current pool 0x779a9dc9 serves all four chains.

Rating: the route is shut by the mint role, and one known operator's setting removes it and strands nobody: the pool holds nothing and its chains are served: LOW.

### Checks

- eth_getCode at block 26,738,500: 11,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x80cc104119901fd66088c9a8219e50d9547de2d4: verified, name BurnMintTokenPool
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- What the off-ramps' refused calls show: the token refuses the pool's mint; parithosh read the same refusal at block 26,740,000.
- The off-ramps' simulated calls are `executeSingleMessage` sent by the off-ramp itself, the step that follows a committed root; forging the commit report itself was not run.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: xSolvBTC row of #6611's queue; the off-ramps that still name it come from parithosh (comment 8219654383); judgment and checks written.
- 2026-12-31: confirmed by a second reader, outside its finder's sessions (#7094).
