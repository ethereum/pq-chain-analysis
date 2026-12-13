---
id: hypxerc20lockbox-88ac0fc4-multisig-ism-validators
format: 2
title: "Hyperlane oUSDT route releases lockbox USDT on two forgeable validator keys"
status: confirmed
severity: MEDIUM
justification: "Forging two validator keys of one origin releases the lockbox USDT; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x88ac0fc430130983c0ddeb4c22574056d8340ca8"
  name: "HypXERC20Lockbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88ac0fc430130983c0ddeb4c22574056d8340ca8#code
  proxy_of: "0x01fc684fb27bbed8ba3c17b62b9299c96edc3d2e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x00c5bc6f5c1149e310a3dc7451a55e67c76533e6"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security module at a post-quantum verifier once one exists, or lower the route's mint limit."
evidence_level: source
checks:
- id: token
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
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
- id: lockbox
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: lockbox()(address)
  is: '0x6d265c7dd8d76f25155f1a7687c693fdc1220d12'
  says: the route releases through the lockbox 0x6d265c7d
  for:
  - what
  - evidence-1
  - evidence-3
- id: xerc20
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: xERC20()(address)
  is: '0x1217bfe6c773eec6cc4a38b5dc45b92292b6e189'
  says: the route mints the bridged token oUSDT (0x1217bfe6)
  for:
  - what
  - notes
- id: lockbox-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d265c7dd8d76f25155f1a7687c693fdc1220d12'
  is: 301188830662
  says: the lockbox holds about 301,189 USDT
  for:
  - what
  - whose
  - evidence-3
- id: mint-limit
  call: '0x1217bfe6c773eec6cc4a38b5dc45b92292b6e189'
  fn: mintingCurrentLimitOf(address)(uint256)
  args:
  - '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  is: 10000000000000
  says: the route may mint 10,000,000 oUSDT now, more than the lockbox holds
  for:
  - what
  - justification
  - evidence-3
- id: mint-limit-src
  source: '0x2c04e1403fa092098ef097e9b346cd8e62793d50'
  file: XERC20.sol
  line: 186
  has: _depleteBuffer(_caller, _amount);
  says: a mint draws down the bridge's limit, which caps one release
  for:
  - notes
- id: lockbox-pay
  source: '0x6d265c7dd8d76f25155f1a7687c693fdc1220d12'
  file: XERC20Lockbox.sol
  line: 73
  has: ERC20.safeTransfer(_to, _amount);
  says: the lockbox pays out the USDT it holds
  for:
  - what
  - evidence-1
- id: mailbox
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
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
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x0000000000000000000000004f0654395d621de4d1101c0f98c1dba73ca0a61f'
  says: the route has a router enrolled on domain 8453, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: handle
  source: '0x01fc684fb27bbed8ba3c17b62b9299c96edc3d2e'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x01fc684fb27bbed8ba3c17b62b9299c96edc3d2e'
  file: HypXERC20Lockbox.sol
  line: 88
  has: xERC20.mint(address(this), _amount);
  says: a received transfer first mints the bridged token to the route
  for:
  - what
  - evidence-1
  - justification
- id: release-2
  source: '0x01fc684fb27bbed8ba3c17b62b9299c96edc3d2e'
  file: HypXERC20Lockbox.sol
  line: 90
  has: lockbox.withdrawTo(_recipient, _amount);
  says: then swaps it at the lockbox for USDT paid to the recipient in the message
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
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: interchainSecurityModule()(address)
  is: '0x10eddcdde26c705b3d79b60286836485b8df9d8c'
  says: the route's own security module is 0x10eddcdd
  for:
  - what
  - evidence-2
- id: p8453-0
  call: '0x10eddcdde26c705b3d79b60286836485b8df9d8c'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000004f0654395d621de4d1101c0f98c1dba73ca0a61f0000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is:
  - - '0x962c5e8f7117d823988177bc263e4337ea084db4'
    - '0xb4f985142f34bc0a4ea26b2533f15d5a3df4b4c5'
  - 2
  says: 'module 0x10eddcdd needs 2 of 2 modules: 0x962c5e8f, 0xb4f98514'
  for: &id001
  - what
  - evidence-2
- id: p8453-1
  call: '0x962c5e8f7117d823988177bc263e4337ea084db4'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000004f0654395d621de4d1101c0f98c1dba73ca0a61f0000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x962c5e8f sends a domain-8453 message to 0x9890de74
  for: *id001
- id: p8453-2
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000004f0654395d621de4d1101c0f98c1dba73ca0a61f0000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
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
  - '0x0300000001000021050000000000000000000000004f0654395d621de4d1101c0f98c1dba73ca0a61f0000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a domain-8453 message to 0x53718f08
  for: *id001
- id: p8453-5
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000004f0654395d621de4d1101c0f98c1dba73ca0a61f0000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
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
  - '0x0300000001000021050000000000000000000000004f0654395d621de4d1101c0f98c1dba73ca0a61f0000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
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
  - '0x0300000001000021050000000000000000000000004f0654395d621de4d1101c0f98c1dba73ca0a61f0000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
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
  call: '0xb4f985142f34bc0a4ea26b2533f15d5a3df4b4c5'
  fn: paused()(bool)
  is: false
  says: pausable module 0xb4f98514 is not paused, so it passes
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
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: owner()(address)
  is: '0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22'
  says: the route's owner 0x469f45d0 can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x01fc684fb27bbed8ba3c17b62b9299c96edc3d2e'
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: p6122-router
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: routers(uint32)(bytes32)
  args:
  - '6122'
  is: '0x00000000000000000000000058cc0cb6cce9844221f7a425aa04e12449955859'
  says: the route has a router enrolled on domain 6122, so it accepts transfers from it
  for:
  - what
- id: p6122-1
  call: '0x10eddcdde26c705b3d79b60286836485b8df9d8c'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000017ea00000000000000000000000058cc0cb6cce9844221f7a425aa04e124499558590000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is:
  - - '0x962c5e8f7117d823988177bc263e4337ea084db4'
    - '0xb4f985142f34bc0a4ea26b2533f15d5a3df4b4c5'
  - 2
  says: 'module 0x10eddcdd needs 2 of 2 modules: 0x962c5e8f, 0xb4f98514'
  for:
  - what
  - evidence-2
- id: p6122-2
  call: '0x962c5e8f7117d823988177bc263e4337ea084db4'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000017ea00000000000000000000000058cc0cb6cce9844221f7a425aa04e124499558590000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x962c5e8f sends a domain-6122 message to 0x9890de74
  for:
  - what
  - evidence-2
- id: p6122-3
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000017ea00000000000000000000000058cc0cb6cce9844221f7a425aa04e124499558590000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for:
  - what
  - evidence-2
- id: p6122-4
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p6122-5
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000017ea00000000000000000000000058cc0cb6cce9844221f7a425aa04e124499558590000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  says: routing module 0x5777ee08 sends a domain-6122 message to 0x602dac35
  for:
  - what
  - evidence-2
- id: p6122-6
  call: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000017ea00000000000000000000000058cc0cb6cce9844221f7a425aa04e124499558590000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is:
  - - '0xb4017cb11313da30503e9448724dc9036571dcb0'
    - '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  - 1
  says: 'module 0x602dac35 needs 1 of 2 modules: 0xb4017cb1, 0xf1ba8ffa'
  for:
  - what
  - evidence-2
- id: p6122-7
  call: '0xb4017cb11313da30503e9448724dc9036571dcb0'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000017ea00000000000000000000000058cc0cb6cce9844221f7a425aa04e124499558590000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0xb4017cb1 needs 2 of its 2 validators
  for:
  - what
  - evidence-2
  - justification
- id: p6122-7-code
  bytecode: '0xb4017cb11313da30503e9448724dc9036571dcb0'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0xb4017cb1 delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p6122-8
  call: '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000017ea00000000000000000000000058cc0cb6cce9844221f7a425aa04e124499558590000000100000000000000000000000088ac0fc430130983c0ddeb4c22574056d8340ca8'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0xf1ba8ffa needs 2 of its 2 validators
  for:
  - what
  - evidence-2
  - justification
- id: p6122-8-code
  bytecode: '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0xf1ba8ffa delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p6122-9
  call: '0xb4f985142f34bc0a4ea26b2533f15d5a3df4b4c5'
  fn: paused()(bool)
  is: false
  says: pausable module 0xb4f98514 is not paused, so it passes
  for:
  - notes
- id: g-domains
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: domains()(uint32[])
  says: the route enrolls 14 origin domains
  is:
  - '1868'
  - '8453'
  - '34443'
  - '1000001750'
  - '42161'
  - '57073'
  - '16661'
  - '10'
  - '130'
  - '252'
  - '42220'
  - '728126428'
  - '56'
  - '6122'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-delay
  call: '0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22'
  fn: getMinDelay()(uint256)
  says: the route owner 0x469f45d0 is a timelock with a delay of 24 hours
  is: 86400
  for:
  - notes
- id: g-admin-owner
  call: '0x00c5bc6f5c1149e310a3dc7451a55e67c76533e6'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0x469f45d0, which can upgrade the route
  is: '0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22'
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
  call: '0x962c5e8f7117d823988177bc263e4337ea084db4'
  fn: owner()(address)
  is: '0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22'
  says: the route's own routing module 0x962c5e8f is owned by the route's timelock
  for:
  - notes
- id: g-own-pauser
  call: '0xb4f985142f34bc0a4ea26b2533f15d5a3df4b4c5'
  fn: owner()(address)
  is: '0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22'
  says: the route's own pausable module 0xb4f98514 is owned by the route's timelock
  for:
  - notes
- id: g-xerc20-owner
  call: '0x1217bfe6c773eec6cc4a38b5dc45b92292b6e189'
  fn: owner()(address)
  is: '0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22'
  says: the bridged token, which sets the route's mint limit, is owned by the same timelock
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show domain 6122 reaches 2-of-2 ECDSA multisigs through the route's module; mint limit exceeds the lockbox's USDT; withdrawTo pays it; a one-day timelock owns the route."
  claims: "ffc910ce5e8fabdd6c1acbdbbffd040c9d55d665dcf911ccf87c9757f5885f7f"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
- contract-eb2a48dd-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane route pays USDT out of a lockbox holding about 301,189 USDT when a transfer message arrives. A message from domain 6122 passes when both of 2 validators sign with ECDSA, and the route may mint 10,000,000 oUSDT now, so two forged keys can empty the lockbox.

## Evidence

- The [route](https://etherscan.io/address/0x01fc684fb27bbed8ba3c17b62b9299c96edc3d2e#code) mints oUSDT and swaps it at the [lockbox](https://etherscan.io/address/0x6d265c7dd8d76f25155f1a7687c693fdc1220d12#code) for USDT paid to the message's recipient.
- For a domain-6122 message its module reaches the Mailbox default and [a 2-of-2 multisig](https://etherscan.io/address/0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7), checking [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) signatures.
- The [lockbox](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x6d265c7dd8d76f25155f1a7687c693fdc1220d12) holds about 301,189 USDT; the route may mint 10,000,000 oUSDT now.

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox; HypXERC20Lockbox._transferTo mints the bridged token to the route, then lockbox.withdrawTo burns it and pays the underlying token from the lockbox. The mint draws down the route's minting limit, which here exceeds what the lockbox holds. Paths: domain 6122: as below to 0x5777ee08, then 0x602dac35 (1 of 2), 0xb4017cb1 and 0xf1ba8ffa (2-of-2 multisigs); domain 8453: 0x10eddcdd (2 of 2), 0x962c5e8f (routing), 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x53718f08 (1 of 2), 0x5eb42b1b (3-of-5 multisig), 0xeb2a48dd (3-of-5 multisig), 0xb4f98514 (gate, passes). Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0x469f45d0 can set another security module, which is the fix once a post-quantum verifier exists. Guards: the default pause gate 0x123039db is owned by 0x60cc386c, an account without code; the Mailbox owner 0x562dfaac (a Safe needing 6) owns the default and its routing module 0x5777ee08; the route's timelock (one day) owns the route, its proxy admin, its own routing module and pause gate, and the bridged token that sets the mint limit. The path is live.

### Checks

- eth_getCode at block 26,590,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x01fc684fb27bbed8ba3c17b62b9299c96edc3d2e
- EIP-1967 admin slot at block 26,590,000: 0x00c5bc6f5c1149e310a3dc7451a55e67c76533e6
- Sourcify/Blockscout/Routescan for 0x88ac0fc430130983c0ddeb4c22574056d8340ca8: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x01fc684fb27bbed8ba3c17b62b9299c96edc3d2e: verified, name HypXERC20Lockbox
- value at block 26,590,000: 0.00 ETH + 2 priced tokens = $0
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- value.usd is 0: the route holds nothing itself. The basis is escrow: the lockbox's USDT, below the minting limit.
- Every enrolled origin (14) was read with its router as sender: domain 6122 needs the fewest keys, two; 16661 and BSC four; the rest three.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read all 14 origins: domain 6122 passes on 2 of 2 keys, fewer than the Base set the card named; title, what, evidence and justification now name it. Guards read (checks g-*). Confirmed.
