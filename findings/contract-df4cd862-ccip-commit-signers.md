---
id: contract-df4cd862-ccip-commit-signers
format: 2
title: Forged CCIP signatures mint Solv BTC on Ethereum
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its admin can move the mint right to a safer bridge, once one exists."
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26738500
contract:
  address: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 42
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "Give the mint right to a bridge contract that checks post-quantum signatures, point the other chains at it, then revoke this one."
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Closed: the stale note is gone; fees (9 WETH transfers from the OnRamp, which onramp names) and takes-fees (owner withdraws, a stranger is refused) back whose=operator; the rest is unchanged."
  claims: "02fc2e71e55d3d66c750a112bc857e4d31e6bb5ee6bd4df627144f3f8c1626df"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin timelock 0xfd4b809a waits 259,200 s; Safe 0x0c2bc4d2 (3 of 5, plain keys) has proposer and executor roles there; give-right and take-right pass from the timelock, a stranger reverts."
  claims: "eca7b0b8526d04e7c24159adf255f6b40f7e34ab7b1a35b284d00576ea38e370"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
checks:
- id: admin-wait
  call: "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"
  fn: "getMinDelay()(uint256)"
  is: 259200
  says: "the admin 0xfd4b809a is a timelock that waits three days"
  for: [notes, action]
- id: admin-proposer
  call: "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"]
  is: true
  says: "the Safe 0x0c2bc4d2 proposes its orders"
  for: [notes, action]
- id: admin-executor
  call: "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"]
  is: true
  says: "and executes them"
  for: [notes, action]
- id: proposer-need
  call: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "Solv's account 0x0c2bc4d2 is a Safe that needs three signatures"
  for: [notes, action]
- id: proposer-owners
  call: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  fn: "getOwners()(address[])"
  is: ["0x6f8d3549eaa993755a99536566a4849b78517969", "0x9a8542e1ccdc64a83356528c9739593c14b4e1ab", "0x81a3cb4fcaf11d55bd098175399df09fb7970501", "0x69638e337cdf22d68caf227a0ee72b6ed1d89caa", "0x7a11e44842f4a371d35b78f928e7a0dbd775ab76"]
  says: "of its five owners"
  for: [notes, action]
- id: give-right
  call: "0x7a56e1c57c7475ccf742a1832b028f0456652f97"
  data: "0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e90440000000000000000000000001111111111111111111111111111111111111111"
  from: "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"
  is: "0x"
  says: "the token's admin may give the mint right to another contract"
  for: [justification, action, notes]
- id: take-right
  call: "0x7a56e1c57c7475ccf742a1832b028f0456652f97"
  data: "0xd547741f21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e9044000000000000000000000000df4cd86259bee33bf74e94c8207e9cd44cfd2e94"
  from: "0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497"
  is: "0x"
  says: "and may take it from this pool"
  for: [justification, action, notes]
- id: give-right-other
  call: "0x7a56e1c57c7475ccf742a1832b028f0456652f97"
  data: "0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e90440000000000000000000000001111111111111111111111111111111111111111"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: other-chains
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6a31d2ca3be444fb1f0c39dff51b3589ea855673/shared-infrastructure/other-chains.md
  says: "who owns the pools and tokens on the other chains, read once on 2027-01-02"
  for: [notes]
- id: fees
  logs: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x000000000000000000000000c3423f3fb30857d9c14717b119884b1b63d250b7', '0x000000000000000000000000df4cd86259bee33bf74e94c8207e9cd44cfd2e94']
  from: 26610183
  to: 26719954
  count: 9
  says: nine payments of about 0.003 WETH each from CCIP's OnRamp, the pool's share of the senders' fees
  for: [whose, notes]
- id: onramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: getOnRamp(uint64)(address)
  args: ['124615329519749607']
  is: '0xc3423f3fb30857d9c14717b119884b1b63d250b7'
  says: the router sends this pool's outgoing transfers through that OnRamp
  for: [whose, notes]
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args: ['0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94']
  is: 27215361055660950
  says: the pool holds 0.027 WETH, all of it from those payments
  for: [whose, notes]
- id: takes-fees
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  data: '0xc7230a600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x'
  says: the owner can withdraw the WETH with withdrawFeeTokens
  for: [whose, notes]
- id: takes-fees-stranger
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  from: '0x0000000000000000000000000000000000000001'
  data: '0xc7230a600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts: true
  says: another account can't
  for: [notes]
- id: router
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  data: '0x7437ff9f'
  is: '0x00000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000000c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d0000000000000000000000000000000000000000000000000000000000000000'
  says: the pool trusts the CCIP router at 0x80226fc0
  for:
  - what
  - evidence-1
  - notes
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '124615329519749607'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists off-ramp 0x26d3681d for one of the source chains of this pool
  for:
  - what
  - evidence-1
  - notes
- id: recover
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 318
  has: address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: that off-ramp recovers each commit signature with ECDSA
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: quorum
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 288
  has: if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();
  says: a report carries exactly F+1 signatures; the next read gives F = 5
  for:
  - what
  - evidence-1
  - notes
- id: membership
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 321
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: each recovered signer must hold the Signer role
  for:
  - what
  - evidence-1
  - notes
- id: transmitter
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 275
  has: transmitter.role == Role.Transmitter
  says: only a configured transmitter may send a report
  for:
  - what
  - evidence-1
  - notes
- id: config
  call: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  data: '0xc673e5840000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008c8167acfa0dc624e88054f5f4f92853ff0300cb000000000000000000000000d33e2ea7f20e734617db6261105fb392dfe5e3ef0000000000000000000000008c027d245d800f9887adb0a0bf23fb0816fc3d83000000000000000000000000376038c76d067eae5cefa1042dd7fd382f9ebc61000000000000000000000000d7956c40e387ea45a0b28df568353436e869b4a7000000000000000000000000c3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b0000000000000000000000000fab8d0907d1349bb9e21af4c42bdfb52ca03ce00000000000000000000000002d2251fac6871df405450337e327683822bafc5200000000000000000000000021e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf0000000000000000000000007502128af7a58e9906696ea6b60434f75d0026e00000000000000000000000000de127a00242d8b7b477df58656ffbb12783546800000000000000000000000064ef6a50875b1d9824e8e51ec1cad93c559e8e260000000000000000000000001e78d24845a94dd27cc2c746fc920a3958eca29f0000000000000000000000006ec3b0c8604043f78f8fc425a5ca47fcf4b3404d000000000000000000000000a761c71063cbdd6bce3d83b6da19bbac10aa23f7000000000000000000000000c4940a913488e924820a66dabcd0cf33830b8c1d0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ccad6836e9e3c05f737573c4a4ca8b311a684df2000000000000000000000000be004180112433deb2f9ccb3ed17920bd13ca2ba000000000000000000000000802d353c5d8b1865f73f6669e48e7c4b752853eb000000000000000000000000ceeb4c3b08a10b4ee3dbb83996c14454d425e37f00000000000000000000000019d5d543878ce0163874faf3b5a8f8aa12bea03e00000000000000000000000069a0720c66a1f9c8893b9982ba1578ddf6137546000000000000000000000000564a5b77edc6e66b32f108b9b8df63a4e6b7ab440000000000000000000000006b0f53dadc2ce610b963788f8014ffed1b818fb4000000000000000000000000796dbe6593e339d76ad5d59ad5845951560718490000000000000000000000006d955d32713abaa10c34f27d9f5608bb737119840000000000000000000000000ee05ab47c2d68dbc821d205d876955b2289d9fb0000000000000000000000007ca4321170ede03dacf21cd2d57945226c93839a0000000000000000000000002ed0c5eedc30985feecbaa446fbc80e34742d217000000000000000000000000b0a0a0d9f00813c5e1ccd5f677263c0bc156093f00000000000000000000000066ed924143d3a20382cd70bf73813070fffe7d8c0000000000000000000000001374fe931e49b15e397a15244eb2d3dc86219bd1'
  says: 'the commit plugin: F = 5, 16 signers, 16 accounts that may send reports'
  for:
  - what
  - evidence-1
  - notes
- id: token
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  fn: getToken()(address)
  is: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  says: the token of the pool is 0x7a56e1c5
  for:
  - what
  - notes
- id: name
  call: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  fn: name()(string)
  is: Solv BTC
  says: that token calls itself Solv BTC
  for:
  - what
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  is: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  says: the CCIP token registry names this pool for the token
  for:
  - what
  - evidence-1
  - notes
- id: limit
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  data: '0x2422ac4500000000000000000000000000000000000000000000000001bab8fb6197c9e70000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000006f05b59d3b20000000000000000000000000000000000000000000000000000000000006b341ed7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000006f05b59d3b200000000000000000000000000000000000000000000000000000000150d9925c7b400000000000000000000000000000000000000000813f3978f89409844000000000000000000000000000000000000000000000000000000000000006b341ed7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000813f3978f894098440000000000000000000000000000000000000000000000000018825170d2fa254c2800'
  says: its limit for Solana lets in 2,500,000,000 SolvBTC now and refills 10,000,000,000 a day
  for:
  - what
  - evidence-2
  - notes
- id: pays
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000001bab8fb6197c9e7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000813f3978f894098440000000000000000000000000000007a56e1c57c7475ccf742a1832b028f0456652f970000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000201755dd593173215986aa7da5bf9caa33f38ac3c76115b9d6341ba35a8e2aae2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x00000000000000000000000000000000000000000813f3978f89409844000000'
  says: on the word of the off-ramp the pool mints 2,500,000,000 SolvBTC to an account it names
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
- id: stranger
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000001bab8fb6197c9e7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000813f3978f894098440000000000000000000000000000007a56e1c57c7475ccf742a1832b028f0456652f970000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000201755dd593173215986aa7da5bf9caa33f38ac3c76115b9d6341ba35a8e2aae2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x728fe07b0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call from any other account is refused
  for:
  - notes
- id: supply
  call: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  fn: totalSupply()(uint256)
  is: 2367671038871498743105
  says: 2,368 SolvBTC exist on Ethereum
  for:
  - what
  - notes
- id: owner
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner of the pool is 0x44835bbb
  for:
  - evidence-3
  - action
  - justification
  - notes
- id: setrouter
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  data: '0xae39a257000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: 0x
  says: called by the owner, a change of router succeeds
  for:
  - evidence-3
  - action
  - justification
  - notes
- id: setrouter-stranger
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  data: '0xae39a257000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same router change from another account is refused
  for:
  - evidence-3
  - notes
- id: setlimit
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  data: '0xdcbd41bc0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001bab8fb6197c9e70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: 0x
  says: called by the owner, a change of rate limits succeeds
  for:
  - notes
- id: setlimit-stranger
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  data: '0xdcbd41bc0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001bab8fb6197c9e70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same rate limit change from another account is refused
  for:
  - notes
- id: limitadmin
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  fn: getDynamicConfig()(address,address,address)
  is:
  - '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  - '0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d'
  - '0x0000000000000000000000000000000000000000'
  says: 'the pool settings: its router, then two accounts that may change limits or fees'
  for:
  - notes
- id: version
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  fn: typeAndVersion()(string)
  is: BurnMintTokenPool 2.0.0
  says: the contract calls itself BurnMintTokenPool 2.0.0
  for:
  - name
  - notes
- id: router-owner
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the same contract owns CCIP's router
  for:
  - evidence-3
  - notes
- id: tl-delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the timelock holds every change for three hours
  for:
  - notes
  - action
- id: tl-admin-self
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: true
  says: the timelock holds its own admin role
  for:
  - notes
- id: tl-proposer-a
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xe53289f32c8e690b7173aa33affe9b6b0cb0012f'
  is: true
  says: 0xe53289f3 holds the timelock's proposer role
  for:
  - notes
  - action
- id: tl-proposer-b
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  is: true
  says: 0xd9757aa5 holds the timelock's proposer role
  for:
  - notes
  - action
- id: tl-proposer-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  is: 2
  says: the timelock has exactly two proposers
  for:
  - notes
- id: tl-executor
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb'
  is: true
  says: the call proxy 0xf3e54a1f holds the executor role
  for:
  - notes
  - action
- id: tl-executor-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  is: 1
  says: the timelock has exactly one executor
  for:
  - notes
- id: tl-executor-target
  bytecode: '0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb'
  has: 44835bbba9d40deda9b64858095ecfb2693c9449
  says: the executor's code names the timelock as the target it forwards to
  for:
  - notes
  - action
- id: tl-bypasser
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  - '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  is: true
  says: 0x117ec8ad holds the timelock's bypasser role
  for:
  - notes
  - action
- id: tl-bypasser-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  is: 1
  says: the timelock has exactly one bypasser
  for:
  - notes
---

## What happens

This pool mints Solv BTC on Ethereum when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. One message mints up to 2,500,000,000, far more than the 2,368 that exist.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- One message mints its receiver up to 2,500,000,000 [SolvBTC](https://etherscan.io/token/0x7a56e1c57c7475ccf742a1832b028f0456652f97): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449), a contract that also owns CCIP's router, can point the pool at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the transactions of the sender are public, so their public keys are too. The mint was simulated from that off-ramp for 2,500,000,000 SolvBTC; from another account the same call reverts.

Who can fix it: SolvBTC's admin, the contract 0xfd4b809a, Solv's timelock with a three-day delay, for which the Safe 0x0c2bc4d2 acts on three of five signatures (admin-wait to proposer-owners). It can move the mint right to a bridge with its own post-quantum check, by giving it to the new contract (give-right) and then taking it from this pool (take-right). Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on the 16 EVM chains read and Solana, can follow: CCIP's own accounts own the pools there, and Solv's Safe owns the token on 14 of those chains (other-chains). The pool's owner, CCIP's timelock 0x44835bbb, is a second party that can act. So MEDIUM holds.

### Checks

- eth_getCode at block 26,738,500: 23,311 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify and Etherscan (a Similar Match only) for 0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94: not verified; Etherscan shows only a Similar Match of 0x0be60d79fd5108bbe800ab529ed9f0270117b4b0, a lead
- value at block 26,738,500: 0.00 ETH + 1 priced token = $42
- Inbound limits by source chain (now, a day): 0.025, 0.1; 0.25, 1; 2.5, 9.99994; 2.5, 10; 2,500,000,000, 10,000,000,000; 1, 4; 0.025, 0.1; 2.5, 9.99994; 0.25, 1; 2.5, 9.99994; 0.25, 1; 0.025, 0.1. Supply: 2,368 SolvBTC.
- Who sets the limits: the owner and the account 0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d.
- SolvBTC has no approved price, and the pool mints it and holds none. The $42 is 0.027 WETH of fees: CCIP's OnRamp passes the pool a share of what each sender pays. Only the owner can withdraw it, so it is the operator's.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: judgment and checks written (#209), from a count of the contracts that minted a token here on another chain's message.
- 2026-12-30: the owner's timelock, its proposers and its delay are read (#6579).
- 2026-12-30: whose corrected from users to operator, and the note on the pool's holdings (#6579): the WETH is the pool's share of the fees.
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
- 2027-01-02: checks say what the account is that can make the move (#7479).
