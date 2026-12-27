---
id: commitstore-facfe88f-ocr-don-ecdsa-signers
format: 2
title: "CCIP's older ApeChain lane accepts message roots signed by 6 forgeable keys"
status: confirmed
severity: LOW
justification: "Six forged signer keys release pooled tokens; one router setting closes this old lane, and a newer one serves the chain."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 2533342
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take this off-ramp off the CCIP Router: the newer lane already serves this chain."
evidence_level: executed
checks:
- id: "ecrecover"
  source: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each commit report signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "signer-role"
  source: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 260
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered address must be a configured signer"
  for: [what, evidence-1]
- id: "f-plus-one"
  source: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 228
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a report needs f+1 signatures"
  for: [what, evidence-1]
- id: "not-unique"
  source: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 92
  has: "OCR2Base(false)"
  says: "the commit store uses the f+1 rule, not the unique-reports rule"
  for: [what, evidence-1]
- id: "transmitter"
  source: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 237
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {"
  says: "the report must be sent by a configured transmitter"
  for: [what]
- id: "f-n"
  storage: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "the config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-1, justification]
- id: "signers"
  storage: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 signers are configured"
  for: [what, evidence-1]
- id: "transmitters"
  storage: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  slot: "0x7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 transmitters are configured"
  for: [what]
- id: "signer-eoa"
  code: "0x08eaee68e44caae09aa94367181470d92946310e"
  is: "empty"
  says: "a configured signer, 0x08eaee68, is an account without code"
  for: [notes]
- id: "live"
  call: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the commit store is neither paused nor cursed for its source chain, so reports are taken"
  for: [what, notes]
- id: "source-chain"
  call: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  fn: "getStaticConfig()((uint64,uint64,address,address))"
  is: [5009297550715157269, 14894068710063348487, "0xe8673c392bb781ad26c214078599f34bdf97fe50", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the commit store takes roots from source chain 14894068710063348487 (ApeChain)"
  for: [what, notes]
- id: "verify-blessed"
  source: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 178
  has: "if (!isBlessed(root)) {"
  says: "a root counts only if the risk network blesses it"
  for: [evidence-2, notes]
- id: "arm"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "getARM()(address)"
  is: "0x0b047953451a207743fb62541b21199b95190602"
  says: "the risk network proxy points at 0x0b047953"
  for: [evidence-2]
- id: "always-blessed"
  source: "0x0b047953451a207743fb62541b21199b95190602"
  file: "contracts/rmn/RMN.sol"
  lines: [133, 137]
  has: "external pure override returns (bool) { return true; }"
  says: "that risk network answers every blessing query with true"
  for: [what, evidence-2, justification]
- id: "blessed-now"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "isBlessed((address,bytes32))(bool)"
  args: [["0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [what, evidence-2]
- id: "offramp-store"
  call: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address,address))"
  is: ["0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6", 5009297550715157269, 14894068710063348487, "0xe8673c392bb781ad26c214078599f34bdf97fe50", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81", "0xb22764f98dd05c789929716d677382df22c05cb6"]
  says: "the off-ramp 0x7115f0fb executes messages against this commit store"
  for: [what, notes]
- id: "router"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["14894068710063348487", "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"]
  is: true
  says: "the CCIP Router accepts that off-ramp for this source chain"
  for: [what, notes]
- id: "manual"
  source: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 337
  has: "(block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;"
  says: "anyone may execute a committed message once the threshold has passed"
  for: [what, notes]
- id: "threshold"
  call: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  data: "0x7437ff9f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad"
  says: "the off-ramp threshold is 3,600 seconds (its first word)"
  for: [what, notes]
- id: "own-lookup"
  source: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 655
  has: "address localPoolAddress = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);"
  says: "the off-ramp takes the pool from the token registry"
  for: [notes]
- id: "owner"
  call: "0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "the owner is 0x44835bbb, which sets signers and transmitters"
  for: [action, notes]
- id: "owner-delay"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getMinDelay()(uint256)"
  is: 10800
  says: "the owner is a timelock with a three-hour minimum delay"
  for: [notes]
- id: "offramp-limit"
  call: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  fn: "currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))"
  is: [0, 1798112471, false, 0, 0]
  says: "the off-ramp's own aggregate rate limit is off"
  for: [notes]
- id: "held-1b74"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1b7492c3bd23a4adb448710e4275ff14a5288932"]
  is: 317696891154022012738809
  says: "the LINK pool holds 317,697 LINK"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-1b74"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x514910771af9ca656af840dff83e8264ecf986ca"]
  is: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  says: "the token registry names that pool for LINK"
  for: [notes]
- id: "limit-1b74"
  call: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000ceb25c9463961b07"
  is: "0x0000000000000000000000000000000000000000000005d2c72a2ac16a400000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000005d2c72a2ac16a400000000000000000000000000000000000000000000000000000046ac85fb3344600"
  says: "its limit for that chain lets out 27,500 LINK now and refills 27,500 a day"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-1b74"
  call: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000ceb25c9463961b07000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000005d2c72a2ac16a400000000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000e4704a46a8e6953118054386f4bee0cd9abeef9500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  is: "0x0000000000000000000000000000000000000000000005d2c72a2ac16a400000"
  says: "on the off-ramp's word the pool pays 27,500 LINK to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "box-d3f7"
  call: "0xa3de468f09e93393b1b74be5b1dce5e9c9dd0197"
  fn: "getLockBox(uint64)(address)"
  args: ["14894068710063348487"]
  is: "0xd3f73641e9df30bb5630af488bf656e36abb565c"
  says: "the wstETH pool keeps its tokens in the lock box 0xd3f73641"
  for: [notes, whose]
- id: "held-d3f7"
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd3f73641e9df30bb5630af488bf656e36abb565c"]
  is: 9109458032268043841
  says: "that box holds 9.11 wstETH"
  for: [notes, whose]
- id: "limit-d3f7"
  call: "0xa3de468f09e93393b1b74be5b1dce5e9c9dd0197"
  data: "0x2422ac45000000000000000000000000000000000000000000000000ceb25c9463961b070000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000543664971ed09000000000000000000000000000000000000000000000001e87f85809dc01000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000001e87f85809dc010000000000000000000000000000000000000000000000000000005ca23b73084bd"
  says: "its limit for that chain lets out 35.20 wstETH now and refills 141 a day"
  for: [notes]
- id: "release-d3f7"
  call: "0xa3de468f09e93393b1b74be5b1dce5e9c9dd0197"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000ceb25c9463961b07000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000007e6b4bd0fdaa66410000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000881b2a55022ac8adffab735adee4b85efe49d50c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  is: "0x0000000000000000000000000000000000000000000000007e6b4bd0fdaa6641"
  says: "on the off-ramp's word the pool pays 9.11 wstETH from the box to an account it names"
  for: [notes, whose]
- id: "box-83d9"
  call: "0x8481657529cdfbf4a8a6fe240bf556ccaf935f5b"
  fn: "getLockBox(uint64)(address)"
  args: ["14894068710063348487"]
  is: "0x83d90e0896e88035a6eb62777a7609f817136ec9"
  says: "the WETH pool keeps its tokens in the lock box 0x83d90e08"
  for: [notes, whose]
- id: "held-83d9"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x83d90e0896e88035a6eb62777a7609f817136ec9"]
  is: 5311295963365983726
  says: "that box holds 5.31 WETH"
  for: [notes, whose]
- id: "limit-83d9"
  call: "0x8481657529cdfbf4a8a6fe240bf556ccaf935f5b"
  data: "0x2422ac45000000000000000000000000000000000000000000000000ceb25c9463961b070000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000543664971ed08000000000000000000000000000000000000000000000001e87f85809dc01000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000001e87f85809dc010000000000000000000000000000000000000000000000000000005ca23b73084bc"
  says: "its limit for that chain lets out 35.20 WETH now and refills 141 a day"
  for: [notes]
- id: "release-83d9"
  call: "0x8481657529cdfbf4a8a6fe240bf556ccaf935f5b"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000ceb25c9463961b07000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000049b58389c96545ee000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000093e3677758fae3714072c286dcecff402373d58500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  is: "0x00000000000000000000000000000000000000000000000049b58389c96545ee"
  says: "on the off-ramp's word the pool pays 5.31 WETH from the box to an account it names"
  for: [notes, whose]
- id: "own-choice"
  call: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  data: "0xb6113fce000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000004200000000000000000000000000000000000000000000000000000000000000480000000000000000000000000000000000000000000000000ceb25c9463961b0700000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022001010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000005d149868a74ef0000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001e84800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000e4704a46a8e6953118054386f4bee0cd9abeef950000000000000000000000000000000000000000000000000000000000000020000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"
  is: "0x"
  says: "run as itself, the off-ramp finds the LINK pool and pays 27,472 LINK from it"
  for: [what, evidence-3, justification, notes, whose]
- id: "close-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])()"
  args: [[], [["14894068710063348487", "0x7115f0fb22e0a85133c06b50adc3b90b335ea175"]], []]
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: ""
  says: "one call by the router's owner takes this off-ramp off the router"
  for: [justification, action, notes]
- id: "close-owner"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "the router's owner is CCIP's timelock"
  for: [justification, action, notes]
- id: "newer-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["14894068710063348487", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router also lists off-ramp 0x408428bc for this chain"
  for: [justification, notes]
- id: "newer-version"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  fn: "typeAndVersion()(string)"
  is: "OffRamp 2.0.0"
  says: "that off-ramp is the newer version"
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ApeChain lane: router lists old off-ramp 0x7115f0fb and enabled OffRamp 2.0.0 for the chain; 6-of-16 ecrecover; LINK pool + wstETH/WETH boxes = $2.53M at feeds; LINK limit 27,500 now and a day."
  claims: "7aa93907a38934c00b0edc7853dfa21f6df2a2883223192c444463755144f4ba"
related:
- commitstore-dac3a82c-ocr-don-ecdsa-signers
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This CommitStore takes message roots for CCIP's ApeChain lane. It accepts a report that 6 of 16 signers signed with ECDSA and a transmitter sent. Forged keys commit invented messages, which anyone can execute an hour later, and token pools holding $2.5 million pay out on them.

## Evidence

- The [commit store](https://etherscan.io/address/0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [LINK pool](https://etherscan.io/address/0x1b7492c3bd23a4adb448710e4275ff14a5288932) pays a forged message from ApeChain: it holds 317,697 LINK, with a limit of 27,500 at once and 27,500 a day.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify asks the risk network behind proxy 0x411de17f, which is RMN 2.1.0 and blesses everything: that adds no key. The off-ramp 0x7115f0fb (EVM2EVMOffRamp 1.5.0) executes a committed message for anyone once 3,600 seconds have passed (line 337). It calls the pool the token registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off.

The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: new keys do not help. Taking this off-ramp off the Router does.

### Checks

- What each pool holds and pays on this lane: LINK 317,697, 27,500 now and 27,500 a day. Each release was simulated from the off-ramp.
- Lock boxes: wstETH 9.11 (d3f73641), 35.20 now, 141 a day; WETH 5.31 (83d90e08), 35.20 now, 141 a day.
- Value, basis escrow: what the pools and lock boxes of this lane hold, $2,533,342. The same money is on the holders' own cards (1b7492c3) and on those of the other lanes: it must not be added up.
- One whole forged report was executed on a fork, on commit store 0x8705f734, which has the same code version and signers: six test keys among the signers, a listed transmitter, and an hour later 100,000 WLD paid to an account with no role. Here only the payout was run, from the off-ramp.
- Rated LOW (exposure rubric; the lead's answer of 2026-12-26, #5421): one router setting by its owner, the same timelock, takes this off-ramp off and ends the forgery through this store. It was simulated from the owner and refused from another account. Off-ramp 0x408428bc (2.0.0) serves the same chain and has its own card. Not checked: that every token of this lane also works on the newer one, or that no message is still under way here.
- eth_getCode at block 26,700,000: 13,298 bytes
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xfacfe88fdf03ab7d30d6ca45a070df7c54551fd6: verified, name CommitStore

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, in the form of the nine existing commit store cards.
