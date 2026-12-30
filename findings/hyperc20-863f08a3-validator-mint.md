---
id: hyperc20-863f08a3-validator-mint
format: 2
title: Forged Hyperlane validator signatures mint NES on Ethereum
status: confirmed
severity: MEDIUM
justification: Two forged validator keys mint NES; the owner can switch the security module once a safe one exists.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  name: HypERC20
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538#code
  proxy_of: '0x42cfff9d20553d1b8d5febf4cd88785eb08ae52b'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xc32a6aa6f8f2054dbcdb278e6ef38c997d631412'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Point the token at a security module that checks post-quantum signatures, once one exists.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the token's own module path down to the 2-of-3 multisig, the ECDSA recover line, the forged run and one-key-short run, the rate limit, and the owner's module setter and proxy admin all re-read; MEDIUM by the setting with nothing to switch to"
  claims: "e37ebf75efd321066b2d1780d95fcb09a14975a0e88bf9c1262867512d4f4ee5"
related:
- contract-c81a3450-fixed-signer
- staticmessageidmultisigism-c81a3450-signer-quorum
checks:
- id: symbol
  call: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  fn: symbol()(string)
  is: NES
  says: the route is the token NES itself
  for:
  - what
  - evidence-1
  - name
- id: supply
  call: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  fn: totalSupply()(uint256)
  is: 965889651983151074796605557
  says: 965,889,652 NES exist on Ethereum
  for:
  - notes
- id: mailbox
  call: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the token takes messages from Hyperlane's Mailbox
  for:
  - what
  - notes
- id: handle
  source: '0x42cfff9d20553d1b8d5febf4cd88785eb08ae52b'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: it acts only on a message the Mailbox delivers
  for:
  - what
  - notes
- id: mint
  source: '0x42cfff9d20553d1b8d5febf4cd88785eb08ae52b'
  file: HypERC20.sol
  line: 79
  has: _mint(_recipient, _amount);
  says: an incoming transfer mints new tokens to its receiver
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: route
  call: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  fn: routers(uint32)(bytes32)
  args:
  - '999'
  is: '0x000000000000000000000000dfc12a5cf04bc91be4af0e3bc46a3cdadb1f86af'
  says: the token has a router enrolled on HyperEVM, so it accepts transfers from there
  for:
  - what
  - notes
- id: ism
  call: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  fn: interchainSecurityModule()(address)
  is: '0x51e259ab5111ca1988f2742e07281418c3033786'
  says: its own security module is 0x51e259ab
  for:
  - what
  - evidence-2
  - notes
- id: path1
  call: '0x51e259ab5111ca1988f2742e07281418c3033786'
  fn: route(bytes)(address)
  args:
  - '0x0380000000000003e7000000000000000000000000dfc12a5cf04bc91be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08a3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000001a784379d99db42011f80'
  is: '0xf58b10d26a0812cde9e691fa48890df6e59b6850'
  says: routing module 0x51e259ab sends a HyperEVM message to 0xf58b10d2
  for:
  - what
  - evidence-2
  - notes
- id: path2
  call: '0xf58b10d26a0812cde9e691fa48890df6e59b6850'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0380000000000003e7000000000000000000000000dfc12a5cf04bc91be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08a3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000001a784379d99db42011f80'
  is:
  - - '0x039db262839d81875d95bfd51db0e239f33b31f5'
    - '0x3baadd0439aaf7a57c37fbb2b2e2c703a3d4a0f0'
    - '0x6994a47fce07da103198d7eafe14ac8e7715ad2a'
    - '0xc5ff262bdaefebc73a7dccf02f014dbe69ce6477'
  - 4
  says: module 0xf58b10d2 needs 4 of its 4 modules
  for:
  - what
  - evidence-2
  - notes
- id: path3
  call: '0x039db262839d81875d95bfd51db0e239f33b31f5'
  fn: route(bytes)(address)
  args:
  - '0x0380000000000003e7000000000000000000000000dfc12a5cf04bc91be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08a3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000001a784379d99db42011f80'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x039db262 sends a HyperEVM message to 0x9890de74
  for:
  - what
  - evidence-2
  - notes
- id: path4
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0380000000000003e7000000000000000000000000dfc12a5cf04bc91be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08a3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000001a784379d99db42011f80'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: module 0x9890de74 needs 2 of its 2 modules
  for:
  - what
  - evidence-2
  - notes
- id: path5
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0380000000000003e7000000000000000000000000dfc12a5cf04bc91be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08a3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000001a784379d99db42011f80'
  is: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  says: routing module 0x5777ee08 sends a HyperEVM message to 0x31323033
  for:
  - what
  - evidence-2
  - notes
- id: path6
  call: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0380000000000003e7000000000000000000000000dfc12a5cf04bc91be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08a3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000001a784379d99db42011f80'
  is:
  - - '0xb132f197e02acf6f7654376856acdb680c4bc9b9'
    - '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e'
  - 1
  says: module 0x31323033 needs 1 of its 2 modules
  for:
  - what
  - evidence-2
  - notes
- id: validators
  call: '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0380000000000003e7000000000000000000000000dfc12a5cf04bc91be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08a3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000001a784379d99db42011f80'
  is:
  - - '0x04d949c615c9976f89595ddcb9008c92f8ba7278'
    - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0xc81a3450 needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - notes
- id: multisig-code
  bytecode: '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: that module delegates to the multisig code 0x5371942d
  for:
  - evidence-2
  - notes
- id: recover
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: each validator signature is recovered with ECDSA
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: forged
  call: '0x2222222222222222222222222222222222222222'
  data: '0x00000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f7c39d1300000000000000000000000000000000000000000000000000000000062000000527f000000400000000000000000000000000000000000000000000000000000000062000020527f000001800000000000000000000000000000000000000000000000000000000062000040527f0000010a0000002000000107000001070000010800000108000001090000010962000060527f0000010a000000100000001100000011000000e700000000000000000000000062000080527f10000000d600000000000000000000000048e6c30b97748d1e2e03bf3e9fbe38620000a0527f90ca5f8cca070707070707070707070707070707070707070707070707070707620000c0527f0707070707000000052d3c1080c1dc0a85e6ee0c9750027223d248f5c06f0923620000e0527f73cad8aa1c93509ccc55aba0714b00dfcfeafcc30317d7904edc7b142b2ab70562000100527fc31fa055aee4f658111bcd8528ff9b03a398199a9e1f329a1fadfa13b01ce4ed62000120527f1278da833bee54a72314404b57b95259550da251e2b4574d35bddac7a506e92b62000140527ffbb72fb129b4fb1fe8881c00000000000000000000000000000000000000000062000160527f000000000000000000000000000000000000000000000000000000000000000062000180527f0000008d0380000000000003e7000000000000000000000000dfc12a5cf04bc9620001a0527f1be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08620001c0527fa3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111620001e0527f111111111111111111111111111111111100000000000000000000000000000062000200527f00000000000001a784379d99db42011f8000000000000000000000000000000062000220527f000000000000000000000000000000000000000000000000000000000000000062000240525f5f620002445f5f73c005dc82818d67af737725bd4bf75435d065d2395af1507f70a08231000000000000000000000000111111111111111111111111111111115f527f111111110000000000000000000000000000000000000000000000000000000060205260205f60245f5f73863f08a3d3b14fbd3d42ffd061d0e290f7dbc5385af15060205ff3'
    '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e':
      code: '0x363d3d373d3d3d3d60368038038091363936013d735371942d3ed75b10d77f0f4184ddc85cc35a14205af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000059131a4ea59dde58a18609002dc03daf35dfb60a0000000000000000000000007fe2acee1e3282997990549714d52f66eef2ecbd000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf0300000000000000000000000000000000000000000000000000000000000000c0'
  is: '0x00000000000000000000000000000000000000000001a784379d99db42011f80'
  says: with 2 test validator keys a forged HyperEVM message passes the real Mailbox and modules and mints 2,000,000 NES
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: one-key-short
  call: '0x2222222222222222222222222222222222222222'
  data: '0x00000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f7c39d1300000000000000000000000000000000000000000000000000000000062000000527f000000400000000000000000000000000000000000000000000000000000000062000020527f000001800000000000000000000000000000000000000000000000000000000062000040527f0000010a0000002000000107000001070000010800000108000001090000010962000060527f0000010a000000100000001100000011000000e700000000000000000000000062000080527f10000000d600000000000000000000000048e6c30b97748d1e2e03bf3e9fbe38620000a0527f90ca5f8cca070707070707070707070707070707070707070707070707070707620000c0527f0707070707000000052d3c1080c1dc0a85e6ee0c9750027223d248f5c06f0923620000e0527f73cad8aa1c93509ccc55aba0714b00dfcfeafcc30317d7904edc7b142b2ab70562000100527fc31fa055aee4f658111b0000000000000000000000000000000000000000000062000120527f000000000000000000000000000000000000000000000000000000000000000062000140527f000000000000000000000000000000000000000000000000000000000000000062000160527f000000000000000000000000000000000000000000000000000000000000000062000180527f0000008d0380000000000003e7000000000000000000000000dfc12a5cf04bc9620001a0527f1be4af0e3bc46a3cdadb1f86af00000001000000000000000000000000863f08620001c0527fa3d3b14fbd3d42ffd061d0e290f7dbc538000000000000000000000000111111620001e0527f111111111111111111111111111111111100000000000000000000000000000062000200527f00000000000001a784379d99db42011f8000000000000000000000000000000062000220527f000000000000000000000000000000000000000000000000000000000000000062000240525f5f620002445f5f73c005dc82818d67af737725bd4bf75435d065d2395af1507f70a08231000000000000000000000000111111111111111111111111111111115f527f111111110000000000000000000000000000000000000000000000000000000060205260205f60245f5f73863f08a3d3b14fbd3d42ffd061d0e290f7dbc5385af15060205ff3'
    '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e':
      code: '0x363d3d373d3d3d3d60368038038091363936013d735371942d3ed75b10d77f0f4184ddc85cc35a14205af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000059131a4ea59dde58a18609002dc03daf35dfb60a0000000000000000000000007fe2acee1e3282997990549714d52f66eef2ecbd000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf0300000000000000000000000000000000000000000000000000000000000000c0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with one signature fewer the same message mints nothing
  for:
  - evidence-1
  - notes
- id: limit
  call: '0x6994a47fce07da103198d7eafe14ac8e7715ad2a'
  fn: calculateCurrentLevel()(uint256)
  is: 2000000000000000000073600
  says: its rate limit lets in 2,000,000 NES now
  for:
  - what
  - evidence-1
  - notes
- id: limit-cap
  call: '0x6994a47fce07da103198d7eafe14ac8e7715ad2a'
  fn: maxCapacity()(uint256)
  is: 2000000000000000000073600
  says: and refills up to the same amount
  for:
  - what
  - notes
- id: limit-duration
  call: '0x6994a47fce07da103198d7eafe14ac8e7715ad2a'
  fn: DURATION()(uint256)
  is: 86400
  says: over one day
  for:
  - what
  - notes
- id: gate-open
  call: '0x51e259ab5111ca1988f2742e07281418c3033786'
  fn: paused()(bool)
  is: false
  says: the gate in front of its modules is not paused
  for:
  - notes
- id: owner
  call: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  fn: owner()(address)
  is: '0x13a39383303ad4ce340c2f949d82394515418ecd'
  says: the owner of the token is 0x13a39383
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: set-ism
  call: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  data: '0x0e72cc06000000000000000000000000c81a345004b8d3d681b271bf0f5b37a2ae99123e'
  from: '0x13a39383303ad4ce340c2f949d82394515418ecd'
  is: 0x
  says: called by the owner, a change of the security module succeeds
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: set-ism-stranger
  call: '0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538'
  data: '0x0e72cc06000000000000000000000000c81a345004b8d3d681b271bf0f5b37a2ae99123e'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same change from another account is refused
  for:
  - evidence-3
  - notes
- id: proxy-admin
  call: '0xc32a6aa6f8f2054dbcdb278e6ef38c997d631412'
  fn: owner()(address)
  is: '0x13a39383303ad4ce340c2f949d82394515418ecd'
  says: the same owner holds the proxy admin and can upgrade the token
  for:
  - upgradeable
  - notes
- id: safe
  call: '0x13a39383303ad4ce340c2f949d82394515418ecd'
  fn: getThreshold()(uint256)
  is: 3
  says: that Safe acts on 3 signatures
  for:
  - evidence-3
  - notes
- id: safe-owners
  call: '0x13a39383303ad4ce340c2f949d82394515418ecd'
  fn: getOwners()(address[])
  is:
  - '0xed268eedf4acdfebb1f07741926f4fce47cffcd6'
  - '0x888888b110dbbfcc70c98928f879cf24f78d08a8'
  - '0xcc85475e3f8cd8476bd010f9ea2af3349a789c60'
  - '0x58e65b4be428d5d1bc80f3c1f913b95edd26849c'
  - '0x0c6f7d29d89623b7613c104942b0dc2f9f344dd0'
  says: it has 5 owners
  for:
  - evidence-3
  - notes
---

## What happens

NES is its own Hyperlane bridge: it mints tokens when a transfer message from another chain arrives. A message from HyperEVM passes on ECDSA signatures of 2 of 3 validators. A quantum attacker who derives those keys mints NES to itself. The limit lets in 2,000,000 at once and 2,000,000 more a day.

## Evidence

- In a simulation, two test keys push a forged message through the real contracts, and [the token](https://etherscan.io/address/0x42cfff9d20553d1b8d5febf4cd88785eb08ae52b#code) mints 2,000,000 NES; with one signature fewer, nothing.
- Its modules ask [this multisig](https://etherscan.io/address/0xc81a345004b8d3d681b271bf0f5b37a2ae99123e) for 2 of 3 validators; its [code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA.
- The [owner](https://etherscan.io/address/0x13a39383303ad4ce340c2f949d82394515418ecd), a Safe that acts on 3 of 5 signatures, can point the token at another security module.

## Reviewer notes

### Mechanism

Mailbox.process asks the security module of the token to verify the message, then calls handle, which decodes a receiver and an amount and mints. The token names its own module. For HyperEVM the modules end in one multisig that authenticates, 0xc81a345004b8d3d681b271bf0f5b37a2ae99123e; the others only pause, list or limit. The run replaces 2 of its 3 validators with test keys and nothing else. Without them the same message mints nothing.

The gate 0x51e259ab, open today, and the rate limit, which bounds each mint, can only slow or close the bridge; they fix nothing. The blacklist module 0x3baadd04 and the rate limit authenticate nobody.

Rated MEDIUM: the owner can set another security module or upgrade the token, so its own administration can make the fix, but a module that checks a post-quantum signature has to exist first.

### Checks

- eth_getCode at block 26,738,500: 2,840 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x42cfff9d20553d1b8d5febf4cd88785eb08ae52b
- EIP-1967 admin slot at block 26,738,500: 0xc32a6aa6f8f2054dbcdb278e6ef38c997d631412
- Sourcify for 0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538: verified, name TransparentUpgradeableProxy
- Sourcify for 0x42cfff9d20553d1b8d5febf4cd88785eb08ae52b: verified, name HypERC20
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- Keys each origin needs: BNB Chain 4 of 6; HyperEVM 2 of 3; Base 3 of 5; domain 41444 2 of 2; Arbitrum 3 of 5.
- The token is its own bridge, so what it mints is the asset itself: 965,889,652 NES exist on Ethereum. It has no approved price, so value.usd is 0.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: judgment and checks written (#209), from a count of the contracts that minted a token here on another chain's message.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on what the owner can pause or hold now says only what the checks read.
