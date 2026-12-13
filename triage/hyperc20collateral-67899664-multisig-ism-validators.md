---
id: hyperc20collateral-67899664-multisig-ism-validators
format: 2
title: "Hyperlane USDC route with gated modules pays out on forgeable Base keys"
status: candidate
severity: MEDIUM
justification: "Forging three Base validator keys releases the collateral; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x67899664446ccfadf75e0d3f5668be262acd1069#code
  proxy_of: "0x8cfec459f62055ed3104a577c6613522c10b55c4"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x568c65bbdaf08e0cce564db8a9e9fcac90f5edda"
value:
  usd: 193807
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security module at a post-quantum verifier once one exists, or stop accepting Base transfers."
evidence_level: source
checks:
- id: token
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
  fn: wrappedToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the route's token is USDC
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the token is USDC
  for:
  - evidence-3
- id: balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67899664446ccfadf75e0d3f5668be262acd1069'
  is: 193827982668
  says: the route holds about 193,828 USDC
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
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
- id: router-8453
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a24'
  says: the route has a router enrolled on domain 8453, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: handle
  source: '0x8cfec459f62055ed3104a577c6613522c10b55c4'
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x8cfec459f62055ed3104a577c6613522c10b55c4'
  file: HypERC20Collateral.sol
  line: 100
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
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
  fn: interchainSecurityModule()(address)
  is: '0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f'
  says: the route's own security module is 0xa076bf16
  for:
  - what
  - evidence-2
- id: p8453-0
  call: '0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x3ede2f2e4ba434242eb1865f52d279da43cbfd02'
    - '0x435e9f0e54af1e0c37a6075233059f7625f2cfc9'
    - '0x52d10c47e9e4a20e4561271a8440e32c44c00f45'
  - 3
  says: 'module 0xa076bf16 needs 3 of 3 modules: 0x3ede2f2e, 0x435e9f0e, 0x52d10c47'
  for: &id001
  - what
  - evidence-2
- id: p8453-1
  call: '0x3ede2f2e4ba434242eb1865f52d279da43cbfd02'
  fn: route(bytes)(address)
  args:
  - '0x030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x3ede2f2e sends a domain-8453 message to 0x9890de74
  for: *id001
- id: p8453-2
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for: *id001
- id: p8453-3
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p8453-4
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a domain-8453 message to 0x53718f08
  for: *id001
- id: p8453-5
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: 'module 0x53718f08 needs 1 of 2 modules: 0x5eb42b1b, 0xeb2a48dd'
  for: *id001
- id: p8453-6
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: multisig module 0x5eb42b1b needs 3 of its 5 validators
  for:
  - what
  - evidence-2
  - justification
- id: p8453-6-code
  bytecode: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0x5eb42b1b delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p8453-7
  call: '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100002105000000000000000000000000151b328ca752c67c9a4c6e0ca329be0c00b12a240000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: multisig module 0xeb2a48dd needs 3 of its 5 validators
  for:
  - what
  - evidence-2
  - justification
- id: p8453-7-code
  bytecode: '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0xeb2a48dd delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p8453-8
  selector: '0x435e9f0e54af1e0c37a6075233059f7625f2cfc9'
  fn: blacklistedIds(bytes32)
  says: module 0x435e9f0e is a blacklist of message ids, which a new message does not hit
  for:
  - notes
- id: p8453-9
  call: '0x52d10c47e9e4a20e4561271a8440e32c44c00f45'
  fn: paused()(bool)
  is: false
  says: pausable module 0x52d10c47 is not paused, so it passes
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
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
  fn: owner()(address)
  is: '0x995a921d333029512aa166885856c8af760e9381'
  says: the route's owner 0x995a921d can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x8cfec459f62055ed3104a577c6613522c10b55c4'
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
- contract-eb2a48dd-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane warp route holds about 193,828 USDC as collateral and pays it to the recipient of a transfer message. Its module adds a blacklist and a pause gate, but a Base message still passes when 3 of 5 validators sign with ECDSA, so three forged keys can release it.

## Evidence

- The [route](https://etherscan.io/address/0x8cfec459f62055ed3104a577c6613522c10b55c4#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has a router enrolled on Base.
- For a Base message its 3-of-3 module reaches the Mailbox default and the [3-of-5 multisig](https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5), checking [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) signatures.
- It holds about 193,828 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x67899664446ccfadf75e0d3f5668be262acd1069).

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and the collateral transfer pays them from the route's balance. Path: domain 8453: 0xa076bf16 (3 of 3), 0x3ede2f2e (routing), 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x53718f08 (1 of 2), 0x5eb42b1b (3-of-5 multisig), 0xeb2a48dd (3-of-5 multisig), 0x435e9f0e (gate, passes), 0x52d10c47 (gate, passes). The blacklist module 0x435e9f0e (unverified; its dispatcher has blacklistedIds and blacklist) rejects only ids its owner listed, so a new forged message passes it; the pausable modules are not paused. Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0x995a921d can set another security module, which is the fix once a post-quantum verifier exists.

### Checks

- eth_getCode at block 26,590,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x8cfec459f62055ed3104a577c6613522c10b55c4
- EIP-1967 admin slot at block 26,590,000: 0x568c65bbdaf08e0cce564db8a9e9fcac90f5edda
- Sourcify/Blockscout/Routescan for 0x67899664446ccfadf75e0d3f5668be262acd1069: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x8cfec459f62055ed3104a577c6613522c10b55c4: verified, name HypERC20Collateral
- value at block 26,590,000: 0.00 ETH + 1 priced token = $193,807
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- The blacklist module's role is read from its selectors (blacklistedIds(bytes32), blacklist(bytes32[])), not from verified source.
- Only the Base path is read; the route also enrolls domains 42161, 1633970780 and 1399811149, whose sets are not read here.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
