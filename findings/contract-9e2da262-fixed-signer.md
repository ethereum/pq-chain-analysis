---
id: contract-9e2da262-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  name: StaticMerkleRootMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5#code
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
  args: ['0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  at: 26700000
  says: "the account that can make this change is a key with an EIP-7702 delegation, so it still sends transactions itself"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xb58c85c143f2032a77e2c2b08603453eba6c12af"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "for a message from Citrea, 0x9890de74 lists 0x5777ee08 among its modules"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x0000000000000000000000002a481c78331332c557a1b579e4d9ada50b906ca1"
  at: 26700000
  says: "for a message from Citrea, 0x5777ee08 asks 0x2a481c78"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x2a481c78331332c557a1b579e4d9ada50b906ca1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000009e2da262fe04b8f96ef3ef99ed9c00a48a690db5000000000000000000000000f63348536c1c02f614939156cafedefd86bca135"
  at: 26700000
  says: "for a message from Citrea, 0x2a481c78 lists 0x9e2da262 among its modules"
  for: [evidence-3, what, justification]
- id: money-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb58c85c143f2032a77e2c2b08603453eba6c12af"]
  is: "3000000"
  at: 26700000
  says: "this contract holds 3 USDC, which it pays out on a message"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xb58c85c143f2032a77e2c2b08603453eba6c12af"
  data: "0x0e72cc060000000000000000000000009e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xb58c85c143f2032a77e2c2b08603453eba6c12af"
  data: "0x0e72cc060000000000000000000000009e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xd2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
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
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000040ca4155c0334f7e0f6d7f80536b59ef8831c9fb00002180e85dc49110cffa9ae38467e0659dcff4b6bd77a819c34e2b57e3bf92b114ae6b0000000000000000000000000000000000000000000000000000000000000000ad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5b4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a193440eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2d887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a19683a308658b7a874757d1e7bceea578e9b0606db0d717f9d4704db97c46d85f788b73e19ac6ebcda5045a5eb1a021e52b52198cab399f0e0c586798937a77671f8cefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5f8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf8923490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cdcba9cceb8bce312198a3a351ac33096b6e53ebd9bde5d9608ca71cc73eb9bf85c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90000218049186cbee6a20d159d39228f77760b37acc3d7be48b8b5c2bff8c725a40039d13bacf2022e3f5de963193b8442dda261ea178c5aaeea19695915b0b31699482e1c4909391e08878092624ec550f0e8df49d937ac023144775b233f3d1be1b6c9840ffd84a76ae297b4971a23c57e711ec8e6ce36eb8dda96de98f53f7c904ac9851c", "0x030000218000001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f326188514da034babfaec876f72d9f1f05f6cedbf0fbe45a9ce619fa30e9e4e0060000000000000000000001003e48c4227482e71948eee43365f51c102fa4c71ac51110be37e31d70f81d3936e8b991b100000000000000000000000b9309a1c500000000000000000000000b92edbc7400000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000040ca4155c0334f7e0f6d7f80536b59ef8831c9fb00002180e85dc49110cffa9ae38467e0659dcff4b6bd77a819c34e2b57e3bf92b114ae6b0000000000000000000000000000000000000000000000000000000000000000ad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5b4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a193440eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2d887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a19683a308658b7a874757d1e7bceea578e9b0606db0d717f9d4704db97c46d85f788b73e19ac6ebcda5045a5eb1a021e52b52198cab399f0e0c586798937a77671f8cefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5f8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf8923490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cdcba9cceb8bce312198a3a351ac33096b6e53ebd9bde5d9608ca71cc73eb9bf85c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90000218049186cbee6a20d159d39228f77760b37acc3d7be48b8b5c2bff8c725a40039d13bacf2022e3f5de962193b8442dda261ea178c5aaeea19695915b0b31699482e1c4909391e08878092624ec550f0e8df49d937ac023144775b233f3d1be1b6c9840ffd84a76ae297b4971a23c57e711ec8e6ce36eb8dda96de98f53f7c904ac9851c", "0x030000218000001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f326188514da034babfaec876f72d9f1f05f6cedbf0fbe45a9ce619fa30e9e4e0060000000000000000000001003e48c4227482e71948eee43365f51c102fa4c71ac51110be37e31d70f81d3936e8b991b100000000000000000000000b9309a1c500000000000000000000000b92edbc7400000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xd32cf5a217771434d244a8c12a78cbd22d12446ce6a64d21c25a48d8c0627cc0"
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
- id: "validator-3"
  code: "0xd2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"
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
  - '0x030000218000001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f326188514da034babfaec876f72d9f1f05f6cedbf0fbe45a9ce619fa30e9e4e0060000000000000000000001003e48c4227482e71948eee43365f51c102fa4c71ac51110be37e31d70f81d3936e8b991b100000000000000000000000b9309a1c500000000000000000000000b92edbc7400000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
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
  - '0x030000218000001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f326188514da034babfaec876f72d9f1f05f6cedbf0fbe45a9ce619fa30e9e4e0060000000000000000000001003e48c4227482e71948eee43365f51c102fa4c71ac51110be37e31d70f81d3936e8b991b100000000000000000000000b9309a1c500000000000000000000000b92edbc7400000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0x2a481c78331332c557a1b579e4d9ada50b906ca1'
  says: the routing module sends this origin to 0x2a481c78331332c557a1b579e4d9ada50b906ca1
  for:
  - notes
- id: route-step-3
  call: '0x2a481c78331332c557a1b579e4d9ada50b906ca1'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000218000001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f326188514da034babfaec876f72d9f1f05f6cedbf0fbe45a9ce619fa30e9e4e0060000000000000000000001003e48c4227482e71948eee43365f51c102fa4c71ac51110be37e31d70f81d3936e8b991b100000000000000000000000b9309a1c500000000000000000000000b92edbc7400000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - - '0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5'
    - '0xf63348536c1c02f614939156cafedefd86bca135'
  - 1
  says: the module's tree includes 0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "a0aaef6f9556266ad0e9a77f6a5226c6aa18b2ce486da45ff665128dfe1649e8"
- who: "skylenet:T-01a2bf16-6f09-7421-9abd-d8b79264237a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 22 folder 02 on #6034 (comment 8169048100), for claims 8ba1fac26aef; the census (CPerezz:census-01a28342) ran the node part. The reader: 3 validators/threshold 2, route path, owner switch and delivered/altered-message checks match."
  claims: "fae92ef8f9b7cfa98e8a9b75f03ea1540e5baa6e23a99dfd8921f79dbab4b789"
---

## What happens

This Hyperlane module passes messages from Citrea only when two of its three fixed validators sign. Five token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xd32cf5a217771434d244a8c12a78cbd22d12446ce6a64d21c25a48d8c0627cc0) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xb58c85c143f2032a77e2c2b08603453eba6c12af#code) accepts no message from Citrea that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 4114 for recipient 0xfcc1d596ad6cab0b5394eaa447d8626813180f32. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 12 reach this module. 5 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 5 by a setting of the owner's. 5 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's, 1 by an upgrade, 3 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 2 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer

- Route check: Routes naming it at the block: HyperlaneBridgeAdapter 0xfcc1d596ad6cab0b5394eaa447d8626813180f32. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
