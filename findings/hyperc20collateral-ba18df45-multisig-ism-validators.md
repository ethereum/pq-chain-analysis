---
id: hyperc20collateral-ba18df45-multisig-ism-validators
format: 2
title: "Hyperlane USDT warp route pays out on two forgeable domain-227 keys"
status: confirmed
severity: MEDIUM
justification: "Forging both domain-227 validator keys releases the collateral; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba18df45758a09647f1902a06807844ea5dd47b4#code
  proxy_of: "0x736f1150203e88e6aba183f216a4a51b6ca12156"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x57f95a94a5a91539f3945f79e96a469591523628"
value:
  usd: 75599
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security module at a post-quantum verifier once one exists, or stop accepting domain-227 transfers."
evidence_level: source
checks:
- id: token
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  fn: wrappedToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the route's token is USDT
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the token is USDT
  for:
  - evidence-3
- id: balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba18df45758a09647f1902a06807844ea5dd47b4'
  is: 75644786125
  says: the route holds about 75,645 USDT
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the route takes messages from Hyperlane's Mailbox
  for:
  - what
  - evidence-1
- id: mailbox-impl
  storage: '0xc005dc82818d67af737725bd4bf75435d065d239'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007b4d881c122a5e61adcffb56a2e3ce9927d53455'
  says: the Mailbox proxy runs 0x7b4d881c, whose source backs the Mailbox check
  for:
  - what
  - evidence-1
  - evidence-2
- id: router-227
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  fn: routers(uint32)(bytes32)
  args:
  - '227'
  is: '0x0000000000000000000000007e942605b5028e3b751dbb5ef8afc5cf85a5a7ed'
  says: the route has a router enrolled on domain 227, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: router-42161
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  fn: routers(uint32)(bytes32)
  args:
  - '42161'
  is: '0x000000000000000000000000b9d49e18c69628c6d6b12ab06f1918c4c4fe9546'
  says: the route has a router enrolled on domain 42161, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: handle
  source: '0x736f1150203e88e6aba183f216a4a51b6ca12156'
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x736f1150203e88e6aba183f216a4a51b6ca12156'
  file: HypERC20Collateral.sol
  line: 78
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a received transfer pays the collateral to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13150
  - 13152
  has: ism.verify(_metadata, _message)
  says: the Mailbox delivers a message only after the recipient's security module verifies it
  for:
  - what
  - evidence-2
- id: ism
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  fn: interchainSecurityModule()(address)
  is: '0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe'
  says: the route's own security module is 0xe6896bbb
  for:
  - what
  - evidence-2
- id: p227-0
  call: '0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000e30000000000000000000000007e942605b5028e3b751dbb5ef8afc5cf85a5a7ed00000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
    - '0x99e055700c437d2127b7b0dd9fb96119a7cd021a'
  - 2
  says: 'module 0xe6896bbb needs 2 of 2 modules: 0xcb0407ec, 0x99e05570'
  for: &id001
  - what
  - evidence-2
- id: p227-1
  call: '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000000e30000000000000000000000007e942605b5028e3b751dbb5ef8afc5cf85a5a7ed00000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is: '0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f'
  says: routing module 0xcb0407ec sends a domain-227 message to 0x69b2fc15
  for: *id001
- id: p227-2
  call: '0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000e30000000000000000000000007e942605b5028e3b751dbb5ef8afc5cf85a5a7ed00000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0xf0f07c7be1cf6ee577c9a71f042a4b59106b94cb'
    - '0x967e0b3bd10d9b7765a2d434f660511aa912b78d'
  - 2
  says: multisig module 0x69b2fc15 needs 2 of its 2 validators
  for:
  - what
  - evidence-2
  - justification
- id: p227-2-code
  bytecode: '0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0x69b2fc15 delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p227-3
  call: '0x99e055700c437d2127b7b0dd9fb96119a7cd021a'
  fn: paused()(bool)
  is: false
  says: pausable module 0x99e05570 is not paused, so it passes
  for:
  - notes
- id: p42161-0
  call: '0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000000010000a4b1000000000000000000000000b9d49e18c69628c6d6b12ab06f1918c4c4fe954600000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
    - '0x99e055700c437d2127b7b0dd9fb96119a7cd021a'
  - 2
  says: 'module 0xe6896bbb needs 2 of 2 modules: 0xcb0407ec, 0x99e05570'
  for: &id002
  - what
  - evidence-2
- id: p42161-1
  call: '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
  fn: route(bytes)(address)
  args:
  - '0x03000000010000a4b1000000000000000000000000b9d49e18c69628c6d6b12ab06f1918c4c4fe954600000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is: '0xcd3441e6fef598fb3e5d9e88ff6bf2632b41be66'
  says: routing module 0xcb0407ec sends a domain-42161 message to 0xcd3441e6
  for: *id002
- id: p42161-2
  call: '0xcd3441e6fef598fb3e5d9e88ff6bf2632b41be66'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000000010000a4b1000000000000000000000000b9d49e18c69628c6d6b12ab06f1918c4c4fe954600000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0x024963f240efd2dc17260e987142dc10ec5d40ff'
    - '0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee'
  - 1
  says: 'module 0xcd3441e6 needs 1 of 2 modules: 0x024963f2, 0x406f0bd6'
  for: *id002
- id: p42161-3
  call: '0x024963f240efd2dc17260e987142dc10ec5d40ff'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000000010000a4b1000000000000000000000000b9d49e18c69628c6d6b12ab06f1918c4c4fe954600000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0x4d966438fe9e2b1e7124c87bbb90cb4f0f6c59a1'
    - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0x57ddf0cd46f31ead8084069ce481507f4305c716'
    - '0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505'
  - 3
  says: multisig module 0x024963f2 needs 3 of its 5 validators
  for:
  - what
  - evidence-2
  - justification
- id: p42161-3-code
  bytecode: '0x024963f240efd2dc17260e987142dc10ec5d40ff'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0x024963f2 delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p42161-4
  call: '0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000000010000a4b1000000000000000000000000b9d49e18c69628c6d6b12ab06f1918c4c4fe954600000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0x4d966438fe9e2b1e7124c87bbb90cb4f0f6c59a1'
    - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0x57ddf0cd46f31ead8084069ce481507f4305c716'
    - '0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505'
  - 3
  says: multisig module 0x406f0bd6 needs 3 of its 5 validators
  for:
  - what
  - evidence-2
  - justification
- id: p42161-4-code
  bytecode: '0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0x406f0bd6 delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p42161-5
  call: '0x99e055700c437d2127b7b0dd9fb96119a7cd021a'
  fn: paused()(bool)
  is: false
  says: pausable module 0x99e05570 is not paused, so it passes
  for:
  - notes
- id: recover-5371942d
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: the multisig code 0x5371942d recovers each validator signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: recover-d4dacca0
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: the multisig code 0xd4dacca0 recovers each validator signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  fn: owner()(address)
  is: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  says: the route's owner 0xa72f2eac can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x736f1150203e88e6aba183f216a4a51b6ca12156'
  file: MailboxClient.sol
  line: 92
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: p137-router
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  fn: routers(uint32)(bytes32)
  args:
  - '137'
  is: '0x000000000000000000000000009ea8abe4ce04ffa4a2b2ec62cbac859fc48b19'
  says: the route has a router enrolled on domain 137, so it accepts transfers from it
  for:
  - what
- id: p137-1
  call: '0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100000089000000000000000000000000009ea8abe4ce04ffa4a2b2ec62cbac859fc48b1900000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
    - '0x99e055700c437d2127b7b0dd9fb96119a7cd021a'
  - 2
  says: 'module 0xe6896bbb needs 2 of 2 modules: 0xcb0407ec, 0x99e05570'
  for:
  - what
  - evidence-2
- id: p137-2
  call: '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
  fn: route(bytes)(address)
  args:
  - '0x030000000100000089000000000000000000000000009ea8abe4ce04ffa4a2b2ec62cbac859fc48b1900000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is: '0x15f0baa0da6d81afbb78fdf9c51586b5fab28403'
  says: routing module 0xcb0407ec sends a domain-137 message to 0x15f0baa0
  for:
  - what
  - evidence-2
- id: p137-3
  call: '0x15f0baa0da6d81afbb78fdf9c51586b5fab28403'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100000089000000000000000000000000009ea8abe4ce04ffa4a2b2ec62cbac859fc48b1900000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0xa87903dbcdc5aae32fbd042586f01a4cd60fba28'
    - '0xbf7c6ae33f41bb8dbd0b41ebceb57dc5879de45f'
  - 1
  says: 'module 0x15f0baa0 needs 1 of 2 modules: 0xa87903db, 0xbf7c6ae3'
  for:
  - what
  - evidence-2
- id: p137-4
  call: '0xa87903dbcdc5aae32fbd042586f01a4cd60fba28'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100000089000000000000000000000000009ea8abe4ce04ffa4a2b2ec62cbac859fc48b1900000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f'
    - '0x12ecb319c7f4e8ac5eb5226662aeb8528c5cefac'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
  - 2
  says: multisig module 0xa87903db needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p137-4-code
  bytecode: '0xa87903dbcdc5aae32fbd042586f01a4cd60fba28'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0xa87903db delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p137-5
  call: '0xbf7c6ae33f41bb8dbd0b41ebceb57dc5879de45f'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100000089000000000000000000000000009ea8abe4ce04ffa4a2b2ec62cbac859fc48b1900000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4'
  is:
  - - '0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f'
    - '0x12ecb319c7f4e8ac5eb5226662aeb8528c5cefac'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
  - 2
  says: multisig module 0xbf7c6ae3 needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p137-5-code
  bytecode: '0xbf7c6ae33f41bb8dbd0b41ebceb57dc5879de45f'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0xbf7c6ae3 delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p137-6
  call: '0x99e055700c437d2127b7b0dd9fb96119a7cd021a'
  fn: paused()(bool)
  is: false
  says: pausable module 0x99e05570 is not paused, so it passes
  for:
  - notes
- id: g-domains
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  fn: domains()(uint32[])
  says: the route enrolls 4 origin domains
  is:
  - '42161'
  - '10'
  - '137'
  - '227'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-delay
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: getMinDelay()(uint256)
  says: the route owner 0xa72f2eac is a timelock with a delay of 24 hours
  is: 86400
  for:
  - notes
- id: g-admin-owner
  call: '0x57f95a94a5a91539f3945f79e96a469591523628'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0xa72f2eac, which can upgrade the route
  is: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  for:
  - notes
- id: g-routing-owner
  call: '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
  fn: owner()(address)
  is: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  says: the route's own routing module 0xcb0407ec is owned by the same timelock, which can repoint any origin
  for:
  - notes
- id: g-pauser
  call: '0x99e055700c437d2127b7b0dd9fb96119a7cd021a'
  fn: owner()(address)
  is: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  says: the pausable module 0x99e05570 is owned by 0xd9f45537, which can pause it
  for:
  - notes
- id: g-pauser-threshold
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getThreshold()(uint256)
  is: 2
  says: the pauser 0xd9f45537 is a Safe needing 2 signatures
  for:
  - notes
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the route's own module sends domains 227 and 137 to ECDSA multisigs needing two keys behind an unpaused gate; handle pays USDT held; a one-day timelock owns it."
  claims: "4c87005acd83aa12b23341496c907fa550963f93bc53191c304934b515eaaa90"
related: []
---

## What happens

This Hyperlane warp route holds about 75,645 USDT as collateral and pays it to the recipient of a transfer message. Its own module passes a domain-227 message when both of 2 validators sign with ECDSA, and a domain-42161 one when 3 of 5 do, so two forged keys can release it.

## Evidence

- The [route](https://etherscan.io/address/0x736f1150203e88e6aba183f216a4a51b6ca12156#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has routers enrolled on four origins, domains 227 and 42161 among them.
- Its own module sends domain 227 to [a 2-of-2 multisig](https://etherscan.io/address/0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f) behind a pause gate, checking [ECDSA](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) signatures.
- It holds about 75,645 [USDT](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xba18df45758a09647f1902a06807844ea5dd47b4).

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and the collateral transfer pays them from the route's balance. Paths: domain 227: 0xe6896bbb (2 of 2), 0xcb0407ec (routing), 0x69b2fc15 (2-of-2 multisig), 0x99e05570 (gate, passes); domain 42161: 0xe6896bbb (2 of 2), 0xcb0407ec (routing), 0xcd3441e6 (1 of 2), 0x024963f2 (3-of-5 multisig), 0x406f0bd6 (3-of-5 multisig), 0x99e05570 (gate, passes). The pause gate 0x99e05570 (unverified; its dispatcher has pause, unpause and paused) reads not paused. Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0xa72f2eac can set another security module, which is the fix once a post-quantum verifier exists. Guards: the route, its proxy admin and its routing module 0xcb0407ec belong to a timelock with a one-day delay; the pause gate 0x99e05570 belongs to a Safe needing 2 signatures. The path does not use the Mailbox default. The path is live.

### Checks

- eth_getCode at block 26,590,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x736f1150203e88e6aba183f216a4a51b6ca12156
- EIP-1967 admin slot at block 26,590,000: 0x57f95a94a5a91539f3945f79e96a469591523628
- Sourcify/Blockscout/Routescan for 0xba18df45758a09647f1902a06807844ea5dd47b4: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x736f1150203e88e6aba183f216a4a51b6ca12156: verified, name HypERC20Collateral
- value at block 26,590,000: 0.00 ETH + 2 priced tokens = $75,599
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- Neither validator set (2-of-2 on domain 227, 3-of-5 on domain 42161) has a card of its own, so related stays empty.
- The other two origins were read the same way: Polygon (137) also passes on two keys, 2 of 3 at 0xa87903db; Optimism needs four.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read the other two origins: Polygon also passes on two keys; the card's two-key claim stands. Guards read (checks g-*). Confirmed.
