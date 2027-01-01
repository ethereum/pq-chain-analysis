---
id: contract-4712e960-fixed-signer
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
  address: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  name: StaticMerkleRootMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4712e96086e3f79da18c32425b2220e82ef9fe28#code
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
  args: ['0x4712e96086e3f79da18c32425b2220e82ef9fe28']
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "for a message from Polygon, 0x9890de74 lists 0x5777ee08 among its modules"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000f31e242e0be22595a809086e8cb1d4e70fb7d2f9"
  at: 26700000
  says: "for a message from Polygon, 0x5777ee08 asks 0xf31e242e"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xf31e242e0be22595a809086e8cb1d4e70fb7d2f9"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004712e96086e3f79da18c32425b2220e82ef9fe280000000000000000000000006ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  at: 26700000
  says: "for a message from Polygon, 0xf31e242e lists 0x4712e960 among its modules"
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
  data: "0x0e72cc060000000000000000000000004712e96086e3f79da18c32425b2220e82ef9fe28"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xb58c85c143f2032a77e2c2b08603453eba6c12af"
  data: "0x0e72cc060000000000000000000000004712e96086e3f79da18c32425b2220e82ef9fe28"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  has: "000000000000000000000000008f24cbb1cc30ad0f19f2516ca75730e37efb5f0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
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
  call: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000073fbd25c3e817dc4b4cd9d00eff6d83dcde2dff60006f5f5ff590df58510293a8846b6954b9b78bd384d88c643e0bd70398581f25ca337ff68147389c03f43a9180da3c8c927f58eec85eb41f0adae79ff06290d723e84553b89ee48ccd7a4abc744e5b19d7bbffa00c5ca3ebd7a6f36ba7ce7c1155b92caa04d6c798bbd5ae0e920d91faff669cfdeea4534d8e3d2a2adc1630a5b30972921ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba8505882ab664ef3c1e0ca10fedc71476ab0a497b9f3223eabbe736ccb424134274a940ee38cca7cfc5f47ce3d36015dad7611067ea1b8da86dae3f26fa770c49cdf17a65e272ebdbb7e2e2741a808afe7c3317d2564661b42b6bf61286f57aaef00befc91bc58aa6166b7bd63b5e94d1959dab0d759522f6dd8ddac52bcb5979d2a38ac5f09808f881f34f9c33afaaa55866c09472fdbb40911d26c3788549316bcefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e05ff07803c614fd03981dd1267c4444aaf81cef32ab8650787465af064f87e17ef8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf892dd2bdc791105c47c5e4d062ccf74970b1bc1ee7863ecd97b93b905a3a20789107f9df97c8e9d3c3725b240176d97eb6f808a67434e0529b202abd3456887106218019f6ec76c6e07f823f58cf328237f2a4cb8a2f55ff869b3523cfdc6f5c93bf085efc41e8016dfff83daeb6454db651de50a974d7ed0915822b7cc513f2b902733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fcdd75ff2b9d81826ed8ba4f14212ad81deae9d1ea07636e802f4ad48b620ad3d0940a2eabc6715a260404d599275eef02fb99a24bba2fa6d2544643f9998c01db46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90006f5f6446b44aa0e1fc983e4098ad023998f80b03c877ee4057725122f477c8e5f442506f5c6577e9ed5cc4d407ddc5bdfc908109e177b2014c10670c5d1b16a253f391c4c3a5fceddca066c574aec821db7df3e68a9a2918d82777521a6a189b5fa84822b3f07cf321435ab731ba4aaf4cce79afdde5633c7b8a426075b1531ab6c9fbf1c", "0x030006f60800000089000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc50000000000000089885ebedefec299b76a448279abd65ede4e9590043ab8b2f80f2c9cc5777085b20000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000073fbd25c3e817dc4b4cd9d00eff6d83dcde2dff60006f5f5ff590df58510293a8846b6954b9b78bd384d88c643e0bd70398581f25ca337ff68147389c03f43a9180da3c8c927f58eec85eb41f0adae79ff06290d723e84553b89ee48ccd7a4abc744e5b19d7bbffa00c5ca3ebd7a6f36ba7ce7c1155b92caa04d6c798bbd5ae0e920d91faff669cfdeea4534d8e3d2a2adc1630a5b30972921ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba8505882ab664ef3c1e0ca10fedc71476ab0a497b9f3223eabbe736ccb424134274a940ee38cca7cfc5f47ce3d36015dad7611067ea1b8da86dae3f26fa770c49cdf17a65e272ebdbb7e2e2741a808afe7c3317d2564661b42b6bf61286f57aaef00befc91bc58aa6166b7bd63b5e94d1959dab0d759522f6dd8ddac52bcb5979d2a38ac5f09808f881f34f9c33afaaa55866c09472fdbb40911d26c3788549316bcefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e05ff07803c614fd03981dd1267c4444aaf81cef32ab8650787465af064f87e17ef8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf892dd2bdc791105c47c5e4d062ccf74970b1bc1ee7863ecd97b93b905a3a20789107f9df97c8e9d3c3725b240176d97eb6f808a67434e0529b202abd3456887106218019f6ec76c6e07f823f58cf328237f2a4cb8a2f55ff869b3523cfdc6f5c93bf085efc41e8016dfff83daeb6454db651de50a974d7ed0915822b7cc513f2b902733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fcdd75ff2b9d81826ed8ba4f14212ad81deae9d1ea07636e802f4ad48b620ad3d0940a2eabc6715a260404d599275eef02fb99a24bba2fa6d2544643f9998c01db46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90006f5f6446b44aa0e1fc983e4098ad023998f80b03c877ee4057725122f477c8e5f442506f5c6577e9ed5cc4c407ddc5bdfc908109e177b2014c10670c5d1b16a253f391c4c3a5fceddca066c574aec821db7df3e68a9a2918d82777521a6a189b5fa84822b3f07cf321435ab731ba4aaf4cce79afdde5633c7b8a426075b1531ab6c9fbf1c", "0x030006f60800000089000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc50000000000000089885ebedefec299b76a448279abd65ede4e9590043ab8b2f80f2c9cc5777085b20000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x5626bc17a2fffa7d267e5d6257501af2fe3846edc46b5350d2195ec44709579f"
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
  code: "0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "ab123458074722797609e27b0d11cd1de628a61caea3ddeeaa675537e6c4868e"
- who: "skylenet:T-01a2bed1-b697-7384-8082-a2de7777a176, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 19 folder 03 on #6034 (comment 8167365860), for claims af3f32414726; the census (CPerezz:census-01a28342) ran the node part. The reader: vt returns 3 validators/threshold 2; path reaches 0x4712e960; replay, owner-only switch and counts match."
  claims: "1a38389fe97f89639ee8044a87b5d6143842870e15bbd8e22470eff3105645b3"
---

## What happens

This Hyperlane module passes messages from Polygon only when two of its three fixed validators sign. 47 token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x4712e96086e3f79da18c32425b2220e82ef9fe28#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x5626bc17a2fffa7d267e5d6257501af2fe3846edc46b5350d2195ec44709579f) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xb58c85c143f2032a77e2c2b08603453eba6c12af#code) accepts no message from Polygon that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 137 for recipient 0xec08fb4647f3f50d1162a578d481266687c60fc5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-733bc1f0-multisig-ism-validators`, `hyperlaneadapter-01dcb90c-hyperlane-ism` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 94 reach this module. 47 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 47 by a setting of the owner's. 40 more rely on it alone and are other kinds of contract, 23 of them provers that pay solvers back: 8 by a setting of the owner's, 32 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 7 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Routes at block 26,690,000: 0xec08fb4647f3f50d1162a578d481266687c60fc5 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
