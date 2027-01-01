---
id: contract-b206d4a2-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of four fixed validators take real code"
status: candidate
severity: HIGH
justification: "If two of four validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8#code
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
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8']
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
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getOwners()(address[])
  is: ["0x47bbac4147c330c8fad542d1a52f1bb97716826b", "0x852d3d5dc1b8c8cff3bebd033025e54fa366fa94", "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba", "0x5b73a98165778bcce72979b4ee3facdb31728b8e", "0xc3e966e79ef1aa4751221f55fb8a36589c24c0ca", "0x003ddd9eeab62013b7332ab4cc6b10077a8ca961", "0xd7c3cc05e4311286e8e837ef6a8add9a54488b1e"]
  at: 26700000
  says: "the Safe has 7 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the contract names no module of its own, so the Mailbox's default applies"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf37500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf37500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000008ee4cf34afa7191841da1ae60fd51872afbc8546"
  at: 26700000
  says: "for a message from Avalanche, 0x5777ee08 hands the check to 0x8ee4cf34"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x8ee4cf34afa7191841da1ae60fd51872afbc8546"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf37500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062750269c37cf8d71128723a14f79281b4ea12f000000000000000000000000b206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  at: 26700000
  says: "0x8ee4cf34 wants one of its two modules, 0xb206d4a2 among them"
  for: [evidence-3, what, justification]
- id: money-holds-c3f8b3-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc3f8b34587eb403fc30a161d6a35cb724a3b273e"]
  is: "7293918734"
  at: 26700000
  says: "the route 0xc3f8b345 holds 7,293.9187 USDC"
  for: [what, justification, notes]
- id: money-holds-fc2944-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfc2944e9f1d57ce82aed05922887dd660404e50b"]
  is: "2363023564"
  at: 26700000
  says: "the route 0xfc2944e9 holds 2,363.0236 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  data: "0x0e72cc06000000000000000000000000b206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  data: "0x0e72cc06000000000000000000000000b206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4488dbc191c39ae026b4a1fdb2aefe21960226d5", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x74de235ace64fa8a3d5e3d5e414360888e655c62", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  has: "0000000000000000000000004488dbc191c39ae026b4a1fdb2aefe21960226d50000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000074de235ace64fa8a3d5e3d5e414360888e655c62000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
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
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000084eea61d679f42d92145fa052c89900cbacce95aa0acc3b47583c689be05ecddb6e3c81791b92c72fe2824b723853b6701bde9a300011984eaaf670b3a20a198cd482525b11580b91dcf03704ed3037223dc76e6423ebae86b51eadb10b6cc7be2e9e5c98d3698af5d84bb5f2c8c30d8fe85bdcc7e84adea1c1e3a5b14f2741b2540eae59c2aa5a76b89d736165c4037e974bfd139b17797f4192465377222c50782e13d28c70165d578c87f6a341ac21eb66143170161266a1c0ac9f5c8addd7e0a9d816c485fa650445c277824192362ad1e58dd1e07a04577004ced46cf944ab0612485581b80aefcc437fad99e4277d41035762a2b23446f1b", "0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000084eea61d679f42d92145fa052c89900cbacce95aa0acc3b47583c689be05ecddb6e3c81791b92c72fe2824b723853b6701bde9a300011984eaaf670b3a20a198cd482525b11580b91dcf03704ed3037223dc76e6423ebae86b51eadb10b6cc7be3e9e5c98d3698af5d84bb5f2c8c30d8fe85bdcc7e84adea1c1e3a5b14f2741b2540eae59c2aa5a76b89d736165c4037e974bfd139b17797f4192465377222c50782e13d28c70165d578c87f6a341ac21eb66143170161266a1c0ac9f5c8addd7e0a9d816c485fa650445c277824192362ad1e58dd1e07a04577004ced46cf944ab0612485581b80aefcc437fad99e4277d41035762a2b23446f1b", "0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x51cebffd3e5424aeb9ca004c64302fd126770b2c1d54a4a45a76e1bd4685705b"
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
  code: "0x4488dbc191c39ae026b4a1fdb2aefe21960226d5"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x74de235ace64fa8a3d5e3d5e414360888e655c62"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 4 has no code at the block"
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
  - '0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000'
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
  - '0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x8ee4cf34afa7191841da1ae60fd51872afbc8546'
  says: the routing module sends this origin to 0x8ee4cf34afa7191841da1ae60fd51872afbc8546
  for:
  - notes
- id: route-step-3
  call: '0x8ee4cf34afa7191841da1ae60fd51872afbc8546'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - - '0x062750269c37cf8d71128723a14f79281b4ea12f'
    - '0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8'
  - 1
  says: the module's tree includes 0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 4 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "56984581945d4ce55e97e15b2c8bf3f2371089e02ad0e6b1e97aa9f808e97ca9"
---

## What happens

This Hyperlane module passes messages from Avalanche only when three of its four fixed validators sign. 31 token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x51cebffd3e5424aeb9ca004c64302fd126770b2c1d54a4a45a76e1bd4685705b) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x9a9c33115455a929d3d821cee4a01e38241bf375#code) accepts no message from Avalanche that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 43114 for recipient 0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperlaneadapter-01dcb90c-hyperlane-ism` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). The search is described there. 53 reach this module. 31 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 31 by a setting of the owner's. 19 more rely on it alone and are other kinds of contract: 15 by a setting of the owner's, 4 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing. 3 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module.

### Checks


- Route check: Routes naming it at the block: hyperlaneadapter-01dcb90c-hyperlane-ism; hypxerc20lockbox-9a9c3311-multisig-ism-validators; HyperlaneAdapter 0x156722a7827426d97cd7a9f15ad523873e75b271; and 1 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
