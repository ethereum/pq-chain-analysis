---
id: commitstore-a4755cd6-ocr-don-ecdsa-signers
format: 2
title: "CCIP's older Wemix lane accepts message roots signed by 6 forgeable keys"
status: confirmed
severity: LOW
justification: "Six forged signer keys release pooled tokens; one router setting closes this old lane, and a newer one serves the chain."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4755cd68ca2092447c8c842659a2931f9110320#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 3706672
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
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each commit report signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "signer-role"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 260
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered address must be a configured signer"
  for: [what, evidence-1]
- id: "f-plus-one"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 228
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a report needs f+1 signatures"
  for: [what, evidence-1]
- id: "not-unique"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 92
  has: "OCR2Base(false)"
  says: "the commit store uses the f+1 rule, not the unique-reports rule"
  for: [what, evidence-1]
- id: "transmitter"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 237
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {"
  says: "the report must be sent by a configured transmitter"
  for: [what]
- id: "f-n"
  storage: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "the config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-1, justification]
- id: "signers"
  storage: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 signers are configured"
  for: [what, evidence-1]
- id: "transmitters"
  storage: "0xa4755cd68ca2092447c8c842659a2931f9110320"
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
  call: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the commit store is neither paused nor cursed for its source chain, so reports are taken"
  for: [what, notes]
- id: "source-chain"
  call: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  fn: "getStaticConfig()((uint64,uint64,address,address))"
  is: [5009297550715157269, 5142893604156789321, "0x6c6dd4fca5a7b2f11aa3057ab573dd8878c76c5e", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the commit store takes roots from source chain 5142893604156789321 (Wemix)"
  for: [what, notes]
- id: "verify-blessed"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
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
  args: [["0xa4755cd68ca2092447c8c842659a2931f9110320", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [what, evidence-2]
- id: "offramp-store"
  call: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address,address))"
  is: ["0xa4755cd68ca2092447c8c842659a2931f9110320", 5009297550715157269, 5142893604156789321, "0x6c6dd4fca5a7b2f11aa3057ab573dd8878c76c5e", "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5", "0x411de17f12d1a34ecc7f45f49844626267c75e81", "0xb22764f98dd05c789929716d677382df22c05cb6"]
  says: "the off-ramp 0xc1ecce58 executes messages against this commit store"
  for: [what, notes]
- id: "router"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["5142893604156789321", "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"]
  is: true
  says: "the CCIP Router accepts that off-ramp for this source chain"
  for: [what, notes]
- id: "manual"
  source: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 337
  has: "(block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;"
  says: "anyone may execute a committed message once the threshold has passed"
  for: [what, notes]
- id: "threshold"
  call: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  data: "0x7437ff9f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad"
  says: "the off-ramp threshold is 3,600 seconds (its first word)"
  for: [what, notes]
- id: "own-lookup"
  source: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 655
  has: "address localPoolAddress = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);"
  says: "the off-ramp takes the pool from the token registry"
  for: [notes]
- id: "owner"
  call: "0xa4755cd68ca2092447c8c842659a2931f9110320"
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
  call: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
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
  data: "0xaf58d59f000000000000000000000000000000000000000000000000475f3a7c1964d249"
  is: "0x000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000000000000000000000000000404110781e0f0000"
  says: "its limit for that chain lets out 50,000 LINK now and refills 400,032 a day"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-1b74"
  call: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000475f3a7c1964d249000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000068d26704300349630fd7824ac85483ded85355cf00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  is: "0x000000000000000000000000000000000000000000000a968163f0a57b400000"
  says: "on the off-ramp's word the pool pays 50,000 LINK to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "held-3ec7"
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3ec718a22b268d7d9ce27d2dcab791174d515920"]
  is: 152751062387314779101458612
  says: "the SHIB pool holds 152,751,062 SHIB"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-3ec7"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"]
  is: "0x3ec718a22b268d7d9ce27d2dcab791174d515920"
  says: "the token registry names that pool for SHIB"
  for: [notes]
- id: "limit-3ec7"
  call: "0x3ec718a22b268d7d9ce27d2dcab791174d515920"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000475f3a7c1964d249"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-3ec7"
  call: "0x3ec718a22b268d7d9ce27d2dcab791174d515920"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000475f3a7c1964d249000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000007e5a4baf3ab8cf8a31f0b400000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000cba02ac9c24fe7b38123976c85fe03bbf4c508100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  is: "0x0000000000000000000000000000000000000000007e5a4baf3ab8cf8a31f0b4"
  says: "on the off-ramp's word the pool pays 152,751,062 SHIB to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "own-choice"
  call: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  data: "0xb6113fce000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000004200000000000000000000000000000000000000000000000000000000000000480000000000000000000000000000000000000000000000000475f3a7c1964d24900000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022001010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000a93cb80418ec98000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001e8480000000000000000000000000000000000000000000000000000000000000002000000000000000000000000068d26704300349630fd7824ac85483ded85355cf0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  is: "0x"
  says: "run as itself, the off-ramp finds the LINK pool and pays 49,950 LINK from it"
  for: [what, evidence-3, justification, notes, whose]
- id: "close-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])()"
  args: [[], [["5142893604156789321", "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"]], []]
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
  args: ["5142893604156789321", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router also lists off-ramp 0x408428bc for this chain"
  for: [justification, notes]
- id: "newer-version"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  fn: "typeAndVersion()(string)"
  is: "OffRamp 2.0.0"
  says: "that off-ramp is the newer version"
  for: [justification, notes]
- id: "usdc-registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: "0xf70b4b6ec7adb8822b23119c844729e9b1b1683d"
  says: "CCIP's token registry names this pool proxy for USDC"
  for: [notes]
- id: "usdc-price"
  call: "0x8fffffd4afb6115b954bd326cbe7b4ba576818f6"
  fn: "latestAnswer()(int256)"
  is: 99983000
  says: "Chainlink prices USDC at $0.99983"
  for: [notes, whose]
- id: "box-c373"
  call: "0xed37ecdcc2bb79ab310457702713626d5c07fc2d"
  fn: "getLockBox(uint64)(address)"
  args: ["5142893604156789321"]
  is: "0xc373cb40513af4a9a128e6350f2b127f5d413e88"
  says: "the siloed USDC pool keeps chain 5142893604156789321's USDC in the lock box 0xc373cb40"
  for: [notes, whose]
- id: "held-c373"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc373cb40513af4a9a128e6350f2b127f5d413e88"]
  is: 1199133364945
  says: "that box holds 1,199,133 USDC"
  for: [notes, whose]
- id: "limit-c373"
  call: "0xed37ecdcc2bb79ab310457702713626d5c07fc2d"
  data: "0x2422ac45000000000000000000000000000000000000000000000000475f3a7c1964d2490000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000b09b36000000000000000000000000000000000000000000000000000000199c82cc00000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000199c82cc000000000000000000000000000000000000000000000000000000000000134d68"
  says: "its limit for that chain lets out 110,000 USDC now and refills 109,296 a day"
  for: [notes]
- id: "release-c373"
  call: "0xf70b4b6ec7adb8822b23119c844729e9b1b1683d"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000475f3a7c1964d249000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000199c82cc00000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000005937c7096b054564c6f17b7e61d9abf1256b05930000000000000000000000000000000000000000000000000000000000000004fa7c07de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  is: "0x000000000000000000000000000000000000000000000000000000199c82cc00"
  says: "on the off-ramp's word the pool pays 110,000 USDC from the box to an account it names"
  for: [notes, whose]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wemix lane: ECDSA 6-of-16, RMN always true; router lists old off-ramp and newer 0x408428bc (OffRamp 2.0.0) for the selector; $2.5M = LINK 2,507,247 + SHIB 494 at feeds."
  claims: "9ad459fb26f57f8072ece891f55e76d7dd20a90d66746d759fc56f127febaf39"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wemix: the LINK and SHIB pools plus the new USDC box c373 (1,199,133 USDC, release ok) give the $3.7M in value.usd and text (3,706,672 less 1,198,930 is the earlier $2.5M); escrow fits."
  claims: "b2814df8eb22aeb90dafd39e8ed8801840a0bd8256543ea7bbc2a0c6ae95024f"
related:
- commitstore-dac3a82c-ocr-don-ecdsa-signers
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This CommitStore takes message roots for CCIP's Wemix lane. It accepts a report that 6 of 16 signers signed with ECDSA and a transmitter sent. Forged keys commit invented messages, which anyone can execute an hour later, and token pools holding $3.7 million pay out on them.

## Evidence

- The [commit store](https://etherscan.io/address/0xa4755cd68ca2092447c8c842659a2931f9110320#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [LINK pool](https://etherscan.io/address/0x1b7492c3bd23a4adb448710e4275ff14a5288932) pays a forged message from Wemix: it holds 317,697 LINK, with a limit of 50,000 at once and 400,032 a day.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify asks the risk network behind proxy 0x411de17f, which is RMN 2.1.0 and blesses everything: that adds no key. The off-ramp 0xc1ecce58 (EVM2EVMOffRamp 1.5.0) executes a committed message for anyone once 3,600 seconds have passed (line 337). It calls the pool the token registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off.

The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: new keys do not help. Taking this off-ramp off the Router does.

### Checks

- What each pool holds and pays on this lane: LINK 317,697, 50,000 now and 400,032 a day; SHIB 152,751,062, no limit. Each release was simulated from the off-ramp.
- USDC lock box (siloed pool ed37ecdc): 1,199,133 (c373cb40), 110,000 now, 109,296 a day.
- Value, basis escrow: what the pools and lock boxes of this lane hold, $3,706,672. The same money is on the holders' own cards (1b7492c3, 3ec718a2) and on those of the other lanes: it must not be added up.
- One whole forged report was executed on a fork, on commit store 0x8705f734, which has the same code version and signers: six test keys among the signers, a listed transmitter, and an hour later 100,000 WLD paid to an account with no role. Here only the payout was run, from the off-ramp.
- Rated LOW (exposure rubric; the lead's answer of 2026-12-26, #5421): one router setting by its owner, the same timelock, takes this off-ramp off and ends the forgery through this store. It was simulated from the owner and refused from another account. Off-ramp 0x408428bc (2.0.0) serves the same chain and has its own card. Not checked: that every token of this lane also works on the newer one, or that no message is still under way here.
- eth_getCode at block 26,700,000: 13,298 bytes
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xa4755cd68ca2092447c8c842659a2931f9110320: verified, name CommitStore

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, in the form of the nine existing commit store cards.
- 2026-12-30: USDC lock boxes added ($2,507,742 to $3,706,672).
