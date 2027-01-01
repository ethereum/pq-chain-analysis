---
id: contract-b4017cb1-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if one of two fixed validators takes real code"
status: candidate
severity: HIGH
justification: "If one of two validators takes real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb4017cb11313da30503e9448724dc9036571dcb0#code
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
action: "Switch every contract that relies on this module to one with other validators before one moves to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb4017cb11313da30503e9448724dc9036571dcb0']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/da6e97948774f9eb803c6e96d821e4390f562a7a/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: routing-safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  at: 26700000
  says: "Hyperlane's Safe acts on 6 of its owners' approvals"
  for: [notes]
- id: routing-safe-owners
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getOwners()(address[])
  is: ["0x67476b5f4f7a812b11d1b25d574376a24d3e9349", "0x3b548e88ba3259a6f45deea91449cdda5cf164b3", "0x861fc61a961f8afdf115b8de274101b9ecea2f26", "0x82950a6356316272df1928c72f5f0a44d9673c88", "0x8c9b09eb2312311bcabc4069ea2329c734e770cd", "0x29ff839f1e3322f8408a25ad29f5092d3a734779", "0x3247fc16763c340eefc1e60eda172ef9db7c96b6", "0x2f43ac3cd6a22e4ba20d3d18d116b1f9420ed84b", "0xc3e966e79ef1aa4751221f55fb8a36589c24c0ca", "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"]
  at: 26700000
  says: "that Safe has 10 owners"
  for: [notes]
- id: routing-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  at: 26700000
  says: "Hyperlane's Safe owns the default routing, so it can name another module there"
  for: [notes]
- id: actor-threshold
  call: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  fn: getOwners()(address[])
  is: ["0x1cf8058e4728baec53f14eae626ad0c0ac1a21b1", "0x3acae3fdff34b959040fc33ae05c88709fbe3df4", "0x7b71d2373d922b41c3a87576ef4befd6612e0824", "0x78cda5b66fd05a24693ec52a12f1589dbaf4ea06"]
  at: 26700000
  says: "the Safe has 4 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xe78fa49be021e533cd8f6e10931b796d89cd80dd"
  data: "0xde523cf3"
  is: "0x000000000000000000000000103f0364b4b397808003eff122e1003eb850a357"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x103f0364b4b397808003eff122e1003eb850a357"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000bf91d262fdf612ccdc62f7d557b582ccf0c2c5cf"
  at: 26700000
  says: "for a message from Krown, 0x103f0364 hands the check to 0xbf91d262"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0xbf91d262fdf612ccdc62f7d557b582ccf0c2c5cf"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000000f4457519098a3f16b0b18493c919ae69eb13f780000000000000000000000008889ca7da10f30c548ab4bdaa6df610781bd2bbf000000000000000000000000d886e5dea5591791f1bb656058a0378514689c8a"
  at: 26700000
  says: "0xbf91d262 wants three of its three modules, 0x0f445751 among them"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x0f4457519098a3f16b0b18493c919ae69eb13f78"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Krown, 0x0f445751 hands the check to 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-5
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000602dac35e0159e009abeb6f52958612fba9cc955"
  at: 26700000
  says: "for a message from Krown, 0x5777ee08 hands the check to 0x602dac35"
  for: [evidence-3, what, justification]
- id: path-step-6
  call: "0x602dac35e0159e009abeb6f52958612fba9cc955"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b4017cb11313da30503e9448724dc9036571dcb0000000000000000000000000f1ba8ffa2cf032758d110a6730c242f6e2058fb7"
  at: 26700000
  says: "0x602dac35 wants one of its two modules, 0xb4017cb1 among them"
  for: [evidence-3, what, justification]
- id: money-holds-e78fa4-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe78fa49be021e533cd8f6e10931b796d89cd80dd"]
  is: "298679302909"
  at: 26700000
  says: "the route 0xe78fa49b holds 298,679.3029 USDT"
  for: [what, justification, notes]
- id: money-r1-release
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000008f0000000000000000000000007a911b0bd4f067fb8daff734a78e7a72865100d800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003635c9adc5dea00000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from Monad takes 1,000 ezETH out of that lockbox"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xe78fa49be021e533cd8f6e10931b796d89cd80dd"
  data: "0x0e72cc06000000000000000000000000b4017cb11313da30503e9448724dc9036571dcb0"
  from: "0x3ea04c1cddebf600da09e6fe0654835f27258f30"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xe78fa49be021e533cd8f6e10931b796d89cd80dd"
  data: "0x0e72cc06000000000000000000000000b4017cb11313da30503e9448724dc9036571dcb0"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000075719c858e0c73e07128f95b2c466d142490e9334c26012af08142d9e2c11ccbf37b1517093704f46df6a01d3a7bd86b2134615000000aed5457e595b01f5a2a28739c977f04b89fd1e93747103f1ad6fec2b13de253531d63412ff39a8baf5f759f5017a81b424e9fa6b13f1719bbcdbc259d575c262da61c81d75aefa46590175aeb69e193fa0d81cf4860f141c486f5b563d5e92cce16aa4c25d4a0342f7c50b80eb2370ef43a29e81220d6f61a15427bc8637707e3184e1b", "0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000075719c858e0c73e07128f95b2c466d142490e9334c26012af08142d9e2c11ccbf37b1517093704f46df6a01d3a7bd86b2134615000000aed5457e595b01f5a2a28739c977f04b89fd1e93747103f1ad6fec2b13de253531d63412ff39a8baf5f749f5017a81b424e9fa6b13f1719bbcdbc259d575c262da61c81d75aefa46590175aeb69e193fa0d81cf4860f141c486f5b563d5e92cce16aa4c25d4a0342f7c50b80eb2370ef43a29e81220d6f61a15427bc8637707e3184e1b", "0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xf5632965e4c3cc87d876742afee80b77d2b1ff77c0f5cdf478d798d8f11975cf"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
- id: "validator-1"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 2 has no code at the block"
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
- id: route-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the route sets no module of its own, so the Mailbox default applies
  for:
  - notes
- id: route-step-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6'
  is: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  says: the routing module sends this origin to 0x602dac35e0159e009abeb6f52958612fba9cc955
  for:
  - notes
- id: route-step-3
  call: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6'
  is:
  - - '0xb4017cb11313da30503e9448724dc9036571dcb0'
    - '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  - 1
  says: the module's tree includes 0xb4017cb11313da30503e9448724dc9036571dcb0 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 2 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "274cd99d4680a999ab118c6790047319a5e278d515dd9d53576ba4c8318a0acd"
---

## What happens

This Hyperlane module passes messages from other chains only when both its fixed validators sign. 54 token routes rely on it alone. If one takes real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xb4017cb11313da30503e9448724dc9036571dcb0#code) returns two validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xf5632965e4c3cc87d876742afee80b77d2b1ff77c0f5cdf478d798d8f11975cf) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xe78fa49be021e533cd8f6e10931b796d89cd80dd#code) accepts no message from some chains that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 38833 for recipient 0xc3f8b34587eb403fc30a161d6a35cb724a3b273e. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-e78fa49b-multisig-ism-validators`, `hypxerc20lockbox-88ac0fc4-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). The search is described there. 80 reach this module. 54 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 54 by a setting of the owner's. 23 more rely on it alone and are other kinds of contract, 10 of them provers that pay solvers back: 8 by a setting of the owner's, 15 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing. 3 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module.

### Checks


- Route check: Routes naming it at the block: hyperc20collateral-e1de9910-multisig-ism-validators; hyperc20collateral-e78fa49b-multisig-ism-validators; HypERC20Collateral 0xc3f8b34587eb403fc30a161d6a35cb724a3b273e; and 18 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: origin-chain count dropped: no check read it; a line on the routes' teams dropped (#6034).
