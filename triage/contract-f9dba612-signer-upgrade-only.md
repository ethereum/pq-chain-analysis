---
id: contract-f9dba612-signer-upgrade-only
format: 2
title: "Holders' money stays in a strategy once three price signers take real code"
status: candidate
severity: HIGH
justification: "Once three signers take real code, holders' money can't come out or make them vouch; only the owner's upgrade ends it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9dba61260527724d567abbab573e751bf26cc7c#code
  proxy_of: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  copies: 1
  upgradeable: 'yes'
  admin: '0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62'
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Upgrade the strategy and its vault to a price check whose signers the owner can replace, before the signers' keys migrate."
evidence_level: executed
checks:
- id: actor
  code: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: empty
  says: "the proxy admin's owner is a plain key"
  for: [justification, notes]
- id: key1
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: the implementation embeds the first signer key as a constant
  for:
  - evidence-1
  - what
- id: key2
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 7351ce04be4b3e32572c4ec9135221d0691ba7d202
  says: the implementation embeds the second signer key as a constant
  for:
  - evidence-1
  - what
- id: key3
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 739c5ae89c4af6aa32ce58588dbaf90d18a855b6de
  says: the implementation embeds the third signer key as a constant
  for:
  - evidence-1
  - what
- id: idx1
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: '0'
  says: the first key is an authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: idx2
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: '2'
  says: the second key is an authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: idx3
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: '4'
  says: the third key is an authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: '0xec459bc00000000000000000000000000000000000000000000000000000000000000001'
  says: any other address is refused as a signer
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getUniqueSignersThreshold()(uint8)
  is: '3'
  says: three distinct signers are required
  for:
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  says: the proxy runs the implementation that embeds the keys
  for:
  - justification
  - what
- id: admin
  call: '0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62'
  fn: getProxyAdmin(address)(address)
  args:
  - '0xf9dba61260527724d567abbab573e751bf26cc7c'
  is: '0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62'
  says: the ProxyAdmin controls this proxy
  for:
  - what
- id: adminowner
  call: '0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62'
  fn: owner()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the ProxyAdmin's owner is that plain account
  for:
  - action
  - justification
  - what
- id: key4
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 73deb22f54738d54976c4c0fe5ce6d408e40d88499
  says: the implementation embeds signer 0xdeb22f54
  for:
  - evidence-1
  - what
- id: key5
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 73dd682daec5a90dd295d14da4b0bec9281017b5be
  says: the implementation embeds signer 0xdd682dae
  for:
  - evidence-1
  - what
- id: idx4
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: '1'
  says: 0xdeb22f54 is authorised signer 1
  for:
  - evidence-1
  - justification
  - what
- id: idx5
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: '3'
  says: 0xdd682dae is authorised signer 3
  for:
  - evidence-1
  - justification
  - what
- id: "unwind"
  tx: "0xa4dd98402b0655b241519d44ad149b04bfbd8aead2211df8dc849efa80ae8a9d"
  to: "0xd6ba694d459cf4aa73989d4c4d74447275810f20"
  ok: true
  says: "the rebalancer took sDAI out of the position, with signed prices"
  for: [what, evidence-2, notes]
- id: "unwind-then"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  data: "0xa730c6e1000000000000000000000000000000000000000000000022a3e815816a45e0060000000000000000000000000000000000000000000000000dada587061a319400000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000001040d503988ae63a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a8e449022e0000000000000000000000000000000000000000000000000dada587061a31940000000000000000000000000000000000000000000000001040d503988ae63a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000109830a1aaad605bbf02a9dfa7b0b92ec2fb7daa95534ecf00000000000000000000000000000000000000000000000044414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5f59301942ad045c000000020000001ade64267150af6271a8ddd9e5e70d120b1e03bffcfb0a46973a86fcaad938d9861161f84be39bed7f410ed968d45a7c5f8a2d5efe8330abd5635e8b20b9bab331b44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5f59301942ad045c000000020000001c99eca888e53576f1bc3f632f3da722e3d35e8ced0bacf6d21120895a1555f6e6c1cce529ef49f587a3daca0e383361e6897667c78d9014f6702917e5f004ca11c44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5f59301942ad045c000000020000001d841a67f71f1524d14c2407da9f2e75b9e578a2ca8482f29f130824b890041032c4de8fdf47ec644a213d9dfbd738920bb0f4c413e51f55cbe81895ba451b7fe1b77737445544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f91dc113401942ad045c000000020000001222a64f61017de78a508cf30b86d81b7b88bf77aad25d458352484d266b7791f0b827c6e4eaddf1b7e366c2e83bd834ff5d0471b2753c76cd9b0b5f6a185f47d1b77737445544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f91dc113401942ad045c000000020000001af22a3f5e94c8ec4ddb1c38ac2dbcffbbae32c903415b944c26595ba6dccbe3e6f631e677810805f0dc50eae8733a69d969f92334f155b9ef616f4de87f4205b1b77737445544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f91dc113401942ad045c000000020000001c1df7fffcbf9b969e9a694f362e85c42e195a32c7e46f0258e85c43c6449fef65402bf39384bfc6c0d0f2443f7aa504cfc1e6092bf887ae2b8bb3152d34e63831c4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000506dd3965001942ad045c000000020000001077d2074fb70144fa249f8a7ad7e2b220c920db891a465f58a7d62d704267f780e9961893e16f33109cf805aac2a19cbb73048cd394f641e438582276e2433441c4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000506dd3965001942ad045c000000020000001eb26b611337c3c23642d63a94d9735cee7e98ba4d9c925f48a52ba44566f2b5d2b7add311f4cf068612232b6c0fa37992a95b0eedb7635a18457d2a045a073ec1b4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000506dd3965001942ad045c0000000200000011e1082843082b9f608d8f47e857c24ac54c84675177055d67d9498ab72b141c62ea534d7102a8ab2ef449d4f722ba28df3c374308e2fd09a3c3a1733a02a8f7d1b00093137333538383530393131353223302e332e362372656473746f6e652d7072696d6172792d70726f64000029000002ed57011e0000"
  from: "0xd6ba694d459cf4aa73989d4c4d74447275810f20"
  at: 21542113
  is: "0x"
  says: "one block earlier the same call on the strategy goes through"
  for: [evidence-2, notes]
- id: "unwind-other-signers"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  data: "0xa730c6e1000000000000000000000000000000000000000000000022a3e815816a45e0060000000000000000000000000000000000000000000000000dada587061a319400000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000001040d503988ae63a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a8e449022e0000000000000000000000000000000000000000000000000dada587061a31940000000000000000000000000000000000000000000000001040d503988ae63a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000109830a1aaad605bbf02a9dfa7b0b92ec2fb7daa95534ecf00000000000000000000000000000000000000000000000044414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001942ad06cd0000000200000018ba9649d174db092a52419c782799b4359300152247501802385358edc42d1eb25dd907c5fe6a6167e92e02f80f595db483afc15167c58ecc7ed8a22fa15fabc1c44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001942ad06cd0000000200000019921d287d64a1a52a8b5eb39fb7aa7d04b0b1ff5e6561c5f0118d57954fbf45d34beb2839465b4a91f4e252ed791a4648e5af423f32f79469de0e5c71ec991861c44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001942ad06cd0000000200000019455333339cbba896df2277f5558817aaed97da0d1b33d44cc2f8a5a22b25d2639c984e50bb5e5da9851d9783c9e974de4627beb7864b856ce5f9a5cb8eb05b61c777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001942ad06cd000000020000001fc47ab9884cd6c7b941c8532d76b0b096955597b6a796a2a280e155e36c18bb31ffce9546c1d9cc4cfb58e1ca3c19e0dd6ce701539186c8a01dc090eea28c9a11b777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001942ad06cd0000000200000011448f95597c6aa6df731b2c3057056de32eefb0986fbaf5a20024dc2ecb040db0138b4fd422937f239bec1a1af1f7b8020cb0416bde7971017cdbe0eaac0d6ca1c777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001942ad06cd000000020000001df01ace114bec710be8f15753e7a2ebae09da48d2d867d7558a5402307ae5a686dcc7661a28d6cbe9270593d82376b4d2277f27de0f10bdc8a9cdd01cb9b7f561c4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001942ad06cd0000000200000016dc426ed1bea1eea5ef5cbe9e7a3d0fd91a3640fb8970c2cb96137f30c1cbc277787879fdaa5262f5fc3b425d6317b0438c44af6ef9d276e5dffe23527eb00411b4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001942ad06cd000000020000001114165543593ca57f3973efe9e34a25fd9a1d8c4505b65a0c99c4c2121bc51fc72dd62848f6aee4aee1d6a94cdf2cded72ec1a15c7ebc5351b6f179033d94e301b4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001942ad06cd0000000200000013a9c25ad52eda6a24f90fc5487a94daff7c9ae023ae32b9d29b13f2a3a81f47c17bcfb522c0d5b91ccbc2f2db42364ca119ed6cbe6a27311c3085d8947938a731c0009000000000002ed57011e0000"
  from: "0xd6ba694d459cf4aa73989d4c4d74447275810f20"
  at: 21542113
  reverts_with: "0xec459bc0"
  says: "with prices signed by three other keys it is refused: the signer is not authorised"
  for: [what, evidence-2, justification]
- id: "unwind-no-price"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  data: "0xa730c6e1000000000000000000000000000000000000000000000022a3e815816a45e0060000000000000000000000000000000000000000000000000dada587061a319400000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000001040d503988ae63a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a8e449022e0000000000000000000000000000000000000000000000000dada587061a31940000000000000000000000000000000000000000000000001040d503988ae63a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000109830a1aaad605bbf02a9dfa7b0b92ec2fb7daa95534ecf000000000000000000000000000000000000000000000000"
  from: "0xd6ba694d459cf4aa73989d4c4d74447275810f20"
  reverts_with: "0xe7764c9e"
  says: "without signed prices it is refused"
  for: [what, evidence-2, justification]
- id: "rebalancer"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  fn: "rebalancer()(address)"
  is: "0xd6ba694d459cf4aa73989d4c4d74447275810f20"
  says: "the strategy takes these calls from one rebalancer"
  for: [what, notes]
- id: "caller-gate"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  data: "0x3bfaa7e3"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "!caller!"
  says: "another account cannot update the price"
  for: [notes]
- id: "rebalancer-owner"
  call: "0xd6ba694d459cf4aa73989d4c4d74447275810f20"
  fn: "owner()(address)"
  is: "0x576be7d5f3a6e64bd213c1488595042aa54be6cb"
  says: "its owner is not one of the five signers"
  for: [notes]
- id: "serves"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  fn: "vault()(address)"
  is: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  says: "the strategy serves this vault"
  for: [what, whose, notes]
- id: "shares"
  call: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  fn: "totalSupply()(uint256)"
  is: "227122635897529296209"
  says: "holders have about 227 shares of it"
  for: [what, whose, notes]
- id: "position"
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  data: "0xbf92857c000000000000000000000000f9dba61260527724d567abbab573e751bf26cc7c"
  is: "0x0000000000000000000000000000000000000000000000000000000a899546d9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"
  says: "Spark counts about $452.58 of collateral for the strategy, and no debt"
  for: [notes]
- id: "redstone"
  source: "0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82"
  file: "contracts/redstone-lib/ERC7412RedstoneFeed.sol"
  line: 40
  has: "0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774"
  says: "another contract names the same first signer in its RedStone price feed"
  for: [notes]
- id: "vault-asks"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000056bc75e2d63100000"
  from: "0x88508306e43fce43f7f2c1e7d73c88cf6a523f6c"
  reverts_with: "insufficient-balance"
  says: "the vault can draw only the sDAI the strategy holds itself, not the position"
  for: [what, notes]
- id: "upgrade"
  call: "0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62"
  data: "0x99a88ec4000000000000000000000000f9dba61260527724d567abbab573e751bf26cc7c000000000000000000000000108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749"
  from: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  is: "0x"
  says: "that owner can change the strategy's implementation"
  for: [justification, what, action, notes]
- id: "upgrade-other"
  call: "0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62"
  data: "0x99a88ec4000000000000000000000000f9dba61260527724d567abbab573e751bf26cc7c000000000000000000000000108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "caller is not the owner"
  says: "another account cannot"
  for: [justification, notes]
- id: "initializer"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  data: "0x73f36f71000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  reverts_with: "contract is already initialized"
  says: "the function 0x73f36f71 is the initializer, and it ran already"
  for: [justification, notes]
- id: "owner-fee"
  call: "0xf9dba61260527724d567abbab573e751bf26cc7c"
  data: "0xc69bebe40000000000000000000000008fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  from: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  reverts_with: "insufficient-balance"
  says: "the owner's change of the fee receiver pays the fee from sDAI the strategy holds itself, and fails when that is too little"
  for: [justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9dba612, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/evidence-1/justification: five authorised signers (0x8bb8..,0xdeb2..,0x51ce..,0xdd68..,0x9c5a..)
    with threshold 3; prices stop only if three of the five move to code, not one. (the card was edited after this
    answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy of the unverified RedStone-signed vault 0x108a0cc4: signed price data needs 3 of 5 authorised
    signers whose keys are embedded in the implementation (getAuthorisedSignerIndex returns 0-4 for them and reverts
    for others; threshold 3), all plain; an upgrade through ProxyAdmin 0x019aa9b2 (owned by a plain account) can
    replace them. Moved from fixed-signer to signer-upgrade-only, INFORMATIONAL PQ-17. The refuter''s objection
    is corrected: the card names all five signers and says signed prices stop once three of them move to real code.
    Stays a candidate with its questions. Holds about $18 in sDAI. (Settled again after a notes-only resubmission.)'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show the five signer keys are constants in the implementation, the lookup maps only them, the threshold is 3, and only the ProxyAdmin upgrade replaces them"
  claims: "d8769e4ae7579282f786756c9d739962d50d8f31bd4e7a8fb086da515c3c6f56"
related:
- contract-c49e8f73-signer-upgrade-only
---

## What happens

This strategy holds a lending position for a vault's holders. Its rebalancer takes money out only with prices that three of five keys, fixed in the code, signed with ECDSA. If three of those accounts take real code, the money stays there until the owner upgrades. Holders can't make a signer vouch.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749#code) embeds the five signer keys; the proxy authorises those and refuses any other.
- [The rebalancer took money out](https://etherscan.io/tx/0xa4dd98402b0655b241519d44ad149b04bfbd8aead2211df8dc849efa80ae8a9d) with signed prices; without them, or signed by other keys, the strategy refuses.

## Reviewer notes

### Mechanism

Unverified code, read as bytecode and run. The functions 0xa730c6e1 (takes sDAI out of Spark), 0x016baf63, 0xb3ff7a35 and updateExchangePrice read RedStone price packages from the end of the calldata: each is recovered with ecrecover, mapped to one of five constants (0xec459bc0 if none) and counted to three. The rebalancer 0xd6ba694d sends them, for the plain account 0x576be7d5. The signers are a set other teams use too: a verified RedStone feed at 0x993b33f7 names the first. So the sender isn't their operator and can't make them vouch.

Who loses: the holders of vault 0x88508306, which this strategy serves. Their money is the Spark position, about $452.58 at the block; the card's value counts only what the address holds itself. No setter changes a signer. ProxyAdmin 0x019aa9b2, owned by the plain account 0x8fa9aa69, can upgrade the implementation: unfixed third-party (patterns.md, PQ-17).

Rated HIGH: people who did nothing would have funds locked for good, and a live owner's upgrade prevents it. The vault checks the same signers on its own and needs its own upgrade.

### Checks

- Whose keys: RedStone's data service, by the verified feed that names the first; RedStone hasn't confirmed it. The card needs only that the sender isn't one of them.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored, replaceable signer set: the keys are constants in the bytecode and the lookup reverts for any other address.
- The two runs at block 21,542,113 use the state before the transaction shown; the refusal without prices is at the card's block.
- Other ways out: the vault's withdraw(uint256) on the strategy pays only sDAI already there, about $18, and stops above it. The owner's functions change an address (the vault, the rebalancer, the flash-loan helper), a ratio or a rate, or pay the fee from that loose sDAI; run from the owner, none takes money out of Spark. The code names Spark's withdraw once. 0x73f36f71 is the initializer, which already ran.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: the sender isn't the signers' operator and the vault's holders lose (#5973).
- 2026-12-29: the question on who holds the signer keys is closed: the card doesn't rest on it (#6034).
- 2026-12-29: checks added for who can upgrade and for the initializer and the owner's fee function (batch 35, #6034).
