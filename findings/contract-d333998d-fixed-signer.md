---
id: contract-d333998d-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xd333998d75e49efc88037aacc07a357e4b17e808"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd333998d75e49efc88037aacc07a357e4b17e808#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: bytecode
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xd333998d75e49efc88037aacc07a357e4b17e808']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0x73d7297753f47414a436c1b4123c5113917a496d'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x8932fe7726c1ee743f662f485c3e5a5d1d595f71"
  data: "0xde523cf3"
  reverts: true
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0x599899e6b3b1362ba2460d125756a738ec1592d6"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000000973ca0311c5603460d486ac3e37180c6e92a213"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x0973ca0311c5603460d486ac3e37180c6e92a213"
  data: "0x15ce45a2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000cd03000c4ea6000000380000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f71000000010000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f710000000000000000000000000000000000000000000000000000000000000001a5e92f3efb6826155f1f728e162af9d7cda33a574a1153b58f03ea01cc37e5680000000000000000000000001649cbfe6ca337d4203c19d583a581cef478aa57000000000000000000000000000000000000000000000001e5b8fa8fe2ac000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d333998d75e49efc88037aacc07a357e4b17e808"
  at: 26700000
  says: "for a message from Binance Smart Chain, 0x0973ca03 hands the check to 0xd333998d"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x0973ca0311c5603460d486ac3e37180c6e92a213"
  data: "0x15ce45a2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000cd03000c4ea6000000890000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f71000000010000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f710000000000000000000000000000000000000000000000000000000000000001a5e92f3efb6826155f1f728e162af9d7cda33a574a1153b58f03ea01cc37e5680000000000000000000000001649cbfe6ca337d4203c19d583a581cef478aa57000000000000000000000000000000000000000000000001e5b8fa8fe2ac000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d333998d75e49efc88037aacc07a357e4b17e808"
  at: 26700000
  says: "for a message from Polygon, 0x0973ca03 hands the check to 0xd333998d"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x0973ca0311c5603460d486ac3e37180c6e92a213"
  data: "0x15ce45a2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000cd03000c4ea600001a3a0000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f71000000010000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f710000000000000000000000000000000000000000000000000000000000000001a5e92f3efb6826155f1f728e162af9d7cda33a574a1153b58f03ea01cc37e5680000000000000000000000001649cbfe6ca337d4203c19d583a581cef478aa57000000000000000000000000000000000000000000000001e5b8fa8fe2ac000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d333998d75e49efc88037aacc07a357e4b17e808"
  at: 26700000
  says: "for a message from chain 6714, 0x0973ca03 hands the check to 0xd333998d"
  for: [evidence-3, what, justification]
- id: money-holds-8932fe-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8932fe7726c1ee743f662f485c3e5a5d1d595f71"]
  is: "52888401613158195267015398"
  at: 26700000
  says: "the route 0x8932fe77 holds 52,888,401.6132 DAI"
  for: [what, justification, notes]
- id: money-holds-8932fe-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8932fe7726c1ee743f662f485c3e5a5d1d595f71"]
  is: "1310744421543"
  at: 26700000
  says: "the route 0x8932fe77 holds 1,310,744.4215 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x8932fe7726c1ee743f662f485c3e5a5d1d595f71"
  data: "0x4f1ef286000000000000000000000000c625deaabc944b503d81dd2f8b39f844c2b0479100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x73d7297753f47414a436c1b4123c5113917a496d"
  is: "0x"
  at: 26700000
  says: "the owner account can upgrade the bridge at the block"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x8932fe7726c1ee743f662f485c3e5a5d1d595f71"
  data: "0x4f1ef286000000000000000000000000c625deaabc944b503d81dd2f8b39f844c2b0479100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xd333998d75e49efc88037aacc07a357e4b17e808"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x56b6550f73b888906a3a510cc6defcfa62e6754a", "0xc350b0c4f7d852a8b4678c350d93998604d357a7", "0xd1c2e530023ac78687404650cff9f458500c3343"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xd333998d75e49efc88037aacc07a357e4b17e808"
  has: "736ce8c44716bd11ffbeacc23687b43b87495a479d"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xd333998d75e49efc88037aacc07a357e4b17e808"
  has: "00000000000000000000000056b6550f73b888906a3a510cc6defcfa62e6754a000000000000000000000000c350b0c4f7d852a8b4678c350d93998604d357a7000000000000000000000000d1c2e530023ac78687404650cff9f458500c3343"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xd333998d75e49efc88037aacc07a357e4b17e808"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "recover"
  bytecode: "0x6ce8c44716bd11ffbeacc23687b43b87495a479d"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - what
  - justification
- id: "threshold"
  bytecode: "0x6ce8c44716bd11ffbeacc23687b43b87495a479d"
  has: "217468726573686f6c64"
  says: "the implementation carries the \"!threshold\" refusal"
  for:
  - what
  - justification
- id: "no-1271"
  selector: "0x6ce8c44716bd11ffbeacc23687b43b87495a479d"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the implementation never asks a validator through ERC-1271"
  for:
  - what
  - notes
- id: "no-setter"
  selector: "0x6ce8c44716bd11ffbeacc23687b43b87495a479d"
  fn: "setValidatorsAndThreshold(address[],uint8)"
  absent: true
  says: "the implementation has no validator setter"
  for:
  - what
  - upgradeable
- id: "real"
  call: "0xd333998d75e49efc88037aacc07a357e4b17e808"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000b8f36f7d8dbe78bdab0333e0495eac99227d2163000c48fcb14016e3986a7ed0452923890403e8379d3beac5a3525fc83047253983cd58caf2a8e1afb70eb9d98af4b6df9a93402ef985555fccf7e994869db795b785f40ab2f8de4e7fd4294f100fd83d4d8205a87cc6cee701558ae4abee0f2b456c3713612109dc19335ac5ed543b174b923de1f97d76ce9dcf98f15a87d2a9a787602eb04a3afb78a3fe73b605e9520de65e9b68b5585d8535d8371d47467bae174dfb8840a8e7752effa55db7fd30e6772b2e9cabc4e36cad90daa2b5cfea812febf86c53f5a4308a6d76fa04311e0c16c3a1c24bdeca8c2320dc173fbdb7cd03cab9e1cb4f4f33277f326cec937daac511cf41a0cd667b3b133c4ce339237f6677c64fd0ed502e45599ae745e93a22985af8ceaaae07e49427ff91d7626eaf32cf2a2f3bde3e9806c71c63d5bc82323218cecebc920e1c3134ef7082370cac97eed5cefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a547026f38dbad7d2a0d33969ea13c6593302fd99226011ab4690ebb7f4d2fbccc3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb9182b9bca67cb809fce141c88d2a374e8b61a611af360798e81327732aaf85efda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a57dd9b7dc9ed1fab9e83243aa5a5005f9886f946b8252a76599254a81e3a6aa70f5d5eb1faba6f5250de24d1c25e4c6d11bcc620f7a3a7ba61ce4af659306ffbc65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a9000c490234d4c996952221e66b8ee51f871224a6ab41c429e7ebef6c2b61415d3c1c3a920d2d2ee3594efb6980b88f147897fbb162acf97bd452e399b50efa8d094781d41b535f84cd730f4f165267fd5cbd78e40f3bfa041223ac3fa487942f9f8ef2722203f2b6c754836b382e109df03d3c92fef632d4df38a826469779ddbb8ed9d7751c", "0x03000c48fc00001a3a0000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f71000000010000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f710000000000000000000000000000000000000000000000000000000000000001a5e92f3efb6826155f1f728e162af9d7cda33a574a1153b58f03ea01cc37e5680000000000000000000000008fb8307dd2346346e9cacfd6b61eb14fef3b20420000000000000000000000000000000000000000000000a2a15d09519be00000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xd333998d75e49efc88037aacc07a357e4b17e808"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000b8f36f7d8dbe78bdab0333e0495eac99227d2163000c48fcb14016e3986a7ed0452923890403e8379d3beac5a3525fc83047253983cd58caf2a8e1afb70eb9d98af4b6df9a93402ef985555fccf7e994869db795b785f40ab2f8de4e7fd4294f100fd83d4d8205a87cc6cee701558ae4abee0f2b456c3713612109dc19335ac5ed543b174b923de1f97d76ce9dcf98f15a87d2a9a787602eb04a3afb78a3fe73b605e9520de65e9b68b5585d8535d8371d47467bae174dfb8840a8e7752effa55db7fd30e6772b2e9cabc4e36cad90daa2b5cfea812febf86c53f5a4308a6d76fa04311e0c16c3a1c24bdeca8c2320dc173fbdb7cd03cab9e1cb4f4f33277f326cec937daac511cf41a0cd667b3b133c4ce339237f6677c64fd0ed502e45599ae745e93a22985af8ceaaae07e49427ff91d7626eaf32cf2a2f3bde3e9806c71c63d5bc82323218cecebc920e1c3134ef7082370cac97eed5cefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a547026f38dbad7d2a0d33969ea13c6593302fd99226011ab4690ebb7f4d2fbccc3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb9182b9bca67cb809fce141c88d2a374e8b61a611af360798e81327732aaf85efda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a57dd9b7dc9ed1fab9e83243aa5a5005f9886f946b8252a76599254a81e3a6aa70f5d5eb1faba6f5250de24d1c25e4c6d11bcc620f7a3a7ba61ce4af659306ffbc65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a9000c490234d4c996952221e66b8ee51f871224a6ab41c429e7ebef6c2b61415d3c1c3a920d2d2ee3594efb6981b88f147897fbb162acf97bd452e399b50efa8d094781d41b535f84cd730f4f165267fd5cbd78e40f3bfa041223ac3fa487942f9f8ef2722203f2b6c754836b382e109df03d3c92fef632d4df38a826469779ddbb8ed9d7751c", "0x03000c48fc00001a3a0000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f71000000010000000000000000000000008932fe7726c1ee743f662f485c3e5a5d1d595f710000000000000000000000000000000000000000000000000000000000000001a5e92f3efb6826155f1f728e162af9d7cda33a574a1153b58f03ea01cc37e5680000000000000000000000008fb8307dd2346346e9cacfd6b61eb14fef3b20420000000000000000000000000000000000000000000000a2a15d09519be00000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x22aeda9cdf0f58fa7966708aa88cdedfebf36ad2b9e3917e3566ab4b1fcbd0bd"
  to: "0x599899e6b3b1362ba2460d125756a738ec1592d6"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "validator-1"
  code: "0x56b6550f73b888906a3a510cc6defcfa62e6754a"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xc350b0c4f7d852a8b4678c350d93998604d357a7"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xd1c2e530023ac78687404650cff9f458500c3343"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused; no route names it at the block, so it is dormant."
  claims: "3b01a6e6b41462c01953467a413a3a187decda65821db0e641ce2fb628c82697"
- who: "skylenet:T-01a2bf2f-ba7a-7623-b421-fb62aaa2f91f, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks back every claim: the meta-proxy fixes 2-of-3 validators in its code, verify recovers ECDSA signatures with no 1271 or setter, and the route's live plain-key owner can switch its module."
  claims: "2348fdba27308c3710c63ac00e738d2fefca5539a01f8c4273b74719c59a95bb"
---

## What happens

This Hyperlane module passes messages from three chains only when two of its three fixed validators sign. One contract holding or paying out users' tokens relies on it. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xd333998d75e49efc88037aacc07a357e4b17e808#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x22aeda9cdf0f58fa7966708aa88cdedfebf36ad2b9e3917e3566ab4b1fcbd0bd) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x8932fe7726c1ee743f662f485c3e5a5d1d595f71#code) accepts no message from some chains that this module's validators have not signed; a live owner can point the check at another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x6ce8c44716bd11ffbeacc23687b43b87495a479d (unverified; read from bytecode and calls) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers two signatures with ecrecover, all remaining gas forwarded, and refuses with "!threshold" when one matches no listed validator. An empty answer from ecrecover is refused as an invalid signature. Who sends: verify is a view that any contract or account can call; a relayer delivers the messages; the recipient is who loses. The message re-run here came from domain 6714 for recipient 0x8932fe7726c1ee743f662f485c3e5a5d1d595f71. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. One of them holds or pays out tokens and can't pass a message once these validators are gone. It can change its module (by a setting of the owner's). Rated HIGH by most of them (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- Sourcify and Routescan for 0xd333998d75e49efc88037aacc07a357e4b17e808: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,914.

- Route check: one route, 0x8932fe77, reaches it at the block (`route-switch`, `routes-list`).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: no route that used it in the window names it at the block; dormant, confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: the route check called it dormant; a route reaches it, so the line was corrected (#6034).
