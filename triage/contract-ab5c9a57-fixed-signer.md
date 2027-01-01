---
id: contract-ab5c9a57-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: candidate
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab5c9a5704f9d542caa5c972813a51f85f9931c6#code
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
evidence_level: source
checks:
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
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xab5c9a5704f9d542caa5c972813a51f85f9931c6']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xe584b655a6d3d818998670f73c9c0702b66498e2'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4ec0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4ec0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000002f0239b508a85dc1aa2e33ce2b77e0d4b6600cd3"
  at: 26700000
  says: "for a message from Celo, 0x5777ee08 hands the check to 0x2f0239b5"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x2f0239b508a85dc1aa2e33ce2b77e0d4b6600cd3"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4ec0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ab5c9a5704f9d542caa5c972813a51f85f9931c6000000000000000000000000d92ef12e4c97194dbd4d37ced21bb367e18401af"
  at: 26700000
  says: "0x2f0239b5 wants one of its two modules, 0xab5c9a57 among them"
  for: [evidence-3, what, justification]
- id: money-holds-7dac48-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7dac480d20f322d2ef108a59a465ccb5749371c4"]
  is: "2790000000000000"
  at: 26700000
  says: "the route 0x7dac480d holds 0.0028 ETH"
  for: [what, justification, notes]
- id: money-r1-release
  call: "0x88ac0fc430130983c0ddeb4c22574056d8340ca8"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000a4ec000000000000000000000000bba1938ff861c77ea1687225b9c33554379ef32700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000045f6b80b00"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from Celo takes 300,492 USDT out of that lockbox"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0x0e72cc06000000000000000000000000ab5c9a5704f9d542caa5c972813a51f85f9931c6"
  from: "0xe584b655a6d3d818998670f73c9c0702b66498e2"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0x0e72cc06000000000000000000000000ab5c9a5704f9d542caa5c972813a51f85f9931c6"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x033e391e9fc57a7b5dd6c91b69be9a1ed11c4986", "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x4a2423ef982b186729e779b6e54b0e84efea7285", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  has: "000000000000000000000000033e391e9fc57a7b5dd6c91b69be9a1ed11c49860000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000004a2423ef982b186729e779b6e54b0e84efea72850000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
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
  call: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000004db778f05854f26e67e0a66b740bbbe9070d366f6413bf403edc219e4d408ab8a489fccaea6fd98d1a4187904adb41074df9ca80002ff57e1e687bd44d7b85428ba5ae9cbb017f274f7a2812972f1779488b6428de5b5394b52cf2d6ed32aa615adc6b39c73af4c0828392e3ea46c30abe2779863cefe701cd23bf957285f12e5c84bda6691eb14e1dae565593c311abef6bda5ef35bde12d580e97bf97c026ec3364a819aa80d2c08c0e4f038b059f3787e42e5318eb97151c5fa125fb8f6e618523feaf8d7f9e7f68b0552d1e99e0cf2dec649927a065d47509682d102ca8353b187e1120c715c58a0fb78dda637e6593430a4414ded8fdee1b", "0x030002ff570000a4ec000000000000000000000000bba1938ff861c77ea1687225b9c33554379ef3270000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca800000000000000000000000007d087d83da151b11c9e286338a91300f93d842400000000000000000000000000000000000000000000000000000001c4fecc00"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000004db778f05854f26e67e0a66b740bbbe9070d366f6413bf403edc219e4d408ab8a489fccaea6fd98d1a4187904adb41074df9ca80002ff57e1e687bd44d7b85428ba5ae9cbb017f274f7a2812972f1779488b6428de5b5394b52cf2d6ed32aa614adc6b39c73af4c0828392e3ea46c30abe2779863cefe701cd23bf957285f12e5c84bda6691eb14e1dae565593c311abef6bda5ef35bde12d580e97bf97c026ec3364a819aa80d2c08c0e4f038b059f3787e42e5318eb97151c5fa125fb8f6e618523feaf8d7f9e7f68b0552d1e99e0cf2dec649927a065d47509682d102ca8353b187e1120c715c58a0fb78dda637e6593430a4414ded8fdee1b", "0x030002ff570000a4ec000000000000000000000000bba1938ff861c77ea1687225b9c33554379ef3270000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca800000000000000000000000007d087d83da151b11c9e286338a91300f93d842400000000000000000000000000000000000000000000000000000001c4fecc00"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xded6e0d6bc40c7c3a0b0ce6b5dde61c9fe251281312465b91b53e609e95cd455"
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
  code: "0x033e391e9fc57a7b5dd6c91b69be9a1ed11c4986"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x4a2423ef982b186729e779b6e54b0e84efea7285"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 5 has no code at the block"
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
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: interchainSecurityModule()(address)
  is: '0x10eddcdde26c705b3d79b60286836485b8df9d8c'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x10eddcdde26c705b3d79b60286836485b8df9d8c'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030002ff570000a4ec000000000000000000000000bba1938ff861c77ea1687225b9c33554379ef3270000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca800000000000000000000000007d087d83da151b11c9e286338a91300f93d842400000000000000000000000000000000000000000000000000000001c4fecc00'
  is:
  - - '0x962c5e8f7117d823988177bc263e4337ea084db4'
    - '0xb4f985142f34bc0a4ea26b2533f15d5a3df4b4c5'
  - 2
  says: the module's tree includes 0x962c5e8f7117d823988177bc263e4337ea084db4 for this origin
  for:
  - notes
- id: route-step-2
  call: '0x962c5e8f7117d823988177bc263e4337ea084db4'
  fn: route(bytes)(address)
  args:
  - '0x030002ff570000a4ec000000000000000000000000bba1938ff861c77ea1687225b9c33554379ef3270000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca800000000000000000000000007d087d83da151b11c9e286338a91300f93d842400000000000000000000000000000000000000000000000000000001c4fecc00'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the routing module sends this origin to 0x9890de74337228ffbef0a4d512ea1e77d8e97d61
  for:
  - notes
- id: route-step-3
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030002ff570000a4ec000000000000000000000000bba1938ff861c77ea1687225b9c33554379ef3270000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca800000000000000000000000007d087d83da151b11c9e286338a91300f93d842400000000000000000000000000000000000000000000000000000001c4fecc00'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-4
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x030002ff570000a4ec000000000000000000000000bba1938ff861c77ea1687225b9c33554379ef3270000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca800000000000000000000000007d087d83da151b11c9e286338a91300f93d842400000000000000000000000000000000000000000000000000000001c4fecc00'
  is: '0x2f0239b508a85dc1aa2e33ce2b77e0d4b6600cd3'
  says: the routing module sends this origin to 0x2f0239b508a85dc1aa2e33ce2b77e0d4b6600cd3
  for:
  - notes
- id: route-step-5
  call: '0x2f0239b508a85dc1aa2e33ce2b77e0d4b6600cd3'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030002ff570000a4ec000000000000000000000000bba1938ff861c77ea1687225b9c33554379ef3270000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca800000000000000000000000007d087d83da151b11c9e286338a91300f93d842400000000000000000000000000000000000000000000000000000001c4fecc00'
  is:
  - - '0xab5c9a5704f9d542caa5c972813a51f85f9931c6'
    - '0xd92ef12e4c97194dbd4d37ced21bb367e18401af'
  - 1
  says: the module's tree includes 0xab5c9a5704f9d542caa5c972813a51f85f9931c6 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "87785e51292b17bd9eec91253ceb5d06e69d1c3e08d2abf93c820c2ab8879f25"
---

## What happens

This Hyperlane module passes messages from Celo only when three of its five fixed validators sign. Eight token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xab5c9a5704f9d542caa5c972813a51f85f9931c6#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xded6e0d6bc40c7c3a0b0ce6b5dde61c9fe251281312465b91b53e609e95cd455) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x7dac480d20f322d2ef108a59a465ccb5749371c4#code) accepts no message from Celo that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 42220 for recipient 0x88ac0fc430130983c0ddeb4c22574056d8340ca8. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 26 reach this module. 8 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 8 by a setting of the owner's. 17 more rely on it alone and are other kinds of contract, 10 of them provers that pay solvers back: 6 by a setting of the owner's, 11 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 1 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer

- Route check: Routes naming it at the block: hypxerc20lockbox-88ac0fc4-multisig-ism-validators. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
