---
id: burnminttokenpool-229a1956-ccip-commit-signers
format: 2
title: The WMTX pool is shut, but its keys could open it to forged CCIP messages
status: confirmed
severity: MEDIUM
justification: Shut today, but it is the only CCIP pool that brings WMTX back here, so it's rated as if it were open.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  name: BurnMintTokenPool
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x229a1956929489870a31b01854a80ef9b0fd27c9#code
  proxy_of: null
  copies: 3
  family: '0x1f35ab53692286207ee79c22b10bf4e7ce21c73cbb4172113fef14f1bd492ab3'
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
action: "Give WMTX's mint right to a bridge that checks post-quantum signatures, not to this pool; 0xf4e55757 and 0x00e8c164 could open it."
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
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: both guards (no mint right, limit of 2 units) are shut, but the pool is the only one CCIP names, so condition 3 fails. Setters: two plain keys, each run, strangers refused."
  claims: "ab4927300f38d362097aa12b1368502bccd1fc8b57ad78d0f2b19cabbc66e72b"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The action now names giving the mint right to a PQ bridge; the admin 0xf4e55757 is a plain key (no code) and the grant passes from it, reverts from a stranger; other chains match the record."
  claims: "16f81fd64ccf0063819edc5033ee2e66c98cf1b2057ba17d74ee733e2065d461"
related:
- offramp-26d3681d-commit-signer-quorum
checks:
- id: give-right
  call: "0xdbb5cf12408a3ac17d668037ce289f9ea75439d7"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001111111111111111111111111111111111111111"
  from: "0xf4e55757cae99b8be73f345b7353c34f2c5dc161"
  is: "0x"
  says: "the token's admin may give the mint right to another contract"
  for: [action, notes]
- id: give-right-other
  call: "0xdbb5cf12408a3ac17d668037ce289f9ea75439d7"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001111111111111111111111111111111111111111"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: other-chains
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6a31d2ca3be444fb1f0c39dff51b3589ea855673/shared-infrastructure/other-chains.md
  says: "who owns the pools and tokens on the other chains, read once on 2027-01-02"
  for: [notes]
- id: token
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  fn: getToken()(address)
  is: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  says: the pool's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: symbol()(string)
  is: WMTX
  says: that token calls itself WMTX
  for:
  - what
  - notes
- id: no-mint-right
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  is: false
  says: the token doesn't let this pool mint
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: token-admin
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf4e55757cae99b8be73f345b7353c34f2c5dc161'
  is: true
  says: 0xf4e55757 administers the token
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: give-back
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000229a1956929489870a31b01854a80ef9b0fd27c9'
  from: '0xf4e55757cae99b8be73f345b7353c34f2c5dc161'
  is: 0x
  says: that account can give the right back in one call
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: give-back-stranger
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000229a1956929489870a31b01854a80ef9b0fd27c9'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a0'
  says: anyone else is refused
  for:
  - notes
- id: token-admin-plain
  code: '0xf4e55757cae99b8be73f345b7353c34f2c5dc161'
  is: empty
  says: that account is a plain key
  for:
  - action
  - notes
  - evidence-3
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  is: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  says: CCIP's registry names this pool for the token
  for:
  - what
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
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists this off-ramp for Base
  for:
  - what
  - notes
- id: refused
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  data: '0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000dbb5cf12408a3ac17d668037ce289f9ea75439d70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000007adf83556ce7141bab0efda46db40c5d5840ebe700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  reverts_with: '0x1a76572a'
  says: 'its call for one WMTX is refused: more than the limit'
  for:
  - what
  - evidence-1
  - notes
- id: limit-1134
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006b3465b7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  says: from chain 11344663589394136015 it lets in at most 0.000002 WMTX
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: limit-1597
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  data: '0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006b3465b7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  says: from chain 15971525489660198786 it lets in at most 0.000002 WMTX
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: limit-4949
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000044ae84d8e9a37444'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006b3465b7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  says: from chain 4949039107694359620 it lets in at most 0.000002 WMTX
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: limit-1246
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000001bab8fb6197c9e7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006b3465b7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  says: from chain 124615329519749607 it lets in at most 0.000002 WMTX
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: owner
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can raise the limits
  for:
  - admin
  - justification
  - notes
- id: limit-admin
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  fn: getRateLimitAdmin()(address)
  is: '0x00e8c164ad10dadb8ac4f584c98f4f5c61c4d290'
  says: this account can raise them too
  for:
  - notes
  - action
- id: raise
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  data: '0xcf7401f3000000000000000000000000000000000000000000000000dda641cfe44aff820000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000003b9aca000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000003b9aca00'
  from: '0x00e8c164ad10dadb8ac4f584c98f4f5c61c4d290'
  is: 0x
  says: one call by that account raises them
  for:
  - justification
  - action
  - notes
- id: raise-stranger
  call: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  data: '0xcf7401f3000000000000000000000000000000000000000000000000dda641cfe44aff820000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000003b9aca000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000003b9aca00'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x8e4a23d6'
  says: anyone else is refused
  for:
  - notes
- id: limit-admin-plain
  code: '0x00e8c164ad10dadb8ac4f584c98f4f5c61c4d290'
  is: empty
  says: that account is a plain key
  for:
  - notes
  - action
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

CCIP brings WMTX back to Ethereum through this pool. Six forged signer keys are enough to fake a message. Today the pool lets almost nothing in, and the token no longer lets it mint, so messages fail. Two plain keys together could open both.

## Evidence

- [This pool](https://etherscan.io/address/0x229a1956929489870a31b01854a80ef9b0fd27c9#readContract) lets in at most 0.000002 WMTX from each of its four chains, and [the token](https://etherscan.io/address/0xdbb5cf12408a3ac17d668037ce289f9ea75439d7#readContract) doesn't let it mint.
- [CCIP's off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) accepts messages on ECDSA signatures from 6 of 16 signers, which a quantum attacker can forge.
- [The token's administrator](https://etherscan.io/address/0xf4e55757cae99b8be73f345b7353c34f2c5dc161), a plain key, can give the minting right back in one call.

## Reviewer notes

### Mechanism

CCIP's registry names this pool for WMTX, so an off-ramp calls its releaseOrMint. The pool checks the chain, the caller and its limit, which is two of the token's smallest units; then the token would refuse the mint for want of its MINTER_ROLE. Both guards have to open before a forged message mints.

Who can fix it: WMTX's admin, 0xf4e55757, a plain key. It can move the mint right to a bridge with its own post-quantum check, by giving it to the new contract (give-right); this pool does not hold it today. Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on BNB Chain, Base, Arbitrum and Solana, can follow: CCIP's own accounts own the pools there (other-chains). So MEDIUM holds.

### Checks

- eth_getCode at block 26,740,000: 17,051 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x229a1956929489870a31b01854a80ef9b0fd27c9: verified, name BurnMintTokenPool
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated as if open (#5908; the census, 2026-12-30), because the third condition isn't shown: it is the only pool CCIP's registry names, so WMTX on Base, BNB Chain, Arbitrum and Solana can't come back through CCIP while it is shut. Whether another bridge takes it isn't read.
- Who can open it: the limit is raised by 0x00e8c164ad10dadb8ac4f584c98f4f5c61c4d290 (a plain key) or by Chainlink's timelock 0x44835bbb: two many-signer contracts propose, with three hours' delay, and a third skips it; the minting right is given by 0xf4e55757cae99b8be73f345b7353c34f2c5dc161, a plain key.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant bridge (#209), after the census asked for a card per closed bridge.
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
