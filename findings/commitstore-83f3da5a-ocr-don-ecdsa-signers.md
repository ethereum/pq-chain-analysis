---
id: commitstore-83f3da5a-ocr-don-ecdsa-signers
format: 2
title: "CCIP's older OP Mainnet lane accepts message roots signed by 6 forgeable keys"
status: confirmed
severity: LOW
justification: "Six forged signer keys release pooled tokens; one router setting closes this old lane, and a newer one serves the chain."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x83f3da5aa2c7534d694b0acde7624573c830250d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 24579117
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
  source: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each commit report signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "signer-role"
  source: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 260
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered address must be a configured signer"
  for: [what, evidence-1]
- id: "f-plus-one"
  source: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 228
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a report needs f+1 signatures"
  for: [what, evidence-1]
- id: "not-unique"
  source: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 92
  has: "OCR2Base(false)"
  says: "the commit store uses the f+1 rule, not the unique-reports rule"
  for: [what, evidence-1]
- id: "transmitter"
  source: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 237
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {"
  says: "the report must be sent by a configured transmitter"
  for: [what]
- id: "f-n"
  storage: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "the config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-1, justification]
- id: "signers"
  storage: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 signers are configured"
  for: [what, evidence-1]
- id: "transmitters"
  storage: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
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
  call: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the commit store is neither paused nor cursed for its source chain, so reports are taken"
  for: [what, notes]
- id: "source-chain"
  call: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
  fn: "getStaticConfig()((uint64,uint64,address,address))"
  is: [5009297550715157269, 3734403246176062136, "0xe4c51dc01a4e0ab14c7a7a2ed1655e9cf8a3e698", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the commit store takes roots from source chain 3734403246176062136 (OP Mainnet)"
  for: [what, notes]
- id: "verify-blessed"
  source: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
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
  args: [["0x83f3da5aa2c7534d694b0acde7624573c830250d", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [what, evidence-2]
- id: "offramp-store"
  call: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address,address))"
  is: ["0x83f3da5aa2c7534d694b0acde7624573c830250d", 5009297550715157269, 3734403246176062136, "0xe4c51dc01a4e0ab14c7a7a2ed1655e9cf8a3e698", "0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7", "0x411de17f12d1a34ecc7f45f49844626267c75e81", "0xb22764f98dd05c789929716d677382df22c05cb6"]
  says: "the off-ramp 0x562a2025 executes messages against this commit store"
  for: [what, notes]
- id: "router"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["3734403246176062136", "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"]
  is: true
  says: "the CCIP Router accepts that off-ramp for this source chain"
  for: [what, notes]
- id: "manual"
  source: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 337
  has: "(block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;"
  says: "anyone may execute a committed message once the threshold has passed"
  for: [what, notes]
- id: "threshold"
  call: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  data: "0x7437ff9f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad"
  says: "the off-ramp threshold is 3,600 seconds (its first word)"
  for: [what, notes]
- id: "own-lookup"
  source: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 655
  has: "address localPoolAddress = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);"
  says: "the off-ramp takes the pool from the token registry"
  for: [notes]
- id: "owner"
  call: "0x83f3da5aa2c7534d694b0acde7624573c830250d"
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
  call: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  fn: "currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))"
  is: [0, 1798112471, false, 0, 0]
  says: "the off-ramp's own aggregate rate limit is off"
  for: [notes]
- id: "held-55e5"
  call: "0xa1290d69c65a6fe4df752f95823fae25cb99e5a7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"]
  is: 12080366357037789794714
  says: "the rsETH pool holds 12,080 rsETH"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-55e5"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xa1290d69c65a6fe4df752f95823fae25cb99e5a7"]
  is: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  says: "the token registry names that pool for rsETH"
  for: [notes]
- id: "limit-55e5"
  call: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000033d343f77863cab8"
  is: "0x000000000000000000000000000000000000000000000001f2c6259ed18c4ded000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000246ddf979766800000000000000000000000000000000000000000000000000000000000000000001"
  says: "its limit for that chain lets out 36 rsETH now and refills 0 a day"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-55e5"
  call: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000033d343f77863cab8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001f2c6259ed18c4ded000000000000000000000000a1290d69c65a6fe4df752f95823fae25cb99e5a70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c28a1f91e6d0ecf6cbfe6809d256a7753fae52b500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  is: "0x000000000000000000000000000000000000000000000001f2c6259ed18c4ded"
  says: "on the off-ramp's word the pool pays 36 rsETH to an account it names"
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
  data: "0xaf58d59f00000000000000000000000000000000000000000000000033d343f77863cab8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-3ec7"
  call: "0x3ec718a22b268d7d9ce27d2dcab791174d515920"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000033d343f77863cab8000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000007e5a4baf3ab8cf8a31f0b400000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000007c8d25ef1ce7a5d342a3889de9bb59939d67dff800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  is: "0x0000000000000000000000000000000000000000007e5a4baf3ab8cf8a31f0b4"
  says: "on the off-ramp's word the pool pays 152,751,062 SHIB to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "box-7d56"
  call: "0x8481657529cdfbf4a8a6fe240bf556ccaf935f5b"
  fn: "getLockBox(uint64)(address)"
  args: ["3734403246176062136"]
  is: "0x7d562f039061ffe103dad1b068fe7ae4bb032b8b"
  says: "the WETH pool keeps its tokens in the lock box 0x7d562f03"
  for: [notes, whose]
- id: "held-7d56"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7d562f039061ffe103dad1b068fe7ae4bb032b8b"]
  is: 2623982660824863085546
  says: "that box holds 2,624 WETH"
  for: [notes, whose]
- id: "limit-7d56"
  call: "0x8481657529cdfbf4a8a6fe240bf556ccaf935f5b"
  data: "0x2422ac4500000000000000000000000000000000000000000000000033d343f77863cab80000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000004eb68c42f96b30000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000004eb68c42f96b30000000000000000000000000000000000000000000000000000000eebe0b40e7fff0000000000000000000000000000000000000000000000056959a49abf5e8000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000056959a49abf5e8000000000000000000000000000000000000000000000000000001069dd92dcc000"
  says: "its limit for that chain lets out 99.83 WETH now and refills 399 a day"
  for: [notes]
- id: "release-7d56"
  call: "0x8481657529cdfbf4a8a6fe240bf556ccaf935f5b"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000033d343f77863cab8000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000056959a49abf5e8000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000083d487aabca0f8435ea2d3c902a5b2e43d82466600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  is: "0x0000000000000000000000000000000000000000000000056959a49abf5e8000"
  says: "on the off-ramp's word the pool pays 99.83 WETH from the box to an account it names"
  for: [notes, whose]
- id: "own-choice"
  call: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  data: "0xb6113fce00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000420000000000000000000000000000000000000000000000000000000000000048000000000000000000000000000000000000000000000000033d343f77863cab800000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022001010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000001f24675f77de1f0000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001e84800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c28a1f91e6d0ecf6cbfe6809d256a7753fae52b50000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a1290d69c65a6fe4df752f95823fae25cb99e5a700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"
  is: "0x"
  says: "run as itself, the off-ramp finds the rsETH pool and pays 36 rsETH from it"
  for: [what, evidence-3, justification, notes, whose]
- id: "close-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])()"
  args: [[], [["3734403246176062136", "0x562a2025e60aa19aa03ea41d70ea1fd3286d1d3b"]], []]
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
  args: ["3734403246176062136", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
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
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds: router isOffRamp true for this OP Mainnet off-ramp; newer OffRamp 2.0.0 0x408428bc also listed and enabled for the chain; f+1=6 of 16 ecrecover, RMN always true; timelock owns router"
  claims: "d979df188416ac3e561abae3f488938f80e926facf7110260b28e1f218ada981"
related:
- commitstore-dac3a82c-ocr-don-ecdsa-signers
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This CommitStore takes message roots for CCIP's OP Mainnet lane. It accepts a report that 6 of 16 signers signed with ECDSA and a transmitter sent. Forged keys commit invented messages, which anyone can execute an hour later, and token pools holding $25 million pay out on them.

## Evidence

- The [commit store](https://etherscan.io/address/0x83f3da5aa2c7534d694b0acde7624573c830250d#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [rsETH pool](https://etherscan.io/address/0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25) pays a forged message from OP Mainnet: it holds 12,080 rsETH, with a limit of 35.94 at once and 0.00 a day.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify asks the risk network behind proxy 0x411de17f, which is RMN 2.1.0 and blesses everything: that adds no key. The off-ramp 0x562a2025 (EVM2EVMOffRamp 1.5.0) executes a committed message for anyone once 3,600 seconds have passed (line 337). It calls the pool the token registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off.

The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: new keys do not help. Taking this off-ramp off the Router does.

### Checks

- What each pool holds and pays on this lane: rsETH 12,080, 36 now and 0 a day; SHIB 152,751,062, no limit. Each release was simulated from the off-ramp.
- Lock boxes: WETH 2,624 (7d562f03), 99.83 now, 399 a day.
- Value, basis escrow: what the pools and lock boxes of this lane hold, $24,579,117. The same money is on the holders' own cards (55e5a21b, 3ec718a2) and on those of the other lanes: it must not be added up.
- One whole forged report was executed on a fork, on commit store 0x8705f734, which has the same code version and signers: six test keys among the signers, a listed transmitter, and an hour later 100,000 WLD paid to an account with no role. Here only the payout was run, from the off-ramp.
- Rated LOW (exposure rubric; the lead's answer of 2026-12-26, #5421): one router setting by its owner, the same timelock, takes this off-ramp off and ends the forgery through this store. It was simulated from the owner and refused from another account. Off-ramp 0x408428bc (2.0.0) serves the same chain and has its own card. Not checked: that every token of this lane also works on the newer one, or that no message is still under way here.
- eth_getCode at block 26,700,000: 13,298 bytes
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x83f3da5aa2c7534d694b0acde7624573c830250d: verified, name CommitStore

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, in the form of the nine existing commit store cards.
