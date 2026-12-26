---
id: commitstore-9b9ec8e2-ocr-don-ecdsa-signers
format: 2
title: "CCIP commit store accepts roots signed by 6 forgeable keys"
status: confirmed
severity: MEDIUM
justification: "Six forged signer keys and one transmitter key release pooled tokens; the fix is new verification code from Chainlink."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9b9ec8e26955c034828bbd78e22ab258d983dcdb"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9b9ec8e26955c034828bbd78e22ab258d983dcdb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 221339645
  whose: users
  basis: escrow
activity:
  txs_90d: 1
  last:
impact: funds-loss
action: "Move commit verification to a post-quantum scheme, or lower the inbound limits of the pools this lane releases from."
evidence_level: executed
checks:
- id: ecrecover
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each commit report signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: signer-role
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: ccip/ocr/OCR2Base.sol
  line: 260
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: each recovered address must be a configured signer
  for:
  - what
  - evidence-1
- id: f-plus-one
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: ccip/ocr/OCR2Base.sol
  line: 228
  has: expectedNumSignatures = configInfo.f + 1;
  says: a report needs f+1 signatures
  for:
  - what
  - evidence-1
- id: not-unique
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: ccip/CommitStore.sol
  line: 92
  has: OCR2Base(false)
  says: the commit store uses the f+1 rule, not the unique-reports rule
  for:
  - what
  - evidence-1
- id: transmitter
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: ccip/ocr/OCR2Base.sol
  line: 237
  has: if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {
  says: the report must be sent by a configured transmitter
  for:
  - what
- id: f-n
  storage: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000001005'
  says: the config holds f = 5 and n = 16, so 6 of 16 signers sign a report
  for:
  - what
  - evidence-1
  - justification
- id: signers
  storage: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: 16 signers are configured
  for:
  - what
  - evidence-1
- id: transmitters
  storage: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: 16 transmitters are configured
  for:
  - what
- id: signer-eoa
  code: '0x08eaee68e44caae09aa94367181470d92946310e'
  is: empty
  says: a configured signer, 0x08eaee68, is an account without code
  for:
  - notes
- id: live
  call: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  fn: isUnpausedAndNotCursed()(bool)
  is: true
  says: the commit store is neither paused nor cursed for its source chain, so reports are taken
  for:
  - what
  - notes
- id: source-chain
  call: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  fn: getStaticConfig()((uint64,uint64,address,address))
  is:
  - 5009297550715157269
  - 11344663589394136015
  - '0x35c724666ba31632a56bad4390eb69f206ab60c7'
  - '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the commit store takes roots from source chain 11344663589394136015 and asks the risk network proxy 0x411de17f
  for:
  - what
  - notes
- id: verify-blessed
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: ccip/CommitStore.sol
  line: 178
  has: if (!isBlessed(root)) {
  says: a root counts only if the risk network blesses it
  for:
  - evidence-2
  - notes
- id: arm
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: getARM()(address)
  is: '0x0b047953451a207743fb62541b21199b95190602'
  says: the risk network proxy points at 0x0b047953
  for:
  - evidence-2
- id: always-blessed
  source: '0x0b047953451a207743fb62541b21199b95190602'
  file: RMN.sol
  lines:
  - 133
  - 137
  has: external pure override returns (bool) { return true; }
  says: that risk network answers every blessing query with true
  for:
  - what
  - evidence-2
  - justification
- id: blessed-now
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isBlessed((address,bytes32))(bool)
  args:
  - - '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
    - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: true
  says: an arbitrary root is reported blessed at the block
  for:
  - what
  - evidence-2
- id: not-paused
  call: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  fn: paused()(bool)
  is: false
  says: the commit store is not paused
  for:
  - notes
- id: offramp-store
  call: '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  fn: getStaticConfig()((address,uint64,uint64,address,address,address,address))
  is:
  - '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  - 5009297550715157269
  - 11344663589394136015
  - '0x35c724666ba31632a56bad4390eb69f206ab60c7'
  - '0x7afe7088aff57173565f4b034167643aa8b9171c'
  - '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  - '0xb22764f98dd05c789929716d677382df22c05cb6'
  says: the off-ramp 0x66d84fed executes messages against this commit store
  for:
  - what
  - notes
- id: router
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '11344663589394136015'
  - '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  is: true
  says: the CCIP Router accepts that off-ramp for this source chain
  for:
  - what
  - notes
- id: manual
  source: '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  file: ccip/offRamp/EVM2EVMOffRamp.sol
  line: 337
  has: (block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;
  says: anyone may execute a committed message once the threshold has passed
  for:
  - what
  - notes
- id: threshold
  call: '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  data: '0x7437ff9f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad'
  says: the off-ramp threshold is 3,600 seconds (its first word)
  for:
  - what
  - notes
- id: owner
  call: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner is 0x44835bbb, which sets signers and transmitters
  for:
  - action
  - notes
- id: owner-delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the owner is a timelock with a three-hour minimum delay
  for:
  - notes
- id: offramp-limit
  call: '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  fn: currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))
  is:
  - 0
  - 1798112471
  - false
  - 0
  - 0
  says: the off-ramp's own aggregate rate limit is off
  for:
  - notes
- id: rmn-version
  call: '0x0b047953451a207743fb62541b21199b95190602'
  fn: typeAndVersion()(string)
  is: RMN 2.1.0
  says: the risk network is RMN 2.1.0
  for:
  - notes
- id: "held-ecf6"
  call: "0xfa2b947eec368f42195f24f36d2af29f7c24cec2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xecf61d6faa3b9fae7195af3bc9891450c1733f78"]
  is: 165299947775310764637795229
  says: "the USDf pool holds 165,299,948 USDf"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-ecf6"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xfa2b947eec368f42195f24f36d2af29f7c24cec2"]
  is: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  says: "the token registry names that pool for USDf"
  for: [notes]
- id: "limit-ecf6"
  call: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-ecf6"
  call: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000088bba01fde5ae05d91b39d000000000000000000000000fa2b947eec368f42195f24f36d2af29f7c24cec20000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000004b66431f9e5f5cd026ae48e617902207b43048d400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12"
  is: "0x00000000000000000000000000000000000000000088bba01fde5ae05d91b39d"
  says: "on the off-ramp's word the pool pays 165,299,948 USDf to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "held-36a7"
  call: "0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"]
  is: 20902661511034577446692059
  says: "the USD1 pool holds 20,902,662 USD1"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-36a7"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"]
  is: "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"
  says: "the token registry names that pool for USD1"
  for: [notes]
- id: "limit-36a7"
  call: "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x0000000000000000000000000000000000000000002d7eb3f96e071000000000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000002d7eb3f96e071000000000000000000000000000000000000000000000000000000022777f5b63215c0000"
  says: "its limit for that chain lets out 55,000,000 USD1 now and refills 54,933,120 a day"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-36a7"
  call: "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000114a4f8d1196dbc99ae4db0000000000000000000000008d0d000ee44948fc98c9b98a4fa4921476f08b0d0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ce3f7378ae409e1ce0dd6ffa70ab683326b73f0400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12"
  is: "0x000000000000000000000000000000000000000000114a4f8d1196dbc99ae4db"
  says: "on the off-ramp's word the pool pays 20,902,662 USD1 to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "held-0e9c"
  call: "0x98a878b1cd98131b271883b390f68d2c90674665"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"]
  is: 20038001870190960669924329
  says: "the apxUSD pool holds 20,038,002 apxUSD"
  for: [what, notes, whose]
- id: "registry-0e9c"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x98a878b1cd98131b271883b390f68d2c90674665"]
  is: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  says: "the token registry names that pool for apxUSD"
  for: [notes]
- id: "limit-0e9c"
  call: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x00000000000000000000000000000000000000000000152d02c7e14af6000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000152d02c7e14af6000000000000000000000000000000000000000000000000000000100fefe7a2eca0ce"
  says: "its limit for that chain lets out 100,000 apxUSD now and refills 100,000 a day"
  for: [notes]
- id: "release-0e9c"
  call: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000152d02c7e14af600000000000000000000000000000098a878b1cd98131b271883b390f68d2c906746650000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000fd957d7e27d239da5455b82303b2f618f73a9c4900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12"
  is: "0x00000000000000000000000000000000000000000000152d02c7e14af6000000"
  says: "on the off-ramp's word the pool pays 100,000 apxUSD to an account it names"
  for: [notes]
- id: "held-c785"
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc785d05961b3c537cac11f1d496876a255f6d650"]
  is: 1269060357827915599246099871
  says: "the WLFI pool holds 1,269,060,358 WLFI"
  for: [what, notes, whose]
- id: "registry-c785"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"]
  is: "0xc785d05961b3c537cac11f1d496876a255f6d650"
  says: "the token registry names that pool for WLFI"
  for: [notes]
- id: "limit-c785"
  call: "0xc785d05961b3c537cac11f1d496876a255f6d650"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x000000000000000000000000000000000000000001c6f307be4c469000000000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000001c6f307be4c46900000000000000000000000000000000000000000000000000000015915d5771370200000"
  says: "its limit for that chain lets out 550,000,000 WLFI now and refills 549,996,480 a day"
  for: [notes]
- id: "release-c785"
  call: "0xc785d05961b3c537cac11f1d496876a255f6d650"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000001c6f307be4c469000000000000000000000000000000000da5e1988097297dcdc1f90d4dfe7909e847cbef60000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a92261171d09aea90bbf86c75a7322519f014c7800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12"
  is: "0x000000000000000000000000000000000000000001c6f307be4c469000000000"
  says: "on the off-ramp's word the pool pays 550,000,000 WLFI to an account it names"
  for: [notes]
- id: "held-0f1b"
  call: "0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0f1bac2ea0311130da778c1ca287204338739f73"]
  is: 5175120286909361662535298
  says: "the apyUSD pool holds 5,175,120 apyUSD"
  for: [what, notes, whose]
- id: "registry-0f1b"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a"]
  is: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  says: "the token registry names that pool for apyUSD"
  for: [notes]
- id: "limit-0f1b"
  call: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x00000000000000000000000000000000000000000000152d02c7e14af6000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000152d02c7e14af6000000000000000000000000000000000000000000000000000000100fefe7a2eca0ce"
  says: "its limit for that chain lets out 100,000 apyUSD now and refills 100,000 a day"
  for: [notes]
- id: "release-0f1b"
  call: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000152d02c7e14af600000000000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000363332b186a4afce7a754a49f34d1543aec5e78600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12"
  is: "0x00000000000000000000000000000000000000000000152d02c7e14af6000000"
  says: "on the off-ramp's word the pool pays 100,000 apyUSD to an account it names"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a272a2-f258-70fc-b7c1-ca813ab10d10, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6-of-16 ecrecover (OCR2Base 228-260), RMN 2.1.0 isBlessed pure true, off-ramp manual exec after 3,600 s and a pool supporting the chain settle every claim"
  claims: "92832110aefa53c6a9ba305c9e698ac94264b20afc11a73adcd8e084c290b845"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6-of-16 ecrecover quorum, RMN blessing always true, off-ramp manual execution open to anyone, and each pool's release simulated from the listed off-ramp settle every claim; the value sums those pools"
  claims: "0daaf4e53b2404d367e46777947891155b69cb384758783f1447e69d497a4855"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
- commitstore-9b9ec8e2-rotate-signer-before-migrating
- lockreleasetokenpool-ecf61d6f-ccip-commit-signers
---

## What happens

This CommitStore takes message roots for CCIP's BNB Chain lane, in reports that 6 of 16 signers sign with ECDSA and a transmitter sends. Forged keys let anyone run invented messages an hour later. They pay $189 million at once and $193 million in a day, from shared token pools holding $221 million.

## Evidence

- The [commit store](https://etherscan.io/address/0x9b9ec8e26955c034828bbd78e22ab258d983dcdb#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [USDf pool](https://etherscan.io/address/0xecf61d6faa3b9fae7195af3bc9891450c1733f78) pays a forged message from BNB Chain: it holds 165.3 million USDf, with no limit for this lane.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify returns a root's timestamp only if isBlessed, but the risk network behind proxy 0x411de17f is RMN 2.1.0, whose isBlessed is pure and returns true: the blessing adds no key. The off-ramp 0x66d84fed (EVM2EVMOffRamp 1.5.0) executes a committed message manually for anyone once 3,600 seconds have passed (line 337), so no execution key is needed; it calls the pool the token admin registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off. All 65 commit stores behind the Router's 1.2 and 1.5 off-ramps share these 16 signers and 16 transmitters, so the same 7 keys open every such lane. The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: the fix is new verification code from Chainlink.

### Checks

- Header facts: this address alone, at block 26,700,000. It holds nothing itself; the value is what the pools this lane reaches hold, $221,339,645, by basis `escrow`.
- What each pool holds and pays on this lane: USDf 165,299,948, no limit; USD1 20,902,662, 55,000,000 now and 54,933,120 a day; apxUSD 20,038,002, 100,000 now and 100,000 a day; WLFI 1,269,060,358, 550,000,000 now and 549,996,480 a day; apyUSD 5,175,120, 100,000 now and 100,000 a day. Each release was simulated from the off-ramp.
- At block 26,700,000, by those limits, forged messages on this lane pay $189.4 million at once and $193.4 million in the first 24 hours: for each pool, its balance, or its limit plus a day's refill if that is less.
- The same money is on the holders' own cards (ecf61d6f, 36a72ed0, 0e9ca42b, c785d059, 0f1bac2e) and on those of the other lanes: several stores draw on the same pools, so neither the value nor these amounts may be added up.
- Signers and transmitters are read from storage slots 6 and 7 (16 each). All 65 commit stores in use share them.
- Rated MEDIUM: the fix needs new verification code, not a setting.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; checks added for the pool's support of this chain and for the curse state.
- 2026-12-25: value moved from $0 to what the pools of this lane hold (`escrow`), read at block 26,700,000; releases simulated.
- 2026-12-26: payout per lane stated (at once and in a day); a whole forged report run on a fork.
