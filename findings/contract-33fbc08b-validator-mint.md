---
id: contract-33fbc08b-validator-mint
format: 2
title: Forged Hyperlane validator signatures mint ALEO on Ethereum
status: confirmed
severity: MEDIUM
justification: Two forged validator keys mint ALEO; the owner can switch the security module once a safe one exists.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca#code
  proxy_of: '0x225f0c966d2eb165ad6187c8cac59464354f9b28'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x33e6b6367e9f8367b3e233409011db1ee04cce99'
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
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Run mints 1e9 ALEO with 2 test keys, refused one short; default route's modules read (2 of 3 validators); set-ism works for the 2-of-3 Safe, a stranger is refused; MEDIUM fits; usd 0."
  claims: "ba1b4bbceb1faa777c7f502d222ef41c24802711f34081aadb5eb941757a2098"
related:
- contract-c81a3450-fixed-signer
- staticmessageidmultisigism-c81a3450-signer-quorum
checks:
- id: symbol
  call: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  fn: symbol()(string)
  is: ALEO
  says: the route is the token ALEO itself
  for:
  - what
  - evidence-1
  - name
- id: supply
  call: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  fn: totalSupply()(uint256)
  is: 62814409499441
  says: 62,814,409 ALEO exist on Ethereum
  for:
  - notes
- id: mailbox
  call: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the token takes messages from Hyperlane's Mailbox
  for:
  - what
  - notes
- id: handle
  source: '0x225f0c966d2eb165ad6187c8cac59464354f9b28'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: it acts only on a message the Mailbox delivers
  for:
  - what
  - notes
- id: mint
  source: '0x225f0c966d2eb165ad6187c8cac59464354f9b28'
  file: HypERC20.sol
  line: 78
  has: _mint(_recipient, _amount);
  says: an incoming transfer mints new tokens to its receiver
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: route
  call: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  fn: routers(uint32)(bytes32)
  args:
  - '999'
  is: '0x0000000000000000000000009562b536713af52627679c2c559ebe54fb7c3cc9'
  says: the token has a router enrolled on HyperEVM, so it accepts transfers from there
  for:
  - what
  - notes
- id: ism
  call: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  fn: interchainSecurityModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: it has no security module of its own, so the Mailbox's default one applies
  for:
  - what
  - evidence-2
  - notes
- id: default-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the Mailbox's default module is 0x9890de74
  for:
  - what
  - evidence-2
  - notes
- id: path1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0380000000000003e70000000000000000000000009562b536713af52627679c2c559ebe54fb7c3cc90000000100000000000000000000000033fbc08bd84e61e04e51ea0f32885aa77f7d5eca000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000038d7ea4c68000'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: module 0x9890de74 needs 2 of its 2 modules
  for:
  - what
  - evidence-2
  - notes
- id: path2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0380000000000003e70000000000000000000000009562b536713af52627679c2c559ebe54fb7c3cc90000000100000000000000000000000033fbc08bd84e61e04e51ea0f32885aa77f7d5eca000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000038d7ea4c68000'
  is: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  says: routing module 0x5777ee08 sends a HyperEVM message to 0x31323033
  for:
  - what
  - evidence-2
  - notes
- id: path3
  call: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0380000000000003e70000000000000000000000009562b536713af52627679c2c559ebe54fb7c3cc90000000100000000000000000000000033fbc08bd84e61e04e51ea0f32885aa77f7d5eca000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000038d7ea4c68000'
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
  - '0x0380000000000003e70000000000000000000000009562b536713af52627679c2c559ebe54fb7c3cc90000000100000000000000000000000033fbc08bd84e61e04e51ea0f32885aa77f7d5eca000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000038d7ea4c68000'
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
      code: '0x7f7c39d1300000000000000000000000000000000000000000000000000000000062000000527f000000400000000000000000000000000000000000000000000000000000000062000020527f000001600000000000000000000000000000000000000000000000000000000062000040527f000000e7000000100000001100000011000000e700000000000000000000000062000060527f10000000d600000000000000000000000048e6c30b97748d1e2e03bf3e9fbe3862000080527f90ca5f8cca070707070707070707070707070707070707070707070707070707620000a0527f0707070707000000056457d5270753de1adab227c5355d1dd47200890190e2ee620000c0527fd85e2cba87ea5680b63a0d9c8e01e7031a2a0f603357da51477e87ec0a957d00620000e0527f286d398a08eade23ab1caddd676e1d796456594cdfeee9eb4a42576cbdb768db62000100527f043ff4a37eeae245745f4944d8bb46d836bffe2bc823a911a4e4fcafedaa82c262000120527f724fdf90c7b50bef69001b00000000000000000000000000000000000000000062000140527f000000000000000000000000000000000000000000000000000000000000000062000160527f0000008d0380000000000003e70000000000000000000000009562b536713af562000180527f2627679c2c559ebe54fb7c3cc90000000100000000000000000000000033fbc0620001a0527f8bd84e61e04e51ea0f32885aa77f7d5eca000000000000000000000000111111620001c0527f1111111111111111111111111111111111000000000000000000000000000000620001e0527f00000000000000000000038d7ea4c6800000000000000000000000000000000062000200527f000000000000000000000000000000000000000000000000000000000000000062000220525f5f620002245f5f73c005dc82818d67af737725bd4bf75435d065d2395af1507f70a08231000000000000000000000000111111111111111111111111111111115f527f111111110000000000000000000000000000000000000000000000000000000060205260205f60245f5f7333fbc08bd84e61e04e51ea0f32885aa77f7d5eca5af15060205ff3'
    '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e':
      code: '0x363d3d373d3d3d3d60368038038091363936013d735371942d3ed75b10d77f0f4184ddc85cc35a14205af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000059131a4ea59dde58a18609002dc03daf35dfb60a0000000000000000000000007fe2acee1e3282997990549714d52f66eef2ecbd000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf0300000000000000000000000000000000000000000000000000000000000000c0'
  is: '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  says: with 2 test validator keys a forged HyperEVM message passes the real Mailbox and modules and mints 1,000,000,000 ALEO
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
      code: '0x7f7c39d1300000000000000000000000000000000000000000000000000000000062000000527f000000400000000000000000000000000000000000000000000000000000000062000020527f000001600000000000000000000000000000000000000000000000000000000062000040527f000000e7000000100000001100000011000000e700000000000000000000000062000060527f10000000d600000000000000000000000048e6c30b97748d1e2e03bf3e9fbe3862000080527f90ca5f8cca070707070707070707070707070707070707070707070707070707620000a0527f0707070707000000056457d5270753de1adab227c5355d1dd47200890190e2ee620000c0527fd85e2cba87ea5680b63a0d9c8e01e7031a2a0f603357da51477e87ec0a957d00620000e0527f286d398a08eade23ab1c0000000000000000000000000000000000000000000062000100527f000000000000000000000000000000000000000000000000000000000000000062000120527f000000000000000000000000000000000000000000000000000000000000000062000140527f000000000000000000000000000000000000000000000000000000000000000062000160527f0000008d0380000000000003e70000000000000000000000009562b536713af562000180527f2627679c2c559ebe54fb7c3cc90000000100000000000000000000000033fbc0620001a0527f8bd84e61e04e51ea0f32885aa77f7d5eca000000000000000000000000111111620001c0527f1111111111111111111111111111111111000000000000000000000000000000620001e0527f00000000000000000000038d7ea4c6800000000000000000000000000000000062000200527f000000000000000000000000000000000000000000000000000000000000000062000220525f5f620002245f5f73c005dc82818d67af737725bd4bf75435d065d2395af1507f70a08231000000000000000000000000111111111111111111111111111111115f527f111111110000000000000000000000000000000000000000000000000000000060205260205f60245f5f7333fbc08bd84e61e04e51ea0f32885aa77f7d5eca5af15060205ff3'
    '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e':
      code: '0x363d3d373d3d3d3d60368038038091363936013d735371942d3ed75b10d77f0f4184ddc85cc35a14205af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000059131a4ea59dde58a18609002dc03daf35dfb60a0000000000000000000000007fe2acee1e3282997990549714d52f66eef2ecbd000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf0300000000000000000000000000000000000000000000000000000000000000c0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with one signature fewer the same message mints nothing
  for:
  - evidence-1
  - notes
- id: owner
  call: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  fn: owner()(address)
  is: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  says: the owner of the token is 0x738bb9f2
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: set-ism
  call: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  data: '0x0e72cc06000000000000000000000000c81a345004b8d3d681b271bf0f5b37a2ae99123e'
  from: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  is: 0x
  says: called by the owner, a change of the security module succeeds
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: set-ism-stranger
  call: '0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca'
  data: '0x0e72cc06000000000000000000000000c81a345004b8d3d681b271bf0f5b37a2ae99123e'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same change from another account is refused
  for:
  - evidence-3
  - notes
- id: proxy-admin
  call: '0x33e6b6367e9f8367b3e233409011db1ee04cce99'
  fn: owner()(address)
  is: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  says: the same owner holds the proxy admin and can upgrade the token
  for:
  - upgradeable
  - notes
- id: safe
  call: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe acts on 2 signatures
  for:
  - evidence-3
  - notes
- id: safe-owners
  call: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  fn: getOwners()(address[])
  is:
  - '0x48eb956fb314382db8d5a697dadfea3d13ec23a6'
  - '0x773f76da6009922be1115d9fc4083cbedfca2869'
  - '0xe3a6cbd386532cba94ab6422303d3cf7188241b6'
  says: it has 3 owners
  for:
  - evidence-3
  - notes
- id: gate-open
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: the pausable module of the default route is not paused
  for:
  - notes
- id: gate-pause
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  data: '0x8456cb59'
  from: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  is: '0x'
  says: its owner can pause it
  for:
  - notes
- id: gate-pause-other
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  data: '0x8456cb59'
  from: '0x9999999999999999999999999999999999999999'
  reverts: true
  says: another account cannot
  for:
  - notes
- id: safe-738b-owner-1
  code: '0x48eb956fb314382db8d5a697dadfea3d13ec23a6'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
- id: safe-738b-owner-2
  code: '0x773f76da6009922be1115d9fc4083cbedfca2869'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
- id: safe-738b-owner-3
  code: '0xe3a6cbd386532cba94ab6422303d3cf7188241b6'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
---

## What happens

ALEO is its own Hyperlane bridge: it mints tokens when a transfer message from another chain arrives. A message from HyperEVM passes on ECDSA signatures of 2 of 3 validators. A quantum attacker who derives those keys mints ALEO to itself. Nothing limits the amount.

## Evidence

- In a simulation, two test keys push a forged message through the real contracts, and [the token](https://etherscan.io/address/0x225f0c966d2eb165ad6187c8cac59464354f9b28#code) mints 1,000,000,000 ALEO; with one signature fewer, nothing.
- Hyperlane's default modules ask [this multisig](https://etherscan.io/address/0xc81a345004b8d3d681b271bf0f5b37a2ae99123e) for 2 of 3 validators; its [code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA.
- The [owner](https://etherscan.io/address/0x738bb9f27b5757797ba730390b4e43a9f4c2a011), a Safe that acts on 2 of 3 signatures, can point the token at another security module.

## Reviewer notes

### Mechanism

Mailbox.process asks the security module of the token to verify the message, then calls handle, which decodes a receiver and an amount and mints. The token names no module, so the default one of the Mailbox applies. For HyperEVM the modules end in one multisig that authenticates, 0xc81a345004b8d3d681b271bf0f5b37a2ae99123e; the others only pause. The run replaces 2 of its 3 validators with test keys and nothing else. Without them the same message mints nothing.

The pausable module 0x123039db is open. Its owner can pause it, which stops messages on this route and fixes nothing.

Rated MEDIUM: the owner can set another security module or upgrade the token, so its own administration can make the fix, but a module that checks a post-quantum signature has to exist first.

### Checks

- eth_getCode at block 26,738,500: 2,882 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x225f0c966d2eb165ad6187c8cac59464354f9b28
- EIP-1967 admin slot at block 26,738,500: 0x33e6b6367e9f8367b3e233409011db1ee04cce99
- Sourcify and Etherscan (a Similar Match only) for 0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca: not verified; Etherscan shows only a Similar Match of 0xb37b7186b07beba590e7439fad55c5b7e1e7e4ce, a lead
- Sourcify and Etherscan (a Similar Match only) for 0x225f0c966d2eb165ad6187c8cac59464354f9b28: not verified; Etherscan shows only a Similar Match of 0x3322a7d8a0afc2dd0db1f9f7550765f408e6774c, a lead
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- Keys each origin needs: HyperEVM 2 of 3; Aleo 3 of 4; Base 3 of 5; Solana 3 of 4.
- The token is its own bridge, so what it mints is the asset itself: 62,814,409 ALEO exist on Ethereum. It has no approved price, so value.usd is 0.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: judgment and checks written (#209), from a count of the contracts that minted a token here on another chain's message.
- 2026-12-30: the sentence on pausing the route now has checks (#6579).
- 2026-12-30: the owners of Safe 0x738bb9f2 are read (#6579).
