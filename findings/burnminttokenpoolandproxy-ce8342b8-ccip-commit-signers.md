---
id: burnminttokenpoolandproxy-ce8342b8-ccip-commit-signers
format: 2
title: Forged CCIP signatures mint a dollar token on Ethereum
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its admin can move the mint right to a safer bridge, once one exists."
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26738500
contract:
  address: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  name: BurnMintTokenPoolAndProxy
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xce8342b8efd4d804b97df92bc6bb930099098fde#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  whose: users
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
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint's off-ramp gate, the off-ramp's F+1 ECDSA commit check and signer set, the limit, the run from the off-ramp that mints 200,000 and is refused from another account, and the owner's router setter all re-read; MEDIUM by the setting with nothing to switch to"
  claims: "88dcbe394d2253484263edfc4d66d43e237a337eb86a804ded0b9e2382e55d67"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint's off-ramp gate, the off-ramp's F+1 ECDSA commit check, the limit and the run from the off-ramp, and now the owner's timelock (three-hour delay, two proposers, one executor that forwards to it, one bypasser) all re-read; the owner is one team acting by one setting, MEDIUM by the setting with nothing to switch to"
  claims: "a25c053b8a78eb6dd8dd6b0536f8d8790d96cfaafdd655867ef82bc776863611"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 54 source check added; getPreviousPool (existing check) is 0xeae89e53; it may mint on the token, the pool may not; a stub run mints 200,000 USD+ (1 unit short: rebasing rounding)."
  claims: "93120b77f7649ec2c48d55b31028829ccb9199f5a21991f47d1b7b27435da7ce"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: USD+ admin 0x06b09f60 has no code and 1,217 transactions (admin-key, admin-sent ok); give-right, take-right pass, a stranger reverts; remote token owners named a gap; nothing else changed."
  claims: "7e1e10a2909f87477bc2eadcb40905d3f99aa116b7f27ff0f51aad1167654060"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
checks:
- id: admin-key
  code: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  is: empty
  says: "the admin 0x06b09f60 has no code: a plain key"
  for: [notes, action]
- id: admin-sent
  nonce: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  min: 1217
  says: "it has sent 1,217 transactions, so it is in use"
  for: [notes, action]
- id: give-right
  call: "0x98c6616f1cc0d3e938a16200830dd55663dd7dd3"
  data: "0x6113f83a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000e8d4a51000"
  from: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  is: "0x"
  says: "that key may give another contract a mint limit for USD+"
  for: [justification, action, notes]
- id: take-right
  call: "0x98c6616f1cc0d3e938a16200830dd55663dd7dd3"
  data: "0x6113f83a000000000000000000000000eae89e53b8317cab04165f5323285252d5669b7300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  is: "0x"
  says: "and may set the older pool's limit to zero"
  for: [justification, action, notes]
- id: take-right-other
  call: "0x98c6616f1cc0d3e938a16200830dd55663dd7dd3"
  data: "0x6113f83a000000000000000000000000eae89e53b8317cab04165f5323285252d5669b7300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: other-chains
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6a31d2ca3be444fb1f0c39dff51b3589ea855673/shared-infrastructure/other-chains.md
  says: "who owns the pools and tokens on the other chains, read once on 2027-01-02"
  for: [notes]
- id: "payout"
  source: "0xce8342b8efd4d804b97df92bc6bb930099098fde"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAndProxy.sol"
  line: 54
  has: "_releaseOrMintLegacy(releaseOrMintIn);"
  says: "a delivered message is passed on to the older pool, with the receiver and amount it names"
  for: [what, evidence-2, justification, whose, notes]
- id: "older-pays"
  source: "0xeae89e53b8317cab04165f5323285252d5669b73"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 44
  has: "IBurnMintERC20(address(i_token)).mint(receiver, amount);"
  says: "the older pool mints the tokens to the receiver"
  for: [what, evidence-2, justification, notes]
- id: "older-may-mint"
  call: "0x98c6616f1cc0d3e938a16200830dd55663dd7dd3"
  data: "0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xeae89e53b8317cab04165f5323285252d5669b73"
  is: "0x"
  says: "the token lets the older pool mint"
  for: [what, evidence-2, justification, notes]
- id: "pool-may-not-mint"
  call: "0x98c6616f1cc0d3e938a16200830dd55663dd7dd3"
  data: "0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xce8342b8efd4d804b97df92bc6bb930099098fde"
  reverts: true
  says: "and refuses this pool itself, so the mint has to go through the older one"
  for: [notes]
- id: router
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  fn: getRouter()(address)
  is: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  says: the pool trusts the CCIP router at 0x80226fc0
  for:
  - what
  - evidence-1
  - notes
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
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
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  fn: getToken()(address)
  is: '0x98c6616f1cc0d3e938a16200830dd55663dd7dd3'
  says: the token of the pool is 0x98c6616f
  for:
  - what
  - whose
  - notes
- id: name
  call: '0x98c6616f1cc0d3e938a16200830dd55663dd7dd3'
  fn: name()(string)
  is: USD+
  says: that token calls itself USD+
  for:
  - what
  - whose
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x98c6616f1cc0d3e938a16200830dd55663dd7dd3'
  is: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  says: the CCIP token registry names this pool for the token
  for:
  - what
  - evidence-1
  - notes
- id: limit
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  data: '0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82'
  is: '0x0000000000000000000000000000000000000000000000000000002e90edd000000000000000000000000000000000000000000000000000000000006b341ed700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000002e90edd0000000000000000000000000000000000000000000000000000000000003473bc0'
  says: its limit for Base lets in 200,000 USD+ now and refills 4,752,000 a day
  for:
  - what
  - evidence-2
  - notes
- id: pays
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  data: '0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000002e90edd00000000000000000000000000098c6616f1cc0d3e938a16200830dd55663dd7dd30000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001e88d63b8805c36f96c530c37bde113361ac6cc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x0000000000000000000000000000000000000000000000000000002e90edd000'
  says: on the word of the off-ramp the pool mints 200,000 USD+ to an account it names
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
  - notes
- id: stranger
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  data: '0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000002e90edd00000000000000000000000000098c6616f1cc0d3e938a16200830dd55663dd7dd30000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001e88d63b8805c36f96c530c37bde113361ac6cc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x728fe07b0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call from any other account is refused
  for:
  - notes
- id: supply
  call: '0x98c6616f1cc0d3e938a16200830dd55663dd7dd3'
  fn: totalSupply()(uint256)
  is: 7717651835094
  says: 7,717,652 USD+ exist on Ethereum
  for:
  - what
  - notes
- id: owner
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner of the pool is 0x44835bbb
  for:
  - evidence-3
  - action
  - justification
  - notes
- id: setrouter
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  data: '0xc0d78655000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: 0x
  says: called by the owner, a change of router succeeds
  for:
  - evidence-3
  - action
  - justification
  - notes
- id: setrouter-stranger
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  data: '0xc0d78655000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same router change from another account is refused
  for:
  - evidence-3
  - notes
- id: setlimit
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  data: '0xcf7401f3000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: 0x
  says: called by the owner, a change of rate limits succeeds
  for:
  - notes
- id: setlimit-stranger
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  data: '0xcf7401f3000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same rate limit change from another account is refused
  for:
  - notes
- id: limitadmin
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  fn: getRateLimitAdmin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the account that may change the limits besides the owner
  for:
  - notes
- id: version
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  fn: typeAndVersion()(string)
  is: BurnMintTokenPoolAndProxy 1.5.0
  says: the contract calls itself BurnMintTokenPoolAndProxy 1.5.0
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
- id: previous
  call: '0xce8342b8efd4d804b97df92bc6bb930099098fde'
  fn: getPreviousPool()(address)
  is: '0xeae89e53b8317cab04165f5323285252d5669b73'
  says: the older pool it stands in front of
  for:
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

This pool mints USD+ on Ethereum when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. The limit lets out 200,000 at once and 4,752,000 more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xce8342b8efd4d804b97df92bc6bb930099098fde#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- One message mints its receiver up to 200,000 [USD+](https://etherscan.io/token/0x98c6616f1cc0d3e938a16200830dd55663dd7dd3): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449), a contract that also owns CCIP's router, can point the pool at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then passes the message to the older pool 0xeae89e53, which mints the amount to the receiver; the token refuses a mint by this pool itself. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the transactions of the sender are public, so their public keys are too. The mint was simulated from that off-ramp for 200,000 USD+; from another account the same call reverts.

Who can fix it: USD+'s admin, 0x06b09f60, a plain key (admin-key, admin-sent). It can move the mint right to a bridge with its own post-quantum check, by setting mint limits: one for the new contract (give-right), and zero for the older pool that mints for this one (take-right). Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on Base and Arbitrum, can follow: CCIP's own accounts own the pools there (other-chains). Who controls the token itself on those chains was not read. The pool's owner, CCIP's timelock 0x44835bbb, is a second party that can act. So MEDIUM holds.

### Checks

- eth_getCode at block 26,738,500: 16,957 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xce8342b8efd4d804b97df92bc6bb930099098fde: verified, name BurnMintTokenPoolAndProxy
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 200,000, 4,752,000; 200,000, 4,752,000. Supply: 7,717,652 USD+.
- It stands in front of the older pool 0xeae89e53b8317cab04165f5323285252d5669b73, whose own list of chains is empty; the mint goes through it (LegacyPoolWrapper).
- Who sets the limits: the owner.
- The token has no approved price, so value.usd is 0; the pool mints and holds nothing.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: judgment and checks written (#209), from a count of the contracts that minted a token here on another chain's message.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands.
- 2026-12-30: the owner's timelock, its proposers and its delay are read (#6579).
- 2027-01-02: the source line cited is the one that runs, through the older pool (#7465).
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
- 2027-01-02: checks say what the account is that can make the move (#7479).
