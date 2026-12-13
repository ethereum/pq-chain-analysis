---
id: hypxerc20lockbox-c59336d8-multisig-ism-validators
format: 2
title: "Hyperlane ezETH route releases lockbox ezETH on forgeable validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged Base validator keys release lockbox ezETH up to the mint limit; the owner can switch modules later."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  name: "HypXERC20Lockbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087#code
  proxy_of: "0x2289b07f486347a5ddd53954c36b87b7ad280261"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2f78f22a1d7491500c9ed9352b8239fbabcdd84e"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security modules at a post-quantum verifier once one exists; until then keep the ezETH mint limit low."
evidence_level: source
checks:
- id: token
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: wrappedToken()(address)
  is: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  says: the route's token is ezETH's ERC-20 0xbf5495ef
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: symbol()(string)
  is: ezETH
  says: the token is ezETH
  for:
  - evidence-3
- id: lockbox
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: lockbox()(address)
  is: '0xc8140da31e6bca19b287cc35531c2212763c2059'
  says: the route releases through the lockbox 0xc8140da3
  for:
  - what
  - evidence-1
  - evidence-3
- id: xerc20
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: xERC20()(address)
  is: '0x2416092f143378750bb29b79ed961ab195cceea5'
  says: the route mints the bridged token 0x2416092f
  for:
  - what
  - notes
- id: lockbox-balance
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc8140da31e6bca19b287cc35531c2212763c2059'
  is: 10508409689468873179780
  says: the lockbox holds about 10,508 ezETH, the escrow behind bridged ezETH
  for:
  - what
  - whose
  - evidence-3
- id: mint-limit
  call: '0x2416092f143378750bb29b79ed961ab195cceea5'
  fn: mintingCurrentLimitOf(address)(uint256)
  args:
  - '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  is: 1000000000000000000000
  says: the route may mint 1,000 more bridged ezETH now
  for:
  - what
  - justification
  - evidence-3
- id: mint-limit-src
  source: '0xb370a0bd64daf1c6b04eaf01c1dedf7c6bce30f7'
  file: XERC20.sol
  line: 339
  has: if (_currentLimit < _amount) revert IXERC20_NotHighEnoughLimits();
  says: a mint above the bridge's current limit reverts, so one release is capped by it
  for:
  - what
  - justification
- id: mint-duration
  source: '0xb370a0bd64daf1c6b04eaf01c1dedf7c6bce30f7'
  file: XERC20.sol
  line: 26
  has: uint256 private constant _DURATION = 1 days;
  says: the limit refills over one day
  for:
  - notes
- id: mailbox
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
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
- id: base-router
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x0000000000000000000000002552516453368e42705d791f674b312b8b87cd9e'
  says: the route has a router enrolled on Base, so it accepts transfers from Base
  for:
  - what
  - evidence-1
- id: handle
  source: '0x2289b07f486347a5ddd53954c36b87b7ad280261'
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release-mint
  source: '0x2289b07f486347a5ddd53954c36b87b7ad280261'
  file: HypXERC20Lockbox.sol
  line: 72
  has: xERC20.mint(address(this), _amount);
  says: a received transfer first mints bridged ezETH to the route
  for:
  - what
  - evidence-1
- id: release
  source: '0x2289b07f486347a5ddd53954c36b87b7ad280261'
  file: HypXERC20Lockbox.sol
  line: 74
  has: lockbox.withdrawTo(_recipient, _amount);
  says: then swaps it at the lockbox for ezETH paid to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: lockbox-impl
  storage: '0xc8140da31e6bca19b287cc35531c2212763c2059'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000eeada1f6061e30bb1501319bbffb44fdf7037ca8'
  says: the lockbox proxy runs 0xeeada1f6
  for:
  - what
  - evidence-1
- id: lockbox-pay
  source: '0xeeada1f6061e30bb1501319bbffb44fdf7037ca8'
  file: XERC20Lockbox.sol
  line: 134
  has: ERC20.safeTransfer(_to, _amount);
  says: the lockbox pays out ezETH it holds
  for:
  - what
  - evidence-1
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
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: interchainSecurityModule()(address)
  is: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  says: the route's own security module is 0x3883cfdb
  for:
  - what
  - evidence-2
- id: agg1
  call: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
    - '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  - 2
  says: 'module 0x3883cfdb needs both of two routing modules: 0x4e00ed14 and 0x99fe35ff'
  for:
  - what
  - evidence-2
- id: route1
  call: '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x4e00ed14 sends a Base message to the Mailbox's default module 0x9890de74
  for:
  - what
  - evidence-2
- id: agg2
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for:
  - what
  - evidence-2
- id: pause1
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: this pausable module is not paused, so it passes
  for:
  - notes
- id: route2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a Base message to 0x53718f08
  for:
  - what
  - evidence-2
- id: agg3
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: 'module 0x53718f08 needs 1 of 2 modules: 0x5eb42b1b, 0xeb2a48dd'
  for:
  - what
  - evidence-2
- id: validators
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: the carded multisig module needs 3 of its 5 validators, 0xe957310e among them
  for:
  - what
  - evidence-2
  - justification
- id: route3
  call: '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is: '0x1bbd535438a5f17f960c599f5645680c0ed4dc46'
  says: routing module 0x99fe35ff sends a Base message to 0x1bbd5354
  for:
  - what
  - evidence-2
- id: agg4
  call: '0x1bbd535438a5f17f960c599f5645680c0ed4dc46'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x5667ee8fd27d136ca8b9825c833781a10eaa3161'
    - '0xec369d8e39f7049107e50e96fdb5769348047242'
  - 1
  says: 'module 0x1bbd5354 needs 1 of 2 modules: 0x5667ee8f, 0xec369d8e'
  for:
  - what
  - evidence-2
- id: validators2
  call: '0x5667ee8fd27d136ca8b9825c833781a10eaa3161'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000002552516453368e42705d791f674b312b8b87cd9e00000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x25ba4ee5268cbfb8d69bac531aa10368778702bd'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 1
  says: the second leg's multisig needs 1 of 2 validators, and 0xe957310e is also in the 3-of-5 set
  for:
  - what
  - evidence-2
  - justification
- id: clone
  bytecode: '0x5667ee8fd27d136ca8b9825c833781a10eaa3161'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: that multisig delegates to the same multisig code 0xd4dacca0 as the carded set
  for:
  - what
  - evidence-2
- id: recover
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: each validator signature is recovered with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: owner()(address)
  is: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  says: the route's owner 0xd1e66263 can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x2289b07f486347a5ddd53954c36b87b7ad280261'
  file: MailboxClient.sol
  line: 73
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

This Hyperlane route pays ezETH out of a lockbox holding about 10,508 ezETH when a transfer message arrives. A Base message passes on ECDSA validator signatures: three keys of one set, one of which also satisfies the second set. Forging them releases up to the mint limit, 1,000 ezETH now.

## Evidence

- The [route](https://etherscan.io/address/0x2289b07f486347a5ddd53954c36b87b7ad280261#code) mints bridged ezETH and swaps it at the [lockbox](https://etherscan.io/address/0xeeada1f6061e30bb1501319bbffb44fdf7037ca8#code) for ezETH paid to the message's recipient.
- For a Base message its modules need the [3-of-5 multisig](https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5) and a 1-of-2 one sharing a key, both [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code).
- The [lockbox](https://etherscan.io/token/0xbf5495efe5db9ce00f80364c8b423567e58d2110?a=0xc8140da31e6bca19b287cc35531c2212763c2059) holds about 10,508 ezETH; the [bridged token](https://etherscan.io/address/0xb370a0bd64daf1c6b04eaf01c1dedf7c6bce30f7#code) lets this route mint 1,000 more now.

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox; TokenRouter._handle decodes recipient and amount; HypXERC20Lockbox._transferTo mints the bridged token (0x2416092f) to the route, then lockbox.withdrawTo burns it and pays ezETH from the lockbox. The mint reverts above the route's current minting limit, which refills over one day, so a forger takes at most the limit per day until the token's owner lowers it. For a Base message (domain 8453) the route's module 0x3883cfdb needs both 0x4e00ed14 -> Mailbox default 0x9890de74 (pausable module not paused; routing 0x5777ee08 -> 0x53718f08, 1 of 2 of the carded 3-of-5 sets) and 0x99fe35ff -> 0x1bbd5354, 1 of 2 multisigs with validators 0x25ba4ee5 and 0xe957310e. Since 0xe957310e is in both sets, three forged keys (0xe957310e and two more of the five) pass both legs.

### Checks

- eth_getCode at block 26,590,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x2289b07f486347a5ddd53954c36b87b7ad280261
- EIP-1967 admin slot at block 26,590,000: 0x2f78f22a1d7491500c9ed9352b8239fbabcdd84e
- Sourcify/Blockscout/Routescan for 0xc59336d8edda9722b4f1ec104007191ec16f7087: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x2289b07f486347a5ddd53954c36b87b7ad280261: verified, name HypXERC20Lockbox
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Read with a message from Base: version 3, sender the enrolled Base router 0x25525164, recipient the route; the routing modules decide by origin.
- The second-leg multisig is a clone whose code delegates to 0xd4dacca0, the code of the carded multisig modules.
- value.usd is 0: the route holds nothing itself. The basis is escrow: the lockbox's ezETH, which a release can reach up to the minting limit (lockbox-balance, mint-limit).
- Only the Base path is read; the route enrolls 14 other domains, whose sets are not read here.
- Rated MEDIUM like the sibling routes: the owner 0xd1e66263 can set another module, which is the fix once a post-quantum verifier exists.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
