---
id: contract-c49e8f73-signer-upgrade-only
format: 2
title: "Money put to work in CIAN's strategy stays once three price signers take code"
status: confirmed
severity: HIGH
justification: "Once three signers take real code, invested money can't come out or make them vouch; only the owner's upgrade ends it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  project: cian
  label: 'deployed by CIAN: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba#code
  proxy_of: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbc8adfac2bd3ea38c0742bf893c59248d5e2ac51'
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Upgrade the strategy to signers its owner can replace, before three of the five keys move their accounts to real code."
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notauth
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 6303b1166f
  says: a recovered address outside the list reverts with error 0x03b1166f
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - what
- id: impl
  storage: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000de7480c5fee782411d6cb4119a7b2dbd9af84352'
  says: the proxy runs this implementation
  for:
  - notes
- id: admin
  storage: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000bc8adfac2bd3ea38c0742bf893c59248d5e2ac51'
  says: the proxy's admin is this contract
  for:
  - action
  - justification
- id: paowner
  call: '0xbc8adfac2bd3ea38c0742bf893c59248d5e2ac51'
  fn: owner()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the admin contract's owner, who can upgrade the proxy
  for:
  - action
  - justification
- id: ownercode
  nonce: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: 1815
  says: the upgrade key is a live account that has sent 1,815 transactions
  for:
  - action
- id: expired
  call: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  data: '0x3b151f15'
  reverts_with: Expired price!
  says: the signed price the contract reads has expired at the block
  for:
  - what
- id: empty
  call: '0xaef75578010a9a41ad385fc02b5aa7156f9216bb'
  fn: totalSupply()(uint256)
  is: '0'
  says: the pool this strategy serves has no shares at the block
  for:
  - what
  - whose
- id: vault
  call: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  data: '0xfbfa77cf'
  is: '0x000000000000000000000000aef75578010a9a41ad385fc02b5aa7156f9216bb'
  says: the strategy names this pool as its vault
  for:
  - whose
- id: team
  call: '0xaef75578010a9a41ad385fc02b5aa7156f9216bb'
  fn: name()(string)
  is: CIAN sDAI strategy pool
  says: the pool names CIAN
  for:
  - project
- id: s1
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: signer 0x8bb8f32df04c8b654987daaed53d6b6091e3b774 is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n1
  nonce: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: 0
  says: signer 0x8bb8f32df04c8b654987daaed53d6b6091e3b774 has never sent a transaction
  for:
  - notes
- id: s2
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 73deb22f54738d54976c4c0fe5ce6d408e40d88499
  says: signer 0xdeb22f54738d54976c4c0fe5ce6d408e40d88499 is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n2
  nonce: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: 0
  says: signer 0xdeb22f54738d54976c4c0fe5ce6d408e40d88499 has never sent a transaction
  for:
  - notes
- id: s3
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 7351ce04be4b3e32572c4ec9135221d0691ba7d202
  says: signer 0x51ce04be4b3e32572c4ec9135221d0691ba7d202 is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n3
  nonce: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: 0
  says: signer 0x51ce04be4b3e32572c4ec9135221d0691ba7d202 has never sent a transaction
  for:
  - notes
- id: s4
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 73dd682daec5a90dd295d14da4b0bec9281017b5be
  says: signer 0xdd682daec5a90dd295d14da4b0bec9281017b5be is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n4
  nonce: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: 0
  says: signer 0xdd682daec5a90dd295d14da4b0bec9281017b5be has never sent a transaction
  for:
  - notes
- id: s5
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 739c5ae89c4af6aa32ce58588dbaf90d18a855b6de
  says: signer 0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n5
  nonce: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: 0
  says: signer 0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de has never sent a transaction
  for:
  - notes
- id: "threshold"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  fn: "getUniqueSignersThreshold()(uint8)"
  is: 3
  says: "three of the five must sign each price"
  for: [what, evidence-1, justification, action]
- id: "no-price"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0x3bfaa7e3"
  from: "0x576be7d5f3a6e64bd213c1488595042aa54be6cb"
  reverts_with: "0xe7764c9e"
  says: "a price update without signed prices is refused"
  for: [what, evidence-1, notes]
- id: "other-signers"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0x3bfaa7e344414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001a1ec848430000000200000017022f5dd4f58a8b45d50075af4ed2287a0aefdaaa58ade56bb232b2ef8e1e3e8307f11407fbc209f762a897632ff5fae3d4fc3a65653cf880589347f168568051c44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001a1ec84843000000020000001256bebbcf34134feeafd6b8633d35492abe701e6e6d1e60de3ceb25dbd0687700facb15336a1bd2d13c5661e81d234b7b335d8ec8a3f8d159ef1a21e9fbb0f771c44414900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e10001a1ec84843000000020000001156c66462becb6160f86a438cbb5c4e2df3405e78c082611e8a8071476b0cfb52ec9f9dc6f4da9e8a781b23f79013d006e9b065aa408f0dd908eba13b37222511c777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001a1ec84843000000020000001a91b6f361e75441aff1bd889291a149aafcaae4a1182f9d7c183dbc80b68d30b4f64878bc75c9a78d4477545470044e7e138fec02a25944470ed11abb77aef861b777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001a1ec84843000000020000001bdf4e584bcbd2be6edb5c7d88353391c7425d86f9afaefe064bd612424b74dd2463e2d149a3f33f52e7e5fca33d95a01d9546229b7b2caaf71eac42e678746ef1b777374455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e340e80001a1ec848430000000200000017e0187a9012c98b2e2260667d7550431dfefaef8a9702472bd0a319f32d5ada278e49e7aeee423039dc8ff35e6dcbd1d42e8846cd309ec959cad112f754a953a1c4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001a1ec848430000000200000019bb69c0c7cdd16b7218e78646328388692dd9ed97c0ecae107948bb6bcd8da596484a10c992d039d62ba538bf31593a37f1f0115710c0e09239c20dbaf0c0e041b4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001a1ec84843000000020000001bd7a8ef56cadc96bd5fc315c31beb37a14d4769a96b85d2c5387c4169986e54859ad9594d3eb070798bc060e9004cac016ddaca4a3b1dd2fe4bd86f8ff3067551b4554480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000438558d40001a1ec8484300000002000000184bfe2868402e3f819ca0c6584b6f7a028e3ff0fdf1603b882bd8b907055e724141366d194a42b05722d47252796e5f3c7664378cd3777b30576ce7e2cb5e5b51c0009000000000002ed57011e0000"
  from: "0x576be7d5f3a6e64bd213c1488595042aa54be6cb"
  reverts_with: "0xec459bc0"
  says: "signed by three other keys it is refused: the signer is not authorised"
  for: [what, evidence-1, notes]
- id: "rebalancer"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  fn: "rebalancer(address)(bool)"
  args: ["0x576be7d5f3a6e64bd213c1488595042aa54be6cb"]
  is: true
  says: "this account is a rebalancer of the strategy"
  for: [what, notes]
- id: "caller-gate"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0x3bfaa7e3"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "!caller!"
  says: "another account cannot update the price"
  for: [what, notes]
- id: "redstone"
  source: "0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82"
  file: "contracts/redstone-lib/ERC7412RedstoneFeed.sol"
  line: 40
  has: "0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774"
  says: "another contract names the same first signer in its RedStone price feed"
  for: [justification, notes]
- id: "idle-money"
  call: "0xaef75578010a9a41ad385fc02b5aa7156f9216bb"
  data: "0x00000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xaef75578010a9a41ad385fc02b5aa7156f9216bb":
      code: "0x7f095ea7b3000000000000000000000000c49e8f73689225a644c8744e7be0f1ec610000527f4e82d0ba0000000000000000000000000000000000000000000000056bc75e2d610020527f63100000000000000000000000000000000000000000000000000000000000006100405260006000610044600060007383f20f44975d03b1b09e64809b757c47f942beea5af161009c573d5f5f3e3d5ffd5b7fb6b55f250000000000000000000000000000000000000000000000056bc75e2d610000527f631000000000000000000000000000000000000000000000000000000000000061002052600060006100246000600073c49e8f73689225a644c8744e7be0f1ec4e82d0ba5af1610114573d5f5f3e3d5ffd5b7f2e1a7d4d0000000000000000000000000000000000000000000000056bc75e2d610000527f631000000000000000000000000000000000000000000000000000000000000061002052600060006100246000600073c49e8f73689225a644c8744e7be0f1ec4e82d0ba5af161018c573d5f5f3e3d5ffd5b7f70a08231000000000000000000000000aef75578010a9a41ad385fc02b5aa715610000527f6f9216bb000000000000000000000000000000000000000000000000000000006100205260006000610024600060007383f20f44975d03b1b09e64809b757c47f942beea5af1610204573d5f5f3e3d5ffd5b3d5f5f3e3d5ff3"
    "0x83f20f44975d03b1b09e64809b757c47f942beea":
      stateDiff:
        "0x59e2b55475bb5a04fc8b284a9f787b1c9747453e9c26765584b5d0b0d1209d9a": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"
  is: "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"
  says: "with 100 sDAI given to the pool, it deposits them and draws them back, with no signed price"
  for: [evidence-2, what, notes]
- id: "only-idle"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000056bc75e2d63100000"
  from: "0xaef75578010a9a41ad385fc02b5aa7156f9216bb"
  reverts_with: "insufficient-balance"
  says: "the pool can draw only what lies idle in the strategy"
  for: [what, justification, notes]
- id: "position-e257611f"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0xe257611f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x576be7d5f3a6e64bd213c1488595042aa54be6cb"
  reverts_with: "0xe7764c9e"
  says: "0xe257611f, which works on the position, is refused without signed prices"
  for: [evidence-2, what, justification, notes]
- id: "position-d963bbab"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0xd963bbab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x576be7d5f3a6e64bd213c1488595042aa54be6cb"
  reverts_with: "0xe7764c9e"
  says: "0xd963bbab, which works on the position, is refused without signed prices"
  for: [evidence-2, what, justification, notes]
- id: "position-bf69993d"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0xbf69993d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x576be7d5f3a6e64bd213c1488595042aa54be6cb"
  reverts_with: "0xe7764c9e"
  says: "0xbf69993d, which works on the position, is refused without signed prices"
  for: [evidence-2, what, justification, notes]
- id: "position-434eea55"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0x434eea550000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x576be7d5f3a6e64bd213c1488595042aa54be6cb"
  reverts_with: "0xe7764c9e"
  says: "0x434eea55, which works on the position, is refused without signed prices"
  for: [evidence-2, what, justification, notes]
- id: "position-2f74004f"
  call: "0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba"
  data: "0x2f74004f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x576be7d5f3a6e64bd213c1488595042aa54be6cb"
  reverts_with: "0xe7764c9e"
  says: "0x2f74004f, which works on the position, is refused without signed prices"
  for: [evidence-2, what, justification, notes]
- id: "upgrade"
  call: "0xbc8adfac2bd3ea38c0742bf893c59248d5e2ac51"
  data: "0x99a88ec4000000000000000000000000c49e8f73689225a644c8744e7be0f1ec4e82d0ba000000000000000000000000de7480c5fee782411d6cb4119a7b2dbd9af84352"
  from: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  is: "0x"
  says: "the owner of the admin contract can change the implementation"
  for: [justification, action, notes]
- id: "upgrade-other"
  call: "0xbc8adfac2bd3ea38c0742bf893c59248d5e2ac51"
  data: "0x99a88ec4000000000000000000000000c49e8f73689225a644c8744e7be0f1ec4e82d0ba000000000000000000000000de7480c5fee782411d6cb4119a7b2dbd9af84352"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "caller is not the owner"
  says: "another account cannot"
  for: [justification, notes]
- id: upgrade-key
  code: "0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553"
  is: "empty"
  says: "the upgrade key is a plain account with no code"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c49e8f73, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy to an unverified implementation (0xde7480c5…): a price update needs a signature recovering
    to one of five addresses fixed in the implementation''s code (none has code; all gas forwarded; no ERC-1271);
    only a proxy upgrade by the ProxyAdmin''s owner (a live account) replaces them. Moved fixed-signer MEDIUM ->
    signer-upgrade-only INFORMATIONAL PQ-17 (migration notice; the signers attest prices, no direct call does that).
    Dormant: price expired, the CIAN sDAI strategy pool has no shares. Candidate: who holds the five keys. Refuter
    agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five PUSH20 signers compared after ecrecover (bytecode checks s1-s5), no 1271 or setter; only proxy upgrade by admin owner can replace them"
  claims: "ceb427259fd75d6e86884a132250d97c0d89b3a10f8cdb2164c3247dc63e6c1c"
- who: "skylenet:T-01a2bf91-a1bd-751a-b94e-e060b4bf555c, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five fixed signers, threshold three, compared after ecrecover; no ERC-1271; only admin owner upgrade; idle money exits; all 37 checks match."
  claims: "2845679f4989030c38ce045744f8a6678974174f01ea329190cb1da239fc9623"
related:
- contract-f9dba612-signer-upgrade-only
---

## What happens

The strategy takes a price only when three of five keys, fixed in its code, signed it with ECDSA. If three of those accounts take real code, money already put to work can't come out until the owner upgrades, and nobody else can make them vouch. Idle money still comes out. It was never used.

## Evidence

- The [implementation](https://etherscan.io/address/0xde7480c5fee782411d6cb4119a7b2dbd9af84352#code) maps each recovered signer to one of five fixed addresses and needs three; prices signed by other keys are refused.
- In a simulation, [the strategy](https://etherscan.io/address/0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba#code) gives idle sDAI back without a price; the five functions that work on its position refuse without one.

## Reviewer notes

### Mechanism

Unverified code, read as bytecode and run. updateExchangePrice (0x3bfaa7e3) and five functions without known names read RedStone price packages from the end of the calldata, recover each signature with ecrecover and compare it with five constants (0x8bb8f32d, 0xdeb22f54, 0x51ce04be, 0xdd682dae, 0x9c5ae89c); three must match. Only the vault or a rebalancer such as 0x576be7d5 may call them. The vault's own withdraw(uint256) reads no price and pays only idle sDAI (idle-money, only-idle). No setter for the signers exists; the ProxyAdmin's owner, the plain account 0x8fa9aa69, can upgrade the implementation.

The signers are a set other teams use too: a verified RedStone feed at 0x993b33f7 names the first. So the sender isn't their operator and can't make them vouch: unfixed third-party (patterns.md, PQ-17).

Rated HIGH: money of the pool's holders would be locked for good, and a live owner's upgrade prevents it. What the address holds doesn't set the rating. LOW needs that nothing is locked without the update; the census confirmed this reading on #6005 (2026-12-28).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the ecrecover call forwards all gas.
- Ruled out: an ERC-1271 path for a signer with code: the isValidSignature selector is absent.
- Up to the block the strategy had two transactions, its creation and setVault. Its pool has no shares, and taking a deposit there needs signed prices too.
- No way round the price: each of the five functions was run step by step to its refusal. Up to the price check, the only branches that depend on the caller's arguments are the ones that decode them, and those revert. So no choice of arguments pays out of the position without signed prices.
- Not established: who holds the five keys. A RedStone feed names the first; RedStone hasn't confirmed it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/: the sender isn't the signers' operator. Corrected: three signers stop it, not one. Re-rated from INFORMATIONAL to HIGH after a run of deposit and withdrawal (#5973, #6005).
- 2026-12-28: the open questions were answered or stated as not established, so the card can be confirmed (#6034).
- 2026-12-29: the second Evidence line now names the checks that back it (#6034).
