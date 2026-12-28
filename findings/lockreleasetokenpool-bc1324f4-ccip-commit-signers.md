---
id: lockreleasetokenpool-bc1324f4-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release the pufETH locked in this pool"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release the pool's tokens; its owner can move them, once a safe pool exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc1324f4fab8e63bf33e5117bb887671b378bff3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc0896ab1a8cae8c2c1d27d011eb955cca955580d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the tokens to a pool whose off-ramps check post-quantum signatures; until then keep its inbound limits low."
evidence_level: executed
checks:
- id: "release"
  source: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  file: "node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 74
  has: "getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);"
  says: "a release sends the amount in the message to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  file: "node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 67
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  file: "node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/TokenPool.sol"
  line: 228
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may release"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
  is: true
  says: "the router lists off-ramp 0x26d3681d for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 318
  has: "address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "that off-ramp recovers each commit signature with ECDSA"
  for: [what, evidence-1, notes, justification]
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
- id: "token"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  fn: "getToken()(address)"
  is: "0xd9a442856c234a39a81a089c06451ebaa4306a72"
  says: "the pool pays out the token at 0xd9a44285"
  for: [what, notes]
- id: "name"
  call: "0xd9a442856c234a39a81a089c06451ebaa4306a72"
  fn: "name()(string)"
  is: "pufETH"
  says: "that token calls itself pufETH"
  for: [what, whose, notes]
- id: "held"
  call: "0xd9a442856c234a39a81a089c06451ebaa4306a72"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbc1324f4fab8e63bf33e5117bb887671b378bff3"]
  is: 218677059014332832683
  says: "the pool holds 218.68 pufETH"
  for: [what, evidence-2, whose, justification, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xd9a442856c234a39a81a089c06451ebaa4306a72"]
  is: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  says: "the CCIP token registry names this pool for pufETH"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed"
  says: "its limit for that chain lets out 500 pufETH now and refills 500 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000bdac0fa92a470dbab000000000000000000000000d9a442856c234a39a81a089c06451ebaa4306a720000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d1e158549d79c1768170bd694dcba9c9f60ee2b800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x00000000000000000000000000000000000000000000000bdac0fa92a470dbab"
  says: "on the word of the off-ramp the pool pays 218.68 pufETH to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000bdac0fa92a470dbab000000000000000000000000d9a442856c234a39a81a089c06451ebaa4306a720000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d1e158549d79c1768170bd694dcba9c9f60ee2b800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  fn: "owner()(address)"
  is: "0xc0896ab1a8cae8c2c1d27d011eb955cca955580d"
  says: "the owner of the pool is 0xc0896ab1"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0xc0896ab1a8cae8c2c1d27d011eb955cca955580d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that acts on 3 signatures"
  for: [evidence-3, notes]
- id: "move"
  source: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  file: "node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  lines: [96, 100]
  has: "external onlyOwner {"
  says: "the owner names the account that may withdraw"
  for: [evidence-3, action, justification, notes]
- id: "withdraw"
  source: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  file: "node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  lines: [122, 130]
  has: "if (s_rebalancer != msg.sender) revert Unauthorized(msg.sender);"
  says: "that account withdraws any amount the pool holds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter"
  source: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  file: "node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/TokenPool.sol"
  lines: [172, 174]
  has: "public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, notes]
- id: "chains"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  fn: "getSupportedChains()(uint64[])"
  is: [12505351618335765396, 4949039107694359620, 1294465214383781161, 17198166215261833993, 15971525489660198786, 11344663589394136015]
  says: "the pool has six source chains"
  for: [notes]
- id: "ramp2"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router also lists the newer off-ramp 0x408428bc for that chain"
  for: [what, notes]
- id: "pays2"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000bdac0fa92a470dbab000000000000000000000000d9a442856c234a39a81a089c06451ebaa4306a720000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d1e158549d79c1768170bd694dcba9c9f60ee2b800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x00000000000000000000000000000000000000000000000bdac0fa92a470dbab"
  says: "on the newer off-ramp's word the pool pays the same"
  for: [notes]
- id: "manual"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/offRamp/OffRamp.sol"
  lines: [277, 280]
  has: "function manuallyExecute("
  says: "manuallyExecute is external and applies no sender restriction"
  for: [notes]
- id: "threshold"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/offRamp/OffRamp.sol"
  lines: [456, 461]
  has: "(block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;"
  says: "manual execution opens once the committed root is older than the threshold"
  for: [notes]
- id: "dyn"
  call: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  fn: "getDynamicConfig()((address,uint32,address))"
  is: ["0x93669cf8eabe869687544de34b453063fb23bb69", 3600, "0x0000000000000000000000000000000000000000"]
  says: "the threshold is 3,600 seconds, one hour"
  for: [notes]
- id: "limit2"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000ad8bef0a6a427394"
  is: "0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed"
  says: "its limit on chain 12505351618335765396 also lets out 500 pufETH now and refills 500 a day"
  for: [notes]
- id: "limit3"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000044ae84d8e9a37444"
  is: "0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed"
  says: "its limit on chain 4949039107694359620 also lets out 500 pufETH now and refills 500 a day"
  for: [notes]
- id: "limit4"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000011f6dd410d71f529"
  is: "0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed"
  says: "its limit on chain 1294465214383781161 also lets out 500 pufETH now and refills 500 a day"
  for: [notes]
- id: "limit5"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000eeac290d90ce4b09"
  is: "0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed"
  says: "its limit on chain 17198166215261833993 also lets out 500 pufETH now and refills 500 a day"
  for: [notes]
- id: "limit6"
  call: "0xbc1324f4fab8e63bf33e5117bb887671b378bff3"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed"
  says: "its limit on chain 11344663589394136015 also lets out 500 pufETH now and refills 500 a day"
  for: [notes]
- id: "safe-owners"
  call: "0xc0896ab1a8cae8c2c1d27d011eb955cca955580d"
  fn: "getOwners()(address[])"
  is: ["0x82dc9201e609f674cad7ea010aa66f604d389909", "0x6e7646a64324722c971f6a7c5807b65fb6cb7f59", "0x1bfaec64abfddcc8c5da134880d1e71f3e03689e", "0xd70aa9d7280e6fee89b86f53c0b2a363478d5e94", "0x8f97bf67182122d2f1745216a81724143db97e43", "0x206846de1f372a9a603e672ba97a5238cc89aeaa"]
  says: "the owner Safe has six owners and acts on three signatures"
  for: [notes, evidence-3]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae58-076c-724a-bb52-f7110422ce93, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: six source chains at 500 pufETH a day, the 218.68 pufETH release from both off-ramps, the 3-of-6 Safe and its six owners re-read."
  claims: "d009d010886d22d7125ecadea2663051801606fd24c32d3955a7db4ca35dcc8a"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool holds 218.68 pufETH sent to other chains and pays them out when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such a message and takes them all at once: the limit is above the balance.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xbc1324f4fab8e63bf33e5117bb887671b378bff3#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- The pool's [token balance](https://etherscan.io/token/0xd9a442856c234a39a81a089c06451ebaa4306a72?a=0xbc1324f4fab8e63bf33e5117bb887671b378bff3) is 218.68; one message sends its receiver all of them.
- The pool's [owner](https://etherscan.io/address/0xc0896ab1a8cae8c2c1d27d011eb955cca955580d), a Safe that acts on 3 of 6 signatures, can withdraw the tokens and point the pool at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then transfers the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so all their public keys are. Execution is open to all accounts an hour later. The release was simulated from that off-ramp for 218.68 pufETH; from another account the same call reverts. The newer off-ramp 0x408428bc is listed for the same chain and pays the same.

Rated MEDIUM: the owner can set itself as rebalancer and withdraw the whole pool to a new one, so the fix is in its administration's hands, but a pool whose off-ramps check a post-quantum signature has to be built and moved to first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 15,092 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xc0896ab1a8cae8c2c1d27d011eb955cca955580d
- Sourcify for 0xbc1324f4fab8e63bf33e5117bb887671b378bff3: verified, name LockReleaseTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- All of its source chains were read: each with a limit of 500, above the balance.
- pufETH has no price in tools/tokens.json, so the value reads $0; the cards of the two off-ramps value only priced tokens and leave this pool out.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5394, from a search for holders that rely on a carded verifier.
- 2026-12-25: confirmed for #5394: the source chains and their limits, the newer off-ramp, the off-ramp's manual-execution threshold and the owner checks re-read; checks added.
