---
id: hyperc20collateral-67899664-multisig-ism-validators
format: 2
title: "Hyperlane USDC route with gated modules pays out on two forgeable keys"
status: confirmed
severity: MEDIUM
justification: "Forging two validator keys of one origin releases the collateral; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  name:
  project:
  label:
  code: bytecode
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
action: "Point the route's security module at a post-quantum verifier once one exists, or stop accepting transfers from domain 1633970780."
evidence_level: bytecode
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
  source: "0x2f0fe761c8decb9ddb74875e1f0a124b127d32cb"
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: "0x2f0fe761c8decb9ddb74875e1f0a124b127d32cb"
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
  source: "0x2f0fe761c8decb9ddb74875e1f0a124b127d32cb"
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: p1633970780-router
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
  fn: routers(uint32)(bytes32)
  args:
  - '1633970780'
  is: '0x0000c0d97e55581082cb5e94d294786286b7b82d148c762009aa3ca109aa073d'
  says: the route has a router enrolled on domain 1633970780, so it accepts transfers from it
  for:
  - what
- id: p1633970780-1
  call: '0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000161646a5c0000c0d97e55581082cb5e94d294786286b7b82d148c762009aa3ca109aa073d0000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x3ede2f2e4ba434242eb1865f52d279da43cbfd02'
    - '0x435e9f0e54af1e0c37a6075233059f7625f2cfc9'
    - '0x52d10c47e9e4a20e4561271a8440e32c44c00f45'
  - 3
  says: 'module 0xa076bf16 needs 3 of 3 modules: 0x3ede2f2e, 0x435e9f0e, 0x52d10c47'
  for:
  - what
  - evidence-2
- id: p1633970780-2
  call: '0x3ede2f2e4ba434242eb1865f52d279da43cbfd02'
  fn: route(bytes)(address)
  args:
  - '0x030000000161646a5c0000c0d97e55581082cb5e94d294786286b7b82d148c762009aa3ca109aa073d0000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x3ede2f2e sends a domain-1633970780 message to 0x9890de74
  for:
  - what
  - evidence-2
- id: p1633970780-3
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000161646a5c0000c0d97e55581082cb5e94d294786286b7b82d148c762009aa3ca109aa073d0000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for:
  - what
  - evidence-2
- id: p1633970780-4
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p1633970780-5
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x030000000161646a5c0000c0d97e55581082cb5e94d294786286b7b82d148c762009aa3ca109aa073d0000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is: '0x7954665de081393266ce512464635ae49193667b'
  says: routing module 0x5777ee08 sends a domain-1633970780 message to 0x7954665d
  for:
  - what
  - evidence-2
- id: p1633970780-6
  call: '0x7954665de081393266ce512464635ae49193667b'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000161646a5c0000c0d97e55581082cb5e94d294786286b7b82d148c762009aa3ca109aa073d0000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb'
    - '0xe50d5fc69b9eda8697d1d4233796971503f62943'
  - 1
  says: 'module 0x7954665d needs 1 of 2 modules: 0x35d1bb6d, 0xe50d5fc6'
  for:
  - what
  - evidence-2
- id: p1633970780-7
  call: '0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000161646a5c0000c0d97e55581082cb5e94d294786286b7b82d148c762009aa3ca109aa073d0000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xc61209c6b133791c729d0cbe49d6da96c30a515f'
  - 2
  says: multisig module 0x35d1bb6d needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p1633970780-7-code
  bytecode: '0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0x35d1bb6d delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p1633970780-8
  call: '0xe50d5fc69b9eda8697d1d4233796971503f62943'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000161646a5c0000c0d97e55581082cb5e94d294786286b7b82d148c762009aa3ca109aa073d0000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd1069'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xc61209c6b133791c729d0cbe49d6da96c30a515f'
  - 2
  says: multisig module 0xe50d5fc6 needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p1633970780-8-code
  bytecode: '0xe50d5fc69b9eda8697d1d4233796971503f62943'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0xe50d5fc6 delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p1633970780-10
  call: '0x52d10c47e9e4a20e4561271a8440e32c44c00f45'
  fn: paused()(bool)
  is: false
  says: pausable module 0x52d10c47 is not paused, so it passes
  for:
  - notes
- id: g-domains
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
  fn: domains()(uint32[])
  says: the route enrolls 4 origin domains
  is:
  - '42161'
  - '8453'
  - '1633970780'
  - '1399811149'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-threshold
  call: '0x995a921d333029512aa166885856c8af760e9381'
  fn: getThreshold()(uint256)
  says: the route owner 0x995a921d is a Safe that needs 2 of its 3 owners
  is: 2
  for:
  - notes
- id: g-admin-owner
  call: '0x568c65bbdaf08e0cce564db8a9e9fcac90f5edda'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0x995a921d, which can upgrade the route
  is: '0x995a921d333029512aa166885856c8af760e9381'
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

- id: g-blacklist-owner
  call: '0x435e9f0e54af1e0c37a6075233059f7625f2cfc9'
  fn: owner()(address)
  is: '0x995a921d333029512aa166885856c8af760e9381'
  says: the blacklist module 0x435e9f0e is owned by the route's Safe
  for:
  - notes
- id: g-own-pauser
  call: '0x52d10c47e9e4a20e4561271a8440e32c44c00f45'
  fn: owner()(address)
  is: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  says: the route's own pausable module 0x52d10c47 has the same owner as the default one
  for:
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000008cfec459f62055ed3104a577c6613522c10b55c4000000000000000000000000000000000000000000000000000000000000066300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000f900000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000111a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020a7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000023290000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xb53cdaea58c76d0b7b6f346694b2c3d5071bb9f2199bb6f7929b2f12cd95d9d4"
  says: "this contract's code, its 6 immutable words zeroed, hashes to this"
  for: [action, evidence-1, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000002f0fe761c8decb9ddb74875e1f0a124b127d32cb000000000000000000000000000000000000000000000000000000000000066300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000f900000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000111a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020a7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000023290000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xb53cdaea58c76d0b7b6f346694b2c3d5071bb9f2199bb6f7929b2f12cd95d9d4"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, justification, notes, what]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show the 3-of-3 module passes a domain-1633970780 message on a 2-of-3 ECDSA multisig; blacklist and pause gates pass; handle pays USDC held; route Safe owns the setter."
  claims: "6c46cb1f7d27ada241d02edc51f31e708e1a218c3907ca1e65cc889666f1dc9d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "d957e87235c88ce0657812fb67ce1536c0a56f6ef3af70a3c4b99128bf3990af"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
- contract-eb2a48dd-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane warp route holds about 193,828 USDC as collateral and pays it to the recipient of a transfer message. Its module adds a blacklist and a pause gate, but a message from domain 1633970780 still passes when 2 of 3 validators sign with ECDSA, so two forged keys can release it.

## Evidence

- The [route](https://etherscan.io/address/0x2f0fe761c8decb9ddb74875e1f0a124b127d32cb#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has routers enrolled on four origins, domain 1633970780 and Base among them.
- For a domain-1633970780 message its 3-of-3 module reaches the Mailbox default and [a 2-of-3 multisig](https://etherscan.io/address/0xe50d5fc69b9eda8697d1d4233796971503f62943), checking [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) signatures.
- It holds about 193,828 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x67899664446ccfadf75e0d3f5668be262acd1069).

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and the collateral transfer pays them from the route's balance. Paths: domain 1633970780: as below to 0x5777ee08, then 0x7954665d (1 of 2), 0x35d1bb6d and 0xe50d5fc6 (2-of-3 multisigs); domain 8453: 0xa076bf16 (3 of 3), 0x3ede2f2e (routing), 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x53718f08 (1 of 2), 0x5eb42b1b (3-of-5 multisig), 0xeb2a48dd (3-of-5 multisig), 0x435e9f0e (gate, passes), 0x52d10c47 (gate, passes). The blacklist module 0x435e9f0e (unverified; its dispatcher has blacklistedIds and blacklist) rejects only ids its owner listed, so a new forged message passes it; the pausable modules are not paused. Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0x995a921d can set another security module, which is the fix once a post-quantum verifier exists. Guards: 0x3ede2f2e sends these origins to the Mailbox default; the Mailbox owner 0x562dfaac (a Safe needing 6) owns the default and its routing module 0x5777ee08; both pause gates belong to 0x60cc386c, an account without code; the route's Safe (2 of 3) owns the blacklist and the proxy admin. The path is live.

### Checks

- EIP-1967 implementation slot at block 26,590,000: 0x8cfec459f62055ed3104a577c6613522c10b55c4
- EIP-1967 admin slot at block 26,590,000: 0x568c65bbdaf08e0cce564db8a9e9fcac90f5edda
- Sourcify/Blockscout/Routescan for 0x67899664446ccfadf75e0d3f5668be262acd1069: verified, name TransparentUpgradeableProxy
- Etherscan shows source for 0x8cfec459 only as a Similar Match of 0x2f0fe761: the same code but for immutable words (`same-code`), so the source lines are read there.
- value at block 26,590,000: 0.00 ETH + 1 priced token = $193,807
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- The blacklist module's role is read from its selectors (blacklistedIds(bytes32), blacklist(bytes32[])), not from verified source.
- Every enrolled origin was read with its router as sender: domain 1633970780 needs the fewest keys, two; 42161, Base and 1399811149 three.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read all four origins: domain 1633970780 passes on 2 of 3 keys, fewer than the Base set the card named; title, what, evidence, justification and action now name it. Guards read (checks g-*). Confirmed.
- 2026-12-27: source facts corrected (#5760).
