---
id: burnminttokenpool-d8f734c9-retired-ccip-pool
format: 2
title: An old SolvBTC pool is shut, but could mint on forged messages if reopened
status: confirmed
severity: MEDIUM
justification: Shut today, but its users on 4 chains have no pool in its place, so it's rated as if it were open.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  name: BurnMintTokenPool
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xd8f734c938200ba294d0de5b555e8ff77d66c351#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Never give this pool the right to mint SolvBTC again, and serve the chains left behind from the pool in use.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: the token's mint right is withheld and four old off-ramps are refused, but four chains have no pool in its place (condition 3). Setter: the token admin contract 0xfd4b809a."
  claims: "1de776e8ce38da7d0b25d9071bde401d7e85a698a34a8ecf8d27ceaf61ac5bc6"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Timelock 0xfd4b809a waits 259,200 s; Safe 0x0c2bc4d2 (3 of 5) holds proposer and executor (ok); give-right passes, a stranger reverts; notes name the move; nothing else changed."
  claims: "c36b1fdb47c88197120954dadb25c56b6a614d4536fcb478398adbd2ceda6361"
related:
- commitstore-9b2eed6a-ocr-don-ecdsa-signers
- contract-df4cd862-ccip-commit-signers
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
  for: [notes]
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
- id: token
  call: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  fn: getToken()(address)
  is: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  says: the pool's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  fn: symbol()(string)
  is: SolvBTC
  says: that token calls itself SolvBTC
  for:
  - what
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  is: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  says: CCIP's token registry names another pool for it, 0xdf4cd862
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: asks-registry
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/offRamp/OffRamp.sol
  line: 671
  has: address localPoolAddress = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);
  says: an off-ramp pays through the pool that the registry names, and no other
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: recover
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 318
  has: address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: that off-ramp recovers each commit signature with ECDSA
  for:
  - what
  - evidence-2
  - notes
- id: quorum
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 288
  has: if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();
  says: a report carries exactly F+1 signatures; the next read gives F = 5
  for:
  - what
  - evidence-2
  - notes
- id: config
  call: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  data: '0xc673e5840000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008c8167acfa0dc624e88054f5f4f92853ff0300cb000000000000000000000000d33e2ea7f20e734617db6261105fb392dfe5e3ef0000000000000000000000008c027d245d800f9887adb0a0bf23fb0816fc3d83000000000000000000000000376038c76d067eae5cefa1042dd7fd382f9ebc61000000000000000000000000d7956c40e387ea45a0b28df568353436e869b4a7000000000000000000000000c3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b0000000000000000000000000fab8d0907d1349bb9e21af4c42bdfb52ca03ce00000000000000000000000002d2251fac6871df405450337e327683822bafc5200000000000000000000000021e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf0000000000000000000000007502128af7a58e9906696ea6b60434f75d0026e00000000000000000000000000de127a00242d8b7b477df58656ffbb12783546800000000000000000000000064ef6a50875b1d9824e8e51ec1cad93c559e8e260000000000000000000000001e78d24845a94dd27cc2c746fc920a3958eca29f0000000000000000000000006ec3b0c8604043f78f8fc425a5ca47fcf4b3404d000000000000000000000000a761c71063cbdd6bce3d83b6da19bbac10aa23f7000000000000000000000000c4940a913488e924820a66dabcd0cf33830b8c1d0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ccad6836e9e3c05f737573c4a4ca8b311a684df2000000000000000000000000be004180112433deb2f9ccb3ed17920bd13ca2ba000000000000000000000000802d353c5d8b1865f73f6669e48e7c4b752853eb000000000000000000000000ceeb4c3b08a10b4ee3dbb83996c14454d425e37f00000000000000000000000019d5d543878ce0163874faf3b5a8f8aa12bea03e00000000000000000000000069a0720c66a1f9c8893b9982ba1578ddf6137546000000000000000000000000564a5b77edc6e66b32f108b9b8df63a4e6b7ab440000000000000000000000006b0f53dadc2ce610b963788f8014ffed1b818fb4000000000000000000000000796dbe6593e339d76ad5d59ad5845951560718490000000000000000000000006d955d32713abaa10c34f27d9f5608bb737119840000000000000000000000000ee05ab47c2d68dbc821d205d876955b2289d9fb0000000000000000000000007ca4321170ede03dacf21cd2d57945226c93839a0000000000000000000000002ed0c5eedc30985feecbaa446fbc80e34742d217000000000000000000000000b0a0a0d9f00813c5e1ccd5f677263c0bc156093f00000000000000000000000066ed924143d3a20382cd70bf73813070fffe7d8c0000000000000000000000001374fe931e49b15e397a15244eb2d3dc86219bd1'
  says: 'the commit plugin: F = 5, 16 signers, 16 accounts that may send reports'
  for:
  - what
  - evidence-2
  - notes
- id: old-ramp-1
  call: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  data: '0x8627fad600000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000044ae84d8e9a3744400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xefc4a18af59398ff23bfe7325f2401ad44286f4d'
  reverts_with: '0xe2517d3f'
  says: 'an off-ramp of the oldest kind, 0xefc4a18a, keeps a pool list of its own and still names this pool: its call is refused'
  for:
  - what
  - justification
  - notes
- id: old-ramp-2
  call: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  data: '0x8627fad600000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000594862ae1802b3d500000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x569940e02d4425eac61a7601632ec00d69f75c17'
  reverts_with: '0xe2517d3f'
  says: 'an off-ramp of the oldest kind, 0x569940e0, keeps a pool list of its own and still names this pool: its call is refused'
  for:
  - what
  - justification
  - notes
- id: old-ramp-3
  call: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  data: '0x8627fad600000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7afe7088aff57173565f4b034167643aa8b9171c'
  reverts_with: '0xe2517d3f'
  says: 'an off-ramp of the oldest kind, 0x7afe7088, keeps a pool list of its own and still names this pool: its call is refused'
  for:
  - what
  - justification
  - notes
- id: old-ramp-4
  call: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  data: '0x8627fad600000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  reverts_with: '0xe2517d3f'
  says: 'an off-ramp of the oldest kind, 0xdf85c838, keeps a pool list of its own and still names this pool: its call is refused'
  for:
  - what
  - justification
  - notes
- id: refused
  call: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000007a56e1c57c7475ccf742a1832b028f0456652f9700000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  reverts: true
  says: a call by an off-ramp of today is refused as well
  for:
  - what
  - notes
- id: chains-in-use
  call: '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  fn: getSupportedChains()(uint64[])
  is:
  - 1294465214383781161
  - 15971525489660198786
  - 6433500567565415381
  - 11344663589394136015
  - 124615329519749607
  - 3461204551265785888
  - 11964252391146578476
  - 4949039107694359620
  - 12505351618335765396
  - 9027416829622342829
  - 3849287863852499584
  - 8481857512324358265
  says: the pool in use serves 12 chains
  for:
  - notes
  - justification
  - evidence-3
- id: chains-here
  call: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  fn: getSupportedChains()(uint64[])
  is:
  - 11344663589394136015
  - 4949039107694359620
  - 6433500567565415381
  - 15971525489660198786
  - 4627098889531055414
  - 1673871237479749969
  - 1562403441176082196
  - 12505351618335765396
  - 9027416829622342829
  - 3849287863852499584
  - 4051577828743386545
  says: this pool still lists 11
  for:
  - notes
  - justification
  - evidence-3
- id: registry-admin
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getTokenConfig(address)(address,address,address)
  args:
  - '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  is:
  - '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  - '0x0000000000000000000000000000000000000000'
  - '0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'
  says: the token's administrator in the registry comes first
  for:
  - justification
  - action
  - notes
- id: rename
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  data: '0x4e847fc70000000000000000000000007a56e1c57c7475ccf742a1832b028f0456652f97000000000000000000000000d8f734c938200ba294d0de5b555e8ff77d66c351'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  reverts: true
  says: even that administrator is refused today
  for:
  - notes
- id: rename-stranger
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  data: '0x4e847fc70000000000000000000000007a56e1c57c7475ccf742a1832b028f0456652f97000000000000000000000000d8f734c938200ba294d0de5b555e8ff77d66c351'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0xed5d85b5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000007a56e1c57c7475ccf742a1832b028f0456652f97'
  says: anyone else is refused
  for:
  - justification
  - notes
- id: owner
  call: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner
  for:
  - notes
  - admin
- id: tl-delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the timelock holds every change for three hours
  for:
  - notes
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
- id: tl-bypasser-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  is: 1
  says: the timelock has exactly one bypasser
  for:
  - notes
- id: old-ramp-list
  call: '0xefc4a18af59398ff23bfe7325f2401ad44286f4d'
  fn: getPoolByDestToken(address)(address)
  args:
  - '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  is: '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  says: CCIP's old off-ramp 0xefc4a18a keeps a pool list of its own, which names this pool
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: old-ramp-listed
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '4949039107694359620'
  - '0xefc4a18af59398ff23bfe7325f2401ad44286f4d'
  is: true
  says: CCIP's router still lists that off-ramp
  for:
  - what
  - evidence-1
  - notes
- id: ecrecover
  source: '0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 253
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each commit report signature is recovered with ecrecover
  for:
  - what
  - evidence-2
  - notes
- id: no-mint-right
  call: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e9044'
  - '0xd8f734c938200ba294d0de5b555e8ff77d66c351'
  is: false
  says: the token doesn't let this pool mint
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: token-admin
  call: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497'
  is: true
  says: 0xfd4b809a administers the token
  for:
  - justification
  - action
  - notes
- id: give-back
  call: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  data: '0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e9044000000000000000000000000d8f734c938200ba294d0de5b555e8ff77d66c351'
  from: '0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497'
  is: 0x
  says: it can give the minting right back
  for:
  - justification
  - action
  - notes
- id: give-back-stranger
  call: '0x7a56e1c57c7475ccf742a1832b028f0456652f97'
  data: '0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e9044000000000000000000000000d8f734c938200ba294d0de5b555e8ff77d66c351'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0xe2517d3f'
  says: anyone else is refused
  for:
  - notes
---

## What happens

This pool minted SolvBTC when CCIP delivered a message, and six forged signer keys are enough to fake one. CCIP moved to another pool. Four old off-ramps still call this one, but the token no longer lets it mint. Four chains it served aren't served by the new pool.

## Evidence

- [The token](https://etherscan.io/address/0x7a56e1c57c7475ccf742a1832b028f0456652f97#readContract) doesn't let this pool mint, so the calls of four old [off-ramps](https://etherscan.io/address/0xefc4a18af59398ff23bfe7325f2401ad44286f4d) that still name it are refused; newer ones use [another pool](https://etherscan.io/address/0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94).
- [The off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) accepts messages on ECDSA signatures from 6 of 16 signers, which a quantum attacker can forge.
- [The pool in use](https://etherscan.io/address/0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94) serves 12 chains; 4 that this one served are not among them.

## Reviewer notes

### Mechanism

Newer off-ramps call the pool that CCIP's registry names, which is another one. Those of version 1.2.0 call the pool that a list of their own names, and four still name this one. Their messages count once a commit store holds the root, on six ECDSA signatures; the card commitstore-9b2eed6a-ocr-don-ecdsa-signers tells how. The mint then fails at the token, for want of its minting role. To open it again, the token's administrator only has to give that role back.

Who can fix it: SolvBTC's admin, the contract 0xfd4b809a, Solv's timelock with a three-day delay, for which the Safe 0x0c2bc4d2 acts on three of five signatures (admin-wait to proposer-owners). It can move the mint right to a bridge with its own post-quantum check, by giving it to the new contract (give-right); this pool does not hold it today. Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on the 16 EVM chains read and Solana, can follow: CCIP's own accounts own the pools there, and Solv's Safe owns the token on 14 of those chains (other-chains). So MEDIUM holds.

### Checks

- eth_getCode at block 26,740,000: 11,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xd8f734c938200ba294d0de5b555e8ff77d66c351: verified, name BurnMintTokenPool
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated as if open (#5908; the census, 2026-12-30), because the third condition isn't shown: selectors 1562403441176082196, 1673871237479749969, 4051577828743386545, 4627098889531055414 have no pool in its place here.
- Who can open it: the token's administrator, the contract 0xfd4b809a, by giving the minting right back (simulated); Solv's Safe 0x0c2bc4d2 acts for that contract (admin-proposer).
- SolvBTC left on those chains, read once on their public nodes on 2026-12-30: 0.12 on Linea, 0.12 on Sonic, less than 0.01 on Polygon and zkSync Era.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant pool (#209), after the census asked for a card per closed bridge.
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
- 2027-01-02: checks say what the account is that can make the move (#7479).
