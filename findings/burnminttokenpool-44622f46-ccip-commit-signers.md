---
id: burnminttokenpool-44622f46-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint USDFI on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its admin can move the mint right to a safe bridge, once one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x44622f4604353e4815a4212d5a3dd137a1c7ff14#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the mint right to a new bridge that checks post-quantum signatures, point the other chains at it, then revoke this pool's."
evidence_level: executed
checks:
- id: "payout"
  source: "0xe727f7975bef908c49d0591724669f05f7dad811"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAndProxy.sol"
  line: 54
  has: "_releaseOrMintLegacy(releaseOrMintIn);"
  says: "the registry's pool hands each delivered message to the older pool it names"
  for: [what, evidence-1, notes]
- id: "forward"
  source: "0xe727f7975bef908c49d0591724669f05f7dad811"
  file: "src/v0.8/ccip/pools/LegacyPoolWrapper.sol"
  line: 82
  has: "s_previousPool.releaseOrMint("
  says: "by calling that pool's releaseOrMint"
  for: [what, evidence-1, notes]
- id: "previous"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  fn: "getPreviousPool()(address)"
  is: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  says: "the older pool is this one, 0x44622f46"
  for: [what, evidence-1, notes]
- id: "mint"
  source: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 52
  has: "IBurnMintERC20(address(i_token)).mint(receiver, amount);"
  says: "this pool mints the amount"
  for: [what, evidence-2, justification, whose, notes]
- id: "legacy-guard"
  source: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 267
  has: "if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);"
  says: "this pool takes a call its router vouches for"
  for: [what, evidence-1, notes]
- id: "legacy-router"
  call: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  fn: "getRouter()(address)"
  is: "0xe727f7975bef908c49d0591724669f05f7dad811"
  says: "its router is the registry's pool"
  for: [what, evidence-1, notes]
- id: "wrapper-ramp"
  source: "0xe727f7975bef908c49d0591724669f05f7dad811"
  file: "src/v0.8/ccip/pools/LegacyPoolWrapper.sol"
  line: 45
  has: "return offRamp == address(this) || s_router.isOffRamp(sourceChainSelector, offRamp);"
  says: "which vouches for itself and for every off-ramp CCIP's router lists"
  for: [notes]
- id: "validate"
  source: "0xe727f7975bef908c49d0591724669f05f7dad811"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAndProxy.sol"
  line: 49
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "the registry's pool first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xe727f7975bef908c49d0591724669f05f7dad811"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 181
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool the off-ramps call trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4949039107694359620", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
  is: true
  says: "the router lists off-ramp 0x26d3681d for Arbitrum, a source chain of this pool"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 318
  has: "address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "that off-ramp recovers each commit signature with ECDSA"
  for: [what, evidence-1, notes]
- id: "quorum"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 288
  has: "if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();"
  says: "a report carries exactly F+1 signatures; the next read gives F = 5"
  for: [what, evidence-1, notes]
- id: "config"
  call: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  data: "0xc673e5840000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008c8167acfa0dc624e88054f5f4f92853ff0300cb000000000000000000000000d33e2ea7f20e734617db6261105fb392dfe5e3ef0000000000000000000000008c027d245d800f9887adb0a0bf23fb0816fc3d83000000000000000000000000376038c76d067eae5cefa1042dd7fd382f9ebc61000000000000000000000000d7956c40e387ea45a0b28df568353436e869b4a7000000000000000000000000c3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b0000000000000000000000000fab8d0907d1349bb9e21af4c42bdfb52ca03ce00000000000000000000000002d2251fac6871df405450337e327683822bafc5200000000000000000000000021e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf0000000000000000000000007502128af7a58e9906696ea6b60434f75d0026e00000000000000000000000000de127a00242d8b7b477df58656ffbb12783546800000000000000000000000064ef6a50875b1d9824e8e51ec1cad93c559e8e260000000000000000000000001e78d24845a94dd27cc2c746fc920a3958eca29f0000000000000000000000006ec3b0c8604043f78f8fc425a5ca47fcf4b3404d000000000000000000000000a761c71063cbdd6bce3d83b6da19bbac10aa23f7000000000000000000000000c4940a913488e924820a66dabcd0cf33830b8c1d0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ccad6836e9e3c05f737573c4a4ca8b311a684df2000000000000000000000000be004180112433deb2f9ccb3ed17920bd13ca2ba000000000000000000000000802d353c5d8b1865f73f6669e48e7c4b752853eb000000000000000000000000ceeb4c3b08a10b4ee3dbb83996c14454d425e37f00000000000000000000000019d5d543878ce0163874faf3b5a8f8aa12bea03e00000000000000000000000069a0720c66a1f9c8893b9982ba1578ddf6137546000000000000000000000000564a5b77edc6e66b32f108b9b8df63a4e6b7ab440000000000000000000000006b0f53dadc2ce610b963788f8014ffed1b818fb4000000000000000000000000796dbe6593e339d76ad5d59ad5845951560718490000000000000000000000006d955d32713abaa10c34f27d9f5608bb737119840000000000000000000000000ee05ab47c2d68dbc821d205d876955b2289d9fb0000000000000000000000007ca4321170ede03dacf21cd2d57945226c93839a0000000000000000000000002ed0c5eedc30985feecbaa446fbc80e34742d217000000000000000000000000b0a0a0d9f00813c5e1ccd5f677263c0bc156093f00000000000000000000000066ed924143d3a20382cd70bf73813070fffe7d8c0000000000000000000000001374fe931e49b15e397a15244eb2d3dc86219bd1"
  says: "the commit plugin: F = 5, 16 signers, 16 accounts that may send reports"
  for: [what, evidence-1, notes]
- id: "membership"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 321
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered signer must hold the Signer role"
  for: [notes]
- id: "transmitter"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 275
  has: "transmitter.role == Role.Transmitter"
  says: "only a configured transmitter may send a report"
  for: [notes]
- id: "token"
  call: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  fn: "getToken()(address)"
  is: "0xa7a0b3fe94121e366d774d60d075f6386f750884"
  says: "the token of the pool is 0xa7a0b3fe"
  for: [what, evidence-1, notes]
- id: "name"
  call: "0xa7a0b3fe94121e366d774d60d075f6386f750884"
  fn: "name()(string)"
  is: "USDFI"
  says: "that token calls itself USDFI"
  for: [what, evidence-1, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xa7a0b3fe94121e366d774d60d075f6386f750884"]
  is: "0xe727f7975bef908c49d0591724669f05f7dad811"
  says: "the CCIP token registry names that pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000044ae84d8e9a37444"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b3465b7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "limit-legacy"
  call: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000044ae84d8e9a37444"
  is: "0x000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000000000000000000000000000000000006b3465b70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000a968163f0a57b40000000000000000000000000000000000000000000000000000007e90bfae1f90000"
  says: "this pool's own inbound limit: 50,000 USDFI now"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000044ae84d8e9a37444000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000a7a0b3fe94121e366d774d60d075f6386f7508840000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000028b57510597c1629ec76f95a2dacd579e18f143600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x000000000000000000000000000000000000000000000a968163f0a57b400000"
  says: "on the word of the off-ramp, 50,000 USDFI are minted for an account it names"
  for: [what, evidence-2, justification, whose, notes]
- id: "over"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000044ae84d8e9a37444000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000a968f44a75922a40000000000000000000000000000a7a0b3fe94121e366d774d60d075f6386f7508840000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000028b57510597c1629ec76f95a2dacd579e18f143600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  reverts_with: "0x1a76572a000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000000000000000000000000a968f44a75922a40000000000000000000000000000a7a0b3fe94121e366d774d60d075f6386f750884"
  says: "one token more is refused by the limit"
  for: [what, evidence-2, notes]
- id: "stranger"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000044ae84d8e9a37444000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000a7a0b3fe94121e366d774d60d075f6386f7508840000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000028b57510597c1629ec76f95a2dacd579e18f143600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000001"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "supply"
  call: "0xa7a0b3fe94121e366d774d60d075f6386f750884"
  fn: "totalSupply()(uint256)"
  is: 1012024065669971323745
  says: "1,012 USDFI exist"
  for: [what, notes]
- id: "old-ramp-1"
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xa7a0b3fe94121e366d774d60d075f6386f750884"]
  is: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  says: "the v1.2 off-ramp 0xefc4a18a names this pool in its own list"
  for: [notes]
- id: "old-ramp-2"
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xa7a0b3fe94121e366d774d60d075f6386f750884"]
  is: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  says: "the v1.2 off-ramp 0x7afe7088 names this pool in its own list"
  for: [notes]
- id: "owner"
  call: "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock 0x44835bbb owns the pool"
  for: [evidence-3, action, justification, notes]
- id: "owner-proxy"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "and the registry's pool"
  for: [evidence-3, action, justification, notes]
- id: "delay"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getMinDelay()(uint256)"
  is: 10800
  says: "it acts after three hours"
  for: [notes]
- id: "setrouter"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "called by the timelock, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0xe727f7975bef908c49d0591724669f05f7dad811"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "mint-right"
  call: "0xa7a0b3fe94121e366d774d60d075f6386f750884"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x44622f4604353e4815a4212d5a3dd137a1c7ff14"]
  is: true
  says: "this pool holds the token's minter role"
  for: [justification, action, notes]
- id: "admin"
  call: "0xa7a0b3fe94121e366d774d60d075f6386f750884"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54"]
  is: true
  says: "the Safe 0x08d71c2f is the token's admin"
  for: [evidence-3, justification, action, notes]
- id: "admin-threshold"
  call: "0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it needs three of its owners"
  for: [evidence-3, notes]
- id: "admin-owners"
  call: "0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54"
  fn: "getOwners()(address[])"
  is: ["0xc1a205de799e7e9d02f35851c7ceeed2075d0caf", "0x2544687600ab2325f096d3e7b6ffd84756572cdb", "0xde078c11e0885fb28057436a4ab751189c1b3416", "0x8a5e6ba5445b98ffea3e746ced2e07f9f123ac6f", "0xa927b0b71e2bc1e8676133ef67332a8eba4c82a8", "0x08eda9c5c89d790dc95abf21f7fa1b55561f946b"]
  says: "its six owners"
  for: [evidence-3, notes]
- id: "move-grant"
  call: "0xa7a0b3fe94121e366d774d60d075f6386f750884"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54"
  is: "0x"
  says: "it can give the mint right to another contract"
  for: [evidence-3, justification, action, notes]
- id: "move-revoke"
  call: "0xa7a0b3fe94121e366d774d60d075f6386f750884"
  data: "0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a600000000000000000000000044622f4604353e4815a4212d5a3dd137a1c7ff14"
  from: "0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54"
  is: "0x"
  says: "and take it from this pool"
  for: [evidence-3, justification, action, notes]
- id: "move-stranger"
  call: "0xa7a0b3fe94121e366d774d60d075f6386f750884"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot give it"
  for: [evidence-3, notes]
- id: "other-chains"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c663c2128a84c44681b1e1e6effbbe94e7ec365a/shared-infrastructure/other-chains.md"
  says: "who owns the pools on the other chains: CCIP"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 39 checks hold. Each of the two source chains lets one message mint 50,000. The admin Safe (3 of 6) can grant the mint right elsewhere and revoke this pool's; a stranger can't. The other pools are CCIP's too."
  claims: "5545ee2e2a5a65a3d8bd7270b5e84738fd006857aac199a3172ce029f7f2897b"
related: []
---

## What happens

This pool mints USDFI on Ethereum when a CCIP off-ramp delivers a message, through the pool CCIP's registry names. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. One message mints up to 50,000; more is refused.

## Evidence

- [The registry's pool](https://etherscan.io/address/0xe727f7975bef908c49d0591724669f05f7dad811#code) hands messages to [this one](https://etherscan.io/address/0x44622f4604353e4815a4212d5a3dd137a1c7ff14#code) when an off-ramp the router lists calls, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which takes 6 of 16 ECDSA signatures.
- One message mints up to 50,000 [USDFI](https://etherscan.io/token/0xa7a0b3fe94121e366d774d60d075f6386f750884): the call was simulated from that off-ramp.
- [The token's admin](https://etherscan.io/address/0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54), a Safe that needs three of six owners, can give the mint right to another contract and take it from this pool.

## Reviewer notes

### Mechanism

The off-ramp 0x26d3681d (CCIP 1.6) calls the registry's pool 0xe727f797 (BurnMintTokenPoolAndProxy 1.5.0), which validates the message (chain, caller listed by the router, remote pool, limit) and forwards it to this older pool (line 54; LegacyPoolWrapper line 82). This pool's router is that proxy, which vouches for itself and for every off-ramp the router lists; this pool mints. The off-ramp takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender, whose keys are public. The mint was simulated from that off-ramp for 50,000 USDFI; from another account the same call reverts. The v1.2 off-ramps 0xefc4a18a and 0x7afe7088 also name this pool in their own lists and can call it directly.

Who can change it: the Safe 0x08d71c2f (3 of 6), the admin of the token, can give the mint right to a new bridge with a check of its own and then take it from this pool (move-grant, move-revoke). Revoking alone is no fix: it would strand the tokens on the other chains. The pools on BNB Chain and Arbitrum are CCIP's too. Who is the token's admin there was not found; it isn't that Safe. Second, CCIP's timelock 0x44835bbb owns both pools and can point them at another router, after three hours.

Rating: the token's own admin can move the mint right, and the other chains' pools belong to the same CCIP administration: MEDIUM (the census on #7479).

### Checks

- eth_getCode at block 26,740,000: 11,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x44622f4604353e4815a4212d5a3dd137a1c7ff14: verified, name BurnMintTokenPool
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits for Arbitrum (the registry's pool: off; this pool: 50,000 now, capacity 50,000, refilling 0.5700 a second).
- Who sets the limits and the router: the owner.
- A power of its own, apart from CCIP: three keys of that Safe could also give the mint right to a forger and so mint USDFI without this pool's limit.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed for #6611 after the confirmed pool cards, with parithosh's published scripts as the guide.
- 2027-01-02: confirmed by a second reader; the fix is now the token admin's move of the mint right, by the census's ruling (#7479, #7495).
