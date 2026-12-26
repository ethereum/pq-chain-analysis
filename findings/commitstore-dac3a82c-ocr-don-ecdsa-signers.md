---
id: commitstore-dac3a82c-ocr-don-ecdsa-signers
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
  address: "0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 343478536
  whose: users
  basis: escrow
activity:
  txs_90d: 3
  last:
impact: funds-loss
action: "Move commit verification to a post-quantum scheme, or lower the inbound limits of the pools this lane releases from."
evidence_level: executed
checks:
- id: ecrecover
  source: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  file: ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each commit report signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: signer-role
  source: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  file: ccip/ocr/OCR2Base.sol
  line: 260
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: each recovered address must be a configured signer
  for:
  - what
  - evidence-1
- id: f-plus-one
  source: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  file: ccip/ocr/OCR2Base.sol
  line: 228
  has: expectedNumSignatures = configInfo.f + 1;
  says: a report needs f+1 signatures
  for:
  - what
  - evidence-1
- id: not-unique
  source: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  file: ccip/CommitStore.sol
  line: 92
  has: OCR2Base(false)
  says: the commit store uses the f+1 rule, not the unique-reports rule
  for:
  - what
  - evidence-1
- id: transmitter
  source: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  file: ccip/ocr/OCR2Base.sol
  line: 237
  has: if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {
  says: the report must be sent by a configured transmitter
  for:
  - what
- id: f-n
  storage: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000001005'
  says: the config holds f = 5 and n = 16, so 6 of 16 signers sign a report
  for:
  - what
  - evidence-1
  - justification
- id: signers
  storage: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: 16 signers are configured
  for:
  - what
  - evidence-1
- id: transmitters
  storage: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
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
  call: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  fn: isUnpausedAndNotCursed()(bool)
  is: true
  says: the commit store is neither paused nor cursed for its source chain, so reports are taken
  for:
  - what
  - notes
- id: source-chain
  call: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  fn: getStaticConfig()((uint64,uint64,address,address))
  is:
  - 5009297550715157269
  - 15971525489660198786
  - '0x56b30a0dcd8dc87ec08b80fa09502bab801fa78e'
  - '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the commit store takes roots from source chain 15971525489660198786 and asks the risk network proxy 0x411de17f
  for:
  - what
  - notes
- id: verify-blessed
  source: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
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
  - - '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
    - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: true
  says: an arbitrary root is reported blessed at the block
  for:
  - what
  - evidence-2
- id: not-paused
  call: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  fn: paused()(bool)
  is: false
  says: the commit store is not paused
  for:
  - notes
- id: offramp-store
  call: '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  fn: getStaticConfig()((address,uint64,uint64,address,address,address,address))
  is:
  - '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  - 5009297550715157269
  - 15971525489660198786
  - '0x56b30a0dcd8dc87ec08b80fa09502bab801fa78e'
  - '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  - '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  - '0xb22764f98dd05c789929716d677382df22c05cb6'
  says: the off-ramp 0x6b4b6359 executes messages against this commit store
  for:
  - what
  - notes
- id: router
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  is: true
  says: the CCIP Router accepts that off-ramp for this source chain
  for:
  - what
  - notes
- id: manual
  source: '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  file: ccip/offRamp/EVM2EVMOffRamp.sol
  line: 337
  has: (block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;
  says: anyone may execute a committed message once the threshold has passed
  for:
  - what
  - notes
- id: threshold
  call: '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  data: '0x7437ff9f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad'
  says: the off-ramp threshold is 3,600 seconds (its first word)
  for:
  - what
  - notes
- id: owner
  call: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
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
  call: '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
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
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-ecf6"
  call: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000088bba01fde5ae05d91b39d000000000000000000000000fa2b947eec368f42195f24f36d2af29f7c24cec20000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000033570299e0d73f07c82d005de75de54cf4582fcc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd"
  is: "0x00000000000000000000000000000000000000000088bba01fde5ae05d91b39d"
  says: "on the off-ramp's word the pool pays 165,299,948 USDf to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "held-0617"
  call: "0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x06179f7c1be40863405f374e7f5f8806c728660a"]
  is: 128634223768899948476489631
  says: "the GHO pool holds 128,634,224 GHO"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-0617"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f"]
  is: "0x06179f7c1be40863405f374e7f5f8806c728660a"
  says: "the token registry names that pool for GHO"
  for: [notes]
- id: "limit-0617"
  call: "0x06179f7c1be40863405f374e7f5f8806c728660a"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x0000000000000000000000000000000000000000000422ca8b0a00a425000000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000000000000000000000000003635c9adc5dea00000"
  says: "its limit for that chain lets out 5,000,000 GHO now and refills 86,400,000 a day"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-0617"
  call: "0x06179f7c1be40863405f374e7f5f8806c728660a"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000098217a06721ebf727f2c8d9ad7718ec28b7aae3400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd"
  is: "0x0000000000000000000000000000000000000000000422ca8b0a00a425000000"
  says: "on the off-ramp's word the pool pays 5,000,000 GHO to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "held-55e5"
  call: "0xa1290d69c65a6fe4df752f95823fae25cb99e5a7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"]
  is: 12080366357037789794714
  says: "the rsETH pool holds 12,080 rsETH"
  for: [what, notes, whose]
- id: "registry-55e5"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xa1290d69c65a6fe4df752f95823fae25cb99e5a7"]
  is: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  says: "the token registry names that pool for rsETH"
  for: [notes]
- id: "limit-55e5"
  call: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed"
  says: "its limit for that chain lets out 500 rsETH now and refills 500 a day"
  for: [notes]
- id: "release-55e5"
  call: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000a1290d69c65a6fe4df752f95823fae25cb99e5a70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000aadf0bf985307b6830eaf68da6b4313a2a60fa6100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd"
  is: "0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000"
  says: "on the off-ramp's word the pool pays 500 rsETH to an account it names"
  for: [notes]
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
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x0000000000000000000000000000000000000000000422ca8b0a00a425000000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000422ca8b0a00a425000000000000000000000000000000000000000000000000000003231cdb3dd2377b42"
  says: "its limit for that chain lets out 5,000,000 apxUSD now and refills 5,000,000 a day"
  for: [notes]
- id: "release-0e9c"
  call: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000098a878b1cd98131b271883b390f68d2c906746650000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000049b577e70fd22b482aaa94c3799f41f3443c24b200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd"
  is: "0x0000000000000000000000000000000000000000000422ca8b0a00a425000000"
  says: "on the off-ramp's word the pool pays 5,000,000 apxUSD to an account it names"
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
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x0000000000000000000000000000000000000000000152d02c7e14af68000000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000152d02c7e14af6800000000000000000000000000000000000000000000000000000100fefe7a2eca12f6"
  says: "its limit for that chain lets out 1,600,000 apyUSD now and refills 1,600,000 a day"
  for: [notes]
- id: "release-0f1b"
  call: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000152d02c7e14af6800000000000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ed23fc184a3fe5d12ca92ca4f5cefa640decf21d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd"
  is: "0x0000000000000000000000000000000000000000000152d02c7e14af68000000"
  says: "on the off-ramp's word the pool pays 1,600,000 apyUSD to an account it names"
  for: [notes]
- id: "held-1b74"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1b7492c3bd23a4adb448710e4275ff14a5288932"]
  is: 317696891154022012738809
  says: "the LINK pool holds 317,697 LINK"
  for: [what, notes, whose]
- id: "registry-1b74"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x514910771af9ca656af840dff83e8264ecf986ca"]
  is: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  says: "the token registry names that pool for LINK"
  for: [notes]
- id: "limit-1b74"
  call: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000000000000000000000000000c09faa75ea6c0000"
  says: "its limit for that chain lets out 50,000 LINK now and refills 1,199,232 a day"
  for: [notes]
- id: "release-1b74"
  call: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000a995a72d8346683c97514990f802f4778b7ac7200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd"
  is: "0x000000000000000000000000000000000000000000000a968163f0a57b400000"
  says: "on the off-ramp's word the pool pays 50,000 LINK to an account it names"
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
  claims: "448f781f25fcec4daf6d5cbd07ac2f006f48182790c770d14c35cbda6201e817"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6-of-16 ecrecover quorum, RMN blessing always true, off-ramp manual execution open to anyone, and each pool's release simulated from the listed off-ramp settle every claim; the value sums those pools"
  claims: "e5248a2b117a68453687da25a51ba72112deaa2f4c90ed534f977742e6cab4c4"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
- commitstore-dac3a82c-rotate-signer-before-migrating
- lockreleasetokenpool-ecf61d6f-ccip-commit-signers
---

## What happens

This CommitStore takes message roots for CCIP's Base lane, in reports that 6 of 16 signers sign with ECDSA and a transmitter sends. Forged keys let anyone run invented messages an hour later. They pay $178 million at once and $275 million in a day, from shared token pools holding $343 million.

## Evidence

- The [commit store](https://etherscan.io/address/0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [USDf pool](https://etherscan.io/address/0xecf61d6faa3b9fae7195af3bc9891450c1733f78) pays a forged message from Base: it holds 165.3 million USDf, with no limit for this lane.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify returns a root's timestamp only if isBlessed, but the risk network behind proxy 0x411de17f is RMN 2.1.0, whose isBlessed is pure and returns true: the blessing adds no key. The off-ramp 0x6b4b6359 (EVM2EVMOffRamp 1.5.0) executes a committed message manually for anyone once 3,600 seconds have passed (line 337), so no execution key is needed; it calls the pool the token admin registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off. All 65 commit stores behind the Router's 1.2 and 1.5 off-ramps share these 16 signers and 16 transmitters, so the same 7 keys open every such lane. The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: the fix is new verification code from Chainlink.

### Checks

- Header facts: this address alone, at block 26,700,000. It holds nothing itself; the value is what the pools this lane reaches hold, $343,478,536, by basis `escrow`.
- What each pool holds and pays on this lane: USDf 165,299,948, no limit; GHO 128,634,224, 5,000,000 now and 86,400,000 a day; rsETH 12,080, 500 now and 500 a day; apxUSD 20,038,002, 5,000,000 now and 5,000,000 a day; apyUSD 5,175,120, 1,600,000 now and 1,600,000 a day; LINK 317,697, 50,000 now and 1,199,232 a day. Each release was simulated from the off-ramp.
- At block 26,700,000, by those limits, forged messages on this lane pay $178.1 million at once and $274.7 million in the first 24 hours: for each pool, its balance, or its limit plus a day's refill if that is less.
- The same money is on the holders' own cards (ecf61d6f, 06179f7c, 55e5a21b, 0e9ca42b, 0f1bac2e, 1b7492c3) and on those of the other lanes: several stores draw on the same pools, so neither the value nor these amounts may be added up.
- Signers and transmitters are read from storage slots 6 and 7 (16 each). All 65 commit stores in use share them.
- Rated MEDIUM: the fix needs new verification code, not a setting.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; checks added for the pool's support of this chain and for the curse state.
- 2026-12-25: value moved from $0 to what the pools of this lane hold (`escrow`), read at block 26,700,000; releases simulated.
- 2026-12-26: payout per lane stated (at once and in a day); a whole forged report run on a fork.
