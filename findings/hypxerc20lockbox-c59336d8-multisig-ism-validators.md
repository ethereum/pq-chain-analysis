---
id: hypxerc20lockbox-c59336d8-multisig-ism-validators
format: 2
title: "Hyperlane ezETH route releases lockbox ezETH on forgeable validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged Blast validator keys release lockbox ezETH up to the mint limit; the owner can switch modules later."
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
- id: p81457-router
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: routers(uint32)(bytes32)
  args:
  - '81457'
  is: '0x000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c5'
  says: the route has a router enrolled on domain 81457, so it accepts transfers from it
  for:
  - what
- id: p81457-1
  call: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
    - '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  - 2
  says: 'module 0x3883cfdb needs 2 of 2 modules: 0x4e00ed14, 0x99fe35ff'
  for:
  - what
  - evidence-2
- id: p81457-2
  call: '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
  fn: route(bytes)(address)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x4e00ed14 sends a domain-81457 message to 0x9890de74
  for:
  - what
  - evidence-2
- id: p81457-3
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for:
  - what
  - evidence-2
- id: p81457-4
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p81457-5
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is: '0x605c6c9c95f7cb12e4f9a61d29ed7cb11b53b912'
  says: routing module 0x5777ee08 sends a domain-81457 message to 0x605c6c9c
  for:
  - what
  - evidence-2
- id: p81457-6
  call: '0x605c6c9c95f7cb12e4f9a61d29ed7cb11b53b912'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x205c1935e36df95319698b923c434d1632365294'
    - '0x6976391cd50cceb8de4e46bedb226762a86bf780'
  - 1
  says: 'module 0x605c6c9c needs 1 of 2 modules: 0x205c1935, 0x6976391c'
  for:
  - what
  - evidence-2
- id: p81457-7
  call: '0x205c1935e36df95319698b923c434d1632365294'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0x54bb0036f777202371429e062fe6aee0d59442f9'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0x205c1935 needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p81457-7-code
  bytecode: '0x205c1935e36df95319698b923c434d1632365294'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0x205c1935 delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p81457-8
  call: '0x6976391cd50cceb8de4e46bedb226762a86bf780'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0x54bb0036f777202371429e062fe6aee0d59442f9'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0x6976391c needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p81457-8-code
  bytecode: '0x6976391cd50cceb8de4e46bedb226762a86bf780'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0x6976391c delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p81457-9
  call: '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  fn: route(bytes)(address)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is: '0x142823256cf5cc7ad79cd76e04245f87cfa6d9ff'
  says: routing module 0x99fe35ff sends a domain-81457 message to 0x14282325
  for:
  - what
  - evidence-2
- id: p81457-10
  call: '0x142823256cf5cc7ad79cd76e04245f87cfa6d9ff'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x97ade239a47f1f960231fe139ec1699a48efa06b'
    - '0xe7763267b07832de37e4239f27be237ae8135352'
  - 1
  says: 'module 0x14282325 needs 1 of 2 modules: 0x97ade239, 0xe7763267'
  for:
  - what
  - evidence-2
- id: p81457-11
  call: '0x97ade239a47f1f960231fe139ec1699a48efa06b'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x1652d8ba766821cf01aeea34306dfc1cab964a32'
    - '0x54bb0036f777202371429e062fe6aee0d59442f9'
  - 1
  says: multisig module 0x97ade239 needs 1 of its 2 validators
  for:
  - what
  - evidence-2
  - justification
- id: p81457-11-code
  bytecode: '0x97ade239a47f1f960231fe139ec1699a48efa06b'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0x97ade239 delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p81457-12
  call: '0xe7763267b07832de37e4239f27be237ae8135352'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087'
  is:
  - - '0x1652d8ba766821cf01aeea34306dfc1cab964a32'
    - '0x54bb0036f777202371429e062fe6aee0d59442f9'
  - 1
  says: multisig module 0xe7763267 needs 1 of its 2 validators
  for:
  - what
  - evidence-2
  - justification
- id: p81457-12-code
  bytecode: '0xe7763267b07832de37e4239f27be237ae8135352'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0xe7763267 delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: g-domains
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: domains()(uint32[])
  says: the route enrolls 15 origin domains
  is:
  - '42161'
  - '8453'
  - '81457'
  - '56'
  - '252'
  - '59144'
  - '34443'
  - '10'
  - '143'
  - '57073'
  - '196'
  - '9745'
  - '130'
  - '988'
  - '480'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-threshold
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getThreshold()(uint256)
  says: the route owner 0xd1e66263 is a Safe that needs 3 of its 5 owners
  is: 3
  for:
  - notes
- id: g-admin-owner
  call: '0x2f78f22a1d7491500c9ed9352b8239fbabcdd84e'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0xd1e66263, which can upgrade the route
  is: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  for:
  - notes
- id: g-mailbox-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: owner()(address)
  says: the Mailbox, which sets the default module, is owned by 0x562dfaac
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  for:
  - notes
- id: g-mailbox-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  says: the Mailbox owner 0x562dfaac is a Safe needing 6 owners
  is: 6
  for:
  - notes
- id: g-default-routing-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  says: the default routing module 0x5777ee08, which picks each origin's validator set, is owned by the Mailbox owner
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  for:
  - notes
- id: g-pauser
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: owner()(address)
  says: the default path's pausable module 0x123039db is owned by 0x60cc386c, which can pause it
  is: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  for:
  - notes
- id: g-pauser-eoa
  code: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  is: empty
  says: the pauser 0x60cc386c is an account without code
  for:
  - notes

- id: g-routing-owner
  call: '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
  fn: owner()(address)
  is: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  says: the route's own routing module 0x4e00ed14 is owned by the route's Safe
  for:
  - notes
- id: g-routing2-owner
  call: '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  fn: owner()(address)
  is: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  says: the route's second routing module 0x99fe35ff is owned by the route's Safe
  for:
  - notes
- id: g-xerc20-owner
  call: '0x2416092f143378750bb29b79ed961ab195cceea5'
  fn: owner()(address)
  is: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  says: the bridged token, which sets the route's mint limit, is owned by the route's Safe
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show Blast needs a 2-of-3 and a 1-of-2 ECDSA set sharing validator 0x54bb0036, so two keys pass; mint limit 1,000 ezETH from the lockbox; the route's Safe can reset."
  claims: "43be1ee397129ba9956de8c407c65b1a7c4b3fb6e1cab257975dd5f06607db96"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
- contract-eb2a48dd-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane route pays ezETH out of a lockbox holding about 10,508 ezETH when a transfer message arrives. A Blast message passes on two ECDSA validator keys: 2 of one set of 3, one of them also satisfying a 1-of-2 set. Forging them releases up to the mint limit, 1,000 ezETH now.

## Evidence

- The [route](https://etherscan.io/address/0x2289b07f486347a5ddd53954c36b87b7ad280261#code) mints bridged ezETH and swaps it at the [lockbox](https://etherscan.io/address/0xeeada1f6061e30bb1501319bbffb44fdf7037ca8#code) for ezETH paid to the message's recipient.
- For a Blast message its modules need [a 2-of-3 multisig](https://etherscan.io/address/0x6976391cd50cceb8de4e46bedb226762a86bf780) and [a 1-of-2 one](https://etherscan.io/address/0xe7763267b07832de37e4239f27be237ae8135352) sharing a key, both [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code).
- The [lockbox](https://etherscan.io/token/0xbf5495efe5db9ce00f80364c8b423567e58d2110?a=0xc8140da31e6bca19b287cc35531c2212763c2059) holds about 10,508 ezETH; the [bridged token](https://etherscan.io/address/0xb370a0bd64daf1c6b04eaf01c1dedf7c6bce30f7#code) lets this route mint 1,000 more now.

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox; TokenRouter._handle decodes recipient and amount; HypXERC20Lockbox._transferTo mints the bridged token (0x2416092f) to the route, then lockbox.withdrawTo burns it and pays ezETH from the lockbox. The mint reverts above the route's current minting limit, which refills over one day, so a forger takes at most the limit per day until the token's owner lowers it. For a Base message (domain 8453) the route's module 0x3883cfdb needs both 0x4e00ed14 -> Mailbox default 0x9890de74 (pausable module not paused; routing 0x5777ee08 -> 0x53718f08, 1 of 2 of the carded 3-of-5 sets) and 0x99fe35ff -> 0x1bbd5354, 1 of 2 multisigs with validators 0x25ba4ee5 and 0xe957310e. Since 0xe957310e is in both sets, three forged keys (0xe957310e and two more of the five) pass both legs. For Blast (81457) the default leg ends in 2-of-3 sets (0x205c1935, 0x6976391c) and 0x99fe35ff -> 0x14282325 in 1-of-2 sets (0x97ade239, 0xe7763267); validator 0x54bb0036 is in both, so it and one more key pass. Guards: pause gate 0x123039db belongs to 0x60cc386c (no code); the Mailbox's Safe (6 signatures) owns the default and 0x5777ee08; the route's Safe (3 of 5) owns the route, proxy admin, both own routing modules and the token. The path is live.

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
- All 15 origins were read the same way: Blast needs two keys, eight need three, six need four.
- Rated MEDIUM like the sibling routes: the owner 0xd1e66263 can set another module, which is the fix once a post-quantum verifier exists.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read all 15 origins: Blast passes on two keys, fewer than the Base path the card named; what, evidence and justification now name it. Guards read (checks g-*). Confirmed.
