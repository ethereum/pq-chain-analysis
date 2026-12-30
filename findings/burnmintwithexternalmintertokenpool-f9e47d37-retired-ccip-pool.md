---
id: burnmintwithexternalmintertokenpool-f9e47d37-retired-ccip-pool
format: 2
title: CCIP no longer uses this USD1 pool, which forged signatures would open
status: confirmed
severity: LOW
justification: 'Shut: CCIP''s registry names another pool. Only the token''s administrator there can name this one again.'
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0xf9e47d3720d5142930444ae6773c7f6d05696228'
  name: BurnMintWithExternalMinterTokenPool
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xf9e47d3720d5142930444ae6773c7f6d05696228#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x0d190b74308669e8f4fe7dbce3466169b285289d'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Never name this pool in CCIP's registry again, and take away any right it has to mint USD1.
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
  note: "tools/verify_card.py, another model, from --prepare: LOW holds on all three: the registry shuts it (`would-pay` shows it would mint), only its admin can rename (run; stranger refused), and the 2 chains it lists are served by the pool in use."
  claims: "537f6f2b66073e67b76d8a78fdc493d25bc6098ace9e1229bf37efd11be36d5b"
related:
- hybridwithexternalmintertokenpool-36a72ed0-ccip-commit-signers
checks:
- id: token
  call: '0xf9e47d3720d5142930444ae6773c7f6d05696228'
  fn: getToken()(address)
  is: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  says: the pool's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: symbol()(string)
  is: USD1
  says: that token calls itself USD1
  for:
  - what
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  is: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  says: CCIP's token registry names another pool for it, 0x36a72ed0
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
- id: would-pay
  call: '0xf9e47d3720d5142930444ae6773c7f6d05696228'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000008d0d000ee44948fc98c9b98a4fa4921476f08b0d0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ce3f7378ae409e1ce0dd6ffa70ab683326b73f0400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: if an off-ramp called this pool it would still mint, so the registry is all that shuts it
  for:
  - what
  - evidence-2
  - notes
- id: chains-in-use
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  fn: getSupportedChains()(uint64[])
  is:
  - 11344663589394136015
  - 17912061998839310979
  - 4741433654826277614
  - 4829375610284793157
  - 8481857512324358265
  - 1556008542357238666
  - 18164309074156128038
  - 124615329519749607
  - 3016212468291539606
  - 7281642695469137430
  - 18240105181246962294
  - 7222032299962346917
  - 2308837218439511688
  says: the pool in use serves 13 chains
  for:
  - notes
  - justification
  - evidence-3
- id: chains-here
  call: '0xf9e47d3720d5142930444ae6773c7f6d05696228'
  fn: getSupportedChains()(uint64[])
  is:
  - 11344663589394136015
  - 17912061998839310979
  says: this pool still lists 2
  for:
  - notes
  - justification
  - evidence-3
- id: registry-admin
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getTokenConfig(address)(address,address,address)
  args:
  - '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  is:
  - '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  - '0x0000000000000000000000000000000000000000'
  - '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  says: the token's administrator in the registry comes first
  for:
  - justification
  - action
  - notes
- id: rename
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  data: '0x4e847fc70000000000000000000000008d0d000ee44948fc98c9b98a4fa4921476f08b0d000000000000000000000000f9e47d3720d5142930444ae6773c7f6d05696228'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: 0x
  says: that administrator can name this pool again
  for:
  - justification
  - action
  - notes
- id: rename-stranger
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  data: '0x4e847fc70000000000000000000000008d0d000ee44948fc98c9b98a4fa4921476f08b0d000000000000000000000000f9e47d3720d5142930444ae6773c7f6d05696228'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0xed5d85b5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000008d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  says: anyone else is refused
  for:
  - justification
  - notes
- id: owner
  call: '0xf9e47d3720d5142930444ae6773c7f6d05696228'
  fn: owner()(address)
  is: '0x0d190b74308669e8f4fe7dbce3466169b285289d'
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
---

## What happens

This pool minted USD1 when CCIP delivered a message, and six forged signer keys are enough to fake one. CCIP now sends USD1 through another pool, so no message reaches this one. The token's administrator could name it again.

## Evidence

- [CCIP's registry](https://etherscan.io/address/0xb22764f98dd05c789929716d677382df22c05cb6#readContract) names [another pool](https://etherscan.io/address/0x36a72ed0096b414521c45e3ddc9ed657d1d9c141) for USD1, and [an off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) pays only through the pool it names.
- [The off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) accepts messages on ECDSA signatures from 6 of 16 signers, which a quantum attacker can forge.
- [The pool in use](https://etherscan.io/address/0x36a72ed0096b414521c45e3ddc9ed657d1d9c141) serves every chain that this one served.

## Reviewer notes

### Mechanism

The off-ramp turns a message into a call of releaseOrMint on the pool that the registry names for the token. This pool isn't named any more, and it would still mint if an off-ramp called it, so the registry alone shuts it. None of the oldest off-ramps, which keep a list of their own, names it. To open it again, the registry must name it.

### Checks

- eth_getCode at block 26,740,000: 18,424 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x0d190b74308669e8f4fe7dbce3466169b285289d
- Sourcify for 0xf9e47d3720d5142930444ae6773c7f6d05696228: verified, name BurnMintWithExternalMinterTokenPool
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated LOW by the closed-path rule (#5908; the census, 2026-12-30): the registry shuts it, only the token's administrator can name it again, and the pool in use serves its chains, so nobody is stranded.
- Who can name it again: Chainlink's timelock 0x44835bbb: two many-signer contracts propose, with three hours' delay, and a third skips it.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant pool (#209), after the census asked for a card per closed bridge.
