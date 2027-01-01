---
id: contract-5016fe59-fixed-signer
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
  address: "0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  name: StaticMerkleRootMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91#code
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
  args: ['0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  call: '0x1f6327208f6b682deb1de14b2faf52804ed69692'
  fn: getData(bytes32)(bytes)
  args: ['0x4b80742de2bf82acb3630000a3f6b9c3c1d2b2d49e8fa8abca49c4286150b525']
  is: '0x00000000000000000000000000000000000000000000000000000000007f3f06'
  at: 26700000
  says: "the route's owner is a Universal Profile that lets the Safe 0xa3f6b9c3 make any call in its name (the permission bits 0x400 and 0x800)"
  for: [justification, action, notes]
- id: actor-threshold
  call: '0xa3f6b9c3c1d2b2d49e8fa8abca49c4286150b525'
  fn: getThreshold()(uint256)
  is: '1'
  at: 26700000
  says: "that Safe acts on one owner's approval"
  for: [justification, action, notes]
- id: actor-owners
  call: "0xa3f6b9c3c1d2b2d49e8fa8abca49c4286150b525"
  fn: "getOwners()(address[])"
  is: ["0x0dfed68613a8a99ae14e3550c2f8c34311079584"]
  at: 26700000
  says: "the Safe has 1 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xe0c2e4f894d4cd33626e33b24582559f3156e1ab"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0c2e4f894d4cd33626e33b24582559f3156e1ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0c2e4f894d4cd33626e33b24582559f3156e1ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007192d55c88f1b5b0e00fe9189db721981bbde37b"
  at: 26700000
  says: "for a message from LUKSO, 0x5777ee08 hands the check to 0x7192d55c"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x7192d55c88f1b5b0e00fe9189db721981bbde37b"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0c2e4f894d4cd33626e33b24582559f3156e1ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005016fe59fa8d2d96687eb9b4a552e09fbd0d9c9100000000000000000000000059d94f3e44dacf6d62977838d1db93383dbfd455"
  at: 26700000
  says: "0x7192d55c wants one of its two modules, 0x5016fe59 among them"
  for: [evidence-3, what, justification]
- id: money-holds-e0c2e4-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe0c2e4f894d4cd33626e33b24582559f3156e1ab"]
  is: "20929259864"
  at: 26700000
  says: "the route 0xe0c2e4f8 holds 20,929.2599 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xe0c2e4f894d4cd33626e33b24582559f3156e1ab"
  data: "0x0e72cc060000000000000000000000005016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  from: "0x1f6327208f6b682deb1de14b2faf52804ed69692"
  is: "0x"
  at: 26700000
  says: "the owner of the route 0xe0c2e4f8 names another module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xe0c2e4f894d4cd33626e33b24582559f3156e1ab"
  data: "0x0e72cc060000000000000000000000005016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x101ce77261245140a0871f9407d6233c8230ec47", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  has: "000000000000000000000000101ce77261245140a0871f9407d6233c8230ec47000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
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
  call: "0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000062200d92df6bb7ba89ce4d6800110450f94784e0000093500613dad66af74ac4dba77903dd69de5dfa4d4ae5433b3af5ea9fc4bd7ead7cebfb91d47b6fe4127512fd61f616a359e79edbe2964891f06e302da453a93423670ab7baf2da48bbc72e115d30ecfbb0f8d75272ec0950cb6d5f98b1d602da954cb2f84ef6a1193d9ec5e41c2ec9882b03c3840b4a092ccae35d7e6c16af7ee5a21ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba854f1f3d0e4346ced00b782a6d029cf57e2a219bfd4b6fda40efcd2e4bc8b29c4d80d925cd6b9066447c61be1bc048eb58c1762971b0ec5a3b12069f0f303d8f09887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a1968ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f831bac10141bb64cdef7bf0381f4a3e764f19c3867cf66c130b9aff71488f204d1cefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5be7aa1d403ca38ea46d70b32168834d412bb6193c68e0c03843fbc990840e4343490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000936716e5fcdbf686484e2902bad89c70a337832221466d6d641b733e240b69b6d52713ca67b99b9ec2e5695681580071060f01e0e5dc3d4e9dd279283b9b79d11161b7493226bdc70090553b793c5276b4aca4a2877df4ed4277376e33e28f6ebebca6f0665a3b25c8a809ceb526e30383969074129d48a24908cc5b741ec07c711791b", "0x03000009360000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab0598000000000000000000000000ce069f944c6f7c6bd76f7db83408755968426f1c0000000000000000000000000000000000000000000000867cba7eb2c611ae9a"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000062200d92df6bb7ba89ce4d6800110450f94784e0000093500613dad66af74ac4dba77903dd69de5dfa4d4ae5433b3af5ea9fc4bd7ead7cebfb91d47b6fe4127512fd61f616a359e79edbe2964891f06e302da453a93423670ab7baf2da48bbc72e115d30ecfbb0f8d75272ec0950cb6d5f98b1d602da954cb2f84ef6a1193d9ec5e41c2ec9882b03c3840b4a092ccae35d7e6c16af7ee5a21ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba854f1f3d0e4346ced00b782a6d029cf57e2a219bfd4b6fda40efcd2e4bc8b29c4d80d925cd6b9066447c61be1bc048eb58c1762971b0ec5a3b12069f0f303d8f09887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a1968ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f831bac10141bb64cdef7bf0381f4a3e764f19c3867cf66c130b9aff71488f204d1cefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5be7aa1d403ca38ea46d70b32168834d412bb6193c68e0c03843fbc990840e4343490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000936716e5fcdbf686484e2902bad89c70a337832221466d6d641b733e240b69b6d52713ca67b99b9ec2e5795681580071060f01e0e5dc3d4e9dd279283b9b79d11161b7493226bdc70090553b793c5276b4aca4a2877df4ed4277376e33e28f6ebebca6f0665a3b25c8a809ceb526e30383969074129d48a24908cc5b741ec07c711791b", "0x03000009360000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab0598000000000000000000000000ce069f944c6f7c6bd76f7db83408755968426f1c0000000000000000000000000000000000000000000000867cba7eb2c611ae9a"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x994c969bb6e8fe3cbfe6a8a4aaab02ad57bdc1520a139bb750eb4798170772a0"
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
  code: "0x101ce77261245140a0871f9407d6233c8230ec47"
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
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  claims: "bdd0f97a52ac0db94f92552626ac3b6d643e506c590a667071e50a561e16ff83"
- who: "skylenet:T-01a2bf16-75a5-750a-9101-17ab179dd4f3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 23 folder 03 on #6034 (comment 8169168698), for claims 6f4a069e3ded; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match: 3 validators/threshold 2, 8 reach (7 token + 1 other), UP\u2192Safe 1/1 can switch, 20,929.2599 USDC."
  claims: "14ed6f687247a2bb486d25f94f9c6f9bec9efbd23b9eb92515da232ee714d6ed"
---

## What happens

This Hyperlane module passes messages from LUKSO only when two of its three fixed validators sign. Seven token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x994c969bb6e8fe3cbfe6a8a4aaab02ad57bdc1520a139bb750eb4798170772a0) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xe0c2e4f894d4cd33626e33b24582559f3156e1ab#code) accepts no message from LUKSO that this module's validators have not signed; a live owner can point the check at another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 42 for recipient 0xc210b2cb65ed3484892167f5e05f7ab496ab0598. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 8 reach this module. 7 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 7 by a setting of the owner's. 1 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,548,394.
- Routes at block 26,690,000: 0xc210b2cb65ed3484892167f5e05f7ab496ab0598 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: the switching Safe's owner read (#6034).
