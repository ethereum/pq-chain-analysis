---
id: contract-024963f2-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x024963f240efd2dc17260e987142dc10ec5d40ff#code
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
  args: ['0x024963f240efd2dc17260e987142dc10ec5d40ff']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-proposer
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b']
  is: 'true'
  at: 26700000
  says: "a Safe may schedule the change in the timelock that owns the route"
  for: [justification, action, notes]
- id: actor-executor
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63', '0x0000000000000000000000000000000000000000']
  is: 'true'
  at: 26700000
  says: "anyone may execute it after the delay"
  for: [justification, action, notes]
- id: actor-delay
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: getMinDelay()(uint256)
  is: '86400'
  at: 26700000
  says: "the timelock's delay, 24 hours"
  for: [justification, action, notes]
- id: actor-safe-threshold
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the proposer is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-safe-owners
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getOwners()(address[])
  is: ["0x6c3c260e03f12cf3996f511cdc6f6871c429c613", "0xe8ee742a454a5ea53c19b3e68790ee602be2e17b", "0xe94af0a0c085d40a2a2e7e928ebdd5600181495c"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  at: 26700000
  says: "0xe6896bbb wants two of its two modules, 0xcb0407ec among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000cd3441e6fef598fb3e5d9e88ff6bf2632b41be66"
  at: 26700000
  says: "for a message from Arbitrum, 0xcb0407ec hands the check to 0xcd3441e6"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xcd3441e6fef598fb3e5d9e88ff6bf2632b41be66"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff000000000000000000000000406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee"
  at: 26700000
  says: "0xcd3441e6 wants one of its two modules, 0x024963f2 among them"
  for: [evidence-3, what, justification]
- id: money-holds-ba18df-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xba18df45758a09647f1902a06807844ea5dd47b4"]
  is: "90147586125"
  at: 26700000
  says: "the route 0xba18df45 holds 90,147.5861 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc06000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff"
  from: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc06000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4d966438fe9e2b1e7124c87bbb90cb4f0f6c59a1", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x57ddf0cd46f31ead8084069ce481507f4305c716", "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  has: "0000000000000000000000004d966438fe9e2b1e7124c87bbb90cb4f0f6c59a10000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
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
  call: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000748040afb89b8fdbb992799808215419d36a09302abf29210fdcd9e6f1a7ffb38a1ebd934157d2a4bfdad4eac4ba7eda834b3f920026755ecb448f6ae1fea0e0037c902a7407c94efb38746dfccde379be871b63d846434d3fcde501c8fde9cf29faa39087a6c152a4c84807d10bef58ecebc9141f35429e1ca1ad02ce079f0edc9a002289f0eebbbda044662edda1cb9f97f5d80598ac1ff96008b7b16da2c494d5d92d506c1fce277b405679b3370ee7bcacb226521386121b8c8dc41d6c4d7f149736618a85f37b1499ffd41e7650020e2c59441e1a93262a152fd27f1edcc16ed5201772cbbbdd1d2bf69d8958e731979f5ad294ec0e47231b", "0x030026758f0000a4b1000000000000000000000000aafc7f24a11c68bd3b9308f4db946eaf0d499cc700000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fcdb2c73f5c1db5f87388c134419ce2309a24cb65b855f52005110b5f838afffca000000000000000000000000000000000000000000000000000000000000a4b100000000000000000000000062abc1b634a5e87972e0d50e1e58021eb7ba42e84b61569d20e738f2486a64f8ea5069e651d1bbdd268e8438d8db43b58f1392de00000000000000000000000030a538effd91acefb1b12ce9bc0074ed18c9dfc90000000000000000000000007626684264c4f2c15df9544f515aa4153398a22f0000000000000000000000007626684264c4f2c15df9544f515aa4153398a22f00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000a968163f0a57b4186a000000000000000000000000000000000000000000000000000000000000000dd"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000748040afb89b8fdbb992799808215419d36a09302abf29210fdcd9e6f1a7ffb38a1ebd934157d2a4bfdad4eac4ba7eda834b3f920026755ecb448f6ae1fea0e0037c902a7407c94efb38746dfccde379be871b63d846434d3fcde501c8fde9cf28faa39087a6c152a4c84807d10bef58ecebc9141f35429e1ca1ad02ce079f0edc9a002289f0eebbbda044662edda1cb9f97f5d80598ac1ff96008b7b16da2c494d5d92d506c1fce277b405679b3370ee7bcacb226521386121b8c8dc41d6c4d7f149736618a85f37b1499ffd41e7650020e2c59441e1a93262a152fd27f1edcc16ed5201772cbbbdd1d2bf69d8958e731979f5ad294ec0e47231b", "0x030026758f0000a4b1000000000000000000000000aafc7f24a11c68bd3b9308f4db946eaf0d499cc700000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fcdb2c73f5c1db5f87388c134419ce2309a24cb65b855f52005110b5f838afffca000000000000000000000000000000000000000000000000000000000000a4b100000000000000000000000062abc1b634a5e87972e0d50e1e58021eb7ba42e84b61569d20e738f2486a64f8ea5069e651d1bbdd268e8438d8db43b58f1392de00000000000000000000000030a538effd91acefb1b12ce9bc0074ed18c9dfc90000000000000000000000007626684264c4f2c15df9544f515aa4153398a22f0000000000000000000000007626684264c4f2c15df9544f515aa4153398a22f00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000a968163f0a57b4186a000000000000000000000000000000000000000000000000000000000000000dd"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xfc82c8a7425e27ac54a915ddc456971480c94a9b2983ee853bb76a657ae54423"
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
  code: "0x4d966438fe9e2b1e7124c87bbb90cb4f0f6c59a1"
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
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x57ddf0cd46f31ead8084069ce481507f4305c716"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"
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
  claims: "8d8270c9cbb134ccf71179953a8e0c3889ca8fdb8adb98a27cb9a8331c9f4f4f"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 10 folder 21 on #6034 (comment 8165540534), for claims 1aad538e2629; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match 3/5 threshold, route path, timelock owner and delivered message."
  claims: "d6cb73a1c8c5cb256dc450a794cac51f1a1955a4b42cabb06b777dd51a0e4487"
---

## What happens

This Hyperlane module passes messages from Arbitrum only when three of its five fixed validators sign. Five token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x024963f240efd2dc17260e987142dc10ec5d40ff#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xfc82c8a7425e27ac54a915ddc456971480c94a9b2983ee853bb76a657ae54423) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xba18df45758a09647f1902a06807844ea5dd47b4#code) accepts no message from Arbitrum that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 42161 for recipient 0xe0d19eb19dbefe967a41ff7b650434b1c85011fc. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-ba18df45-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 6 reach this module. 5 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 5 by a setting of the owner's. 1 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds nothing itself.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,268,891.
- Routes at block 26,690,000: 0xe0d19eb19dbefe967a41ff7b650434b1c85011fc name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
