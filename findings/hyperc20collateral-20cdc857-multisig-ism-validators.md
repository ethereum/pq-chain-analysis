---
id: hyperc20collateral-20cdc857-multisig-ism-validators
format: 2
title: "Hyperlane WBTC warp route pays out on two forgeable validator keys"
status: confirmed
severity: MEDIUM
justification: "Forging two of three validator keys releases the collateral; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x20cdc85778b732073f7eecef3df25c0d310f8772"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x20cdc85778b732073f7eecef3df25c0d310f8772#code
  proxy_of: "0x2193b9a68d61db6807fc5d6f7004b97912ade92e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf7bf753605dc10846f1e46373babfc8cd4b88dc6"
value:
  usd: 255823
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security module at a post-quantum verifier once one exists, or stop accepting transfers from domain 999."
evidence_level: bytecode
checks:
- id: token
  call: '0x20cdc85778b732073f7eecef3df25c0d310f8772'
  fn: wrappedToken()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the route's token is WBTC
  for:
  - what
  - evidence-3
- id: symbol
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: symbol()(string)
  is: WBTC
  says: the token is WBTC
  for:
  - evidence-3
- id: balance
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20cdc85778b732073f7eecef3df25c0d310f8772'
  is: 545542994
  says: the route holds about 5.46 WBTC
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0x20cdc85778b732073f7eecef3df25c0d310f8772'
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
- id: router-999
  call: '0x20cdc85778b732073f7eecef3df25c0d310f8772'
  fn: routers(uint32)(bytes32)
  args:
  - '999'
  is: '0x000000000000000000000000efafee2f52c083c5aab09c4af65adc966bbf1479'
  says: the route has a router enrolled on domain 999, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: router-1634493807
  call: '0x20cdc85778b732073f7eecef3df25c0d310f8772'
  fn: routers(uint32)(bytes32)
  args:
  - '1634493807'
  is: '0x555e98304a6df727e1ab59f7879307e6ca9df151d0c18fa813fc8be7c6ed5303'
  says: the route has a router enrolled on domain 1634493807, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: handle
  source: "0x6eaa79591c4c855c464c1d54220c81c2af5c304f"
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: "0x6eaa79591c4c855c464c1d54220c81c2af5c304f"
  file: HypERC20Collateral.sol
  line: 112
  has: wrappedToken._transferTo(_recipient, _amount);
  says: a received transfer pays the collateral to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: release-2
  source: "0x6eaa79591c4c855c464c1d54220c81c2af5c304f"
  file: TokenCollateral.sol
  line: 60
  has: token.safeTransfer(_recipient, _amount);
  says: the library sends the token to the recipient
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
  call: '0x20cdc85778b732073f7eecef3df25c0d310f8772'
  fn: interchainSecurityModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the route sets no security module of its own, so the Mailbox's default applies
  for:
  - what
  - evidence-2
- id: default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the Mailbox's default security module
  for:
  - what
  - evidence-2
- id: p999-0
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000003e7000000000000000000000000efafee2f52c083c5aab09c4af65adc966bbf14790000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for: &id001
  - what
  - evidence-2
- id: p999-1
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p999-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000003e7000000000000000000000000efafee2f52c083c5aab09c4af65adc966bbf14790000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  says: routing module 0x5777ee08 sends a domain-999 message to 0x31323033
  for: *id001
- id: p999-3
  call: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000003e7000000000000000000000000efafee2f52c083c5aab09c4af65adc966bbf14790000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is:
  - - '0xb132f197e02acf6f7654376856acdb680c4bc9b9'
    - '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e'
  - 1
  says: 'module 0x31323033 needs 1 of 2 modules: 0xb132f197, 0xc81a3450'
  for: *id001
- id: p999-4
  call: '0xb132f197e02acf6f7654376856acdb680c4bc9b9'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000003e7000000000000000000000000efafee2f52c083c5aab09c4af65adc966bbf14790000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is:
  - - '0x04d949c615c9976f89595ddcb9008c92f8ba7278'
    - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0xb132f197 needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p999-4-code
  bytecode: '0xb132f197e02acf6f7654376856acdb680c4bc9b9'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0xb132f197 delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p999-5
  call: '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000003e7000000000000000000000000efafee2f52c083c5aab09c4af65adc966bbf14790000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is:
  - - '0x04d949c615c9976f89595ddcb9008c92f8ba7278'
    - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0xc81a3450 needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p999-5-code
  bytecode: '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0xc81a3450 delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p1634493807-0
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001616c656f000000000000000000000000879307e6ca9df151d0c18fa813fc8be7c6ed53030000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for: &id002
  - what
  - evidence-2
- id: p1634493807-1
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p1634493807-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001616c656f000000000000000000000000879307e6ca9df151d0c18fa813fc8be7c6ed53030000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is: '0xb357df70cc6ece91d012b9c028a5dafbc767fa71'
  says: routing module 0x5777ee08 sends a domain-1634493807 message to 0xb357df70
  for: *id002
- id: p1634493807-3
  call: '0xb357df70cc6ece91d012b9c028a5dafbc767fa71'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001616c656f000000000000000000000000879307e6ca9df151d0c18fa813fc8be7c6ed53030000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is:
  - - '0x11f145b615f8f7854bdbe08727b7e90fcdf55bec'
    - '0x6a59e9cd52006ed0fe622c6c817de277ab21b10f'
  - 1
  says: 'module 0xb357df70 needs 1 of 2 modules: 0x11f145b6, 0x6a59e9cd'
  for: *id002
- id: p1634493807-4
  call: '0x11f145b615f8f7854bdbe08727b7e90fcdf55bec'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001616c656f000000000000000000000000879307e6ca9df151d0c18fa813fc8be7c6ed53030000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0x98ea4149045841d5d0423198bc3ad754227e8185'
    - '0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 3
  says: multisig module 0x11f145b6 needs 3 of its 4 validators
  for:
  - what
  - evidence-2
  - justification
- id: p1634493807-4-code
  bytecode: '0x11f145b615f8f7854bdbe08727b7e90fcdf55bec'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0x11f145b6 delegates to the multisig code 0x5371942d
  for:
  - notes
- id: p1634493807-5
  call: '0x6a59e9cd52006ed0fe622c6c817de277ab21b10f'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001616c656f000000000000000000000000879307e6ca9df151d0c18fa813fc8be7c6ed53030000000100000000000000000000000020cdc85778b732073f7eecef3df25c0d310f8772'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0x98ea4149045841d5d0423198bc3ad754227e8185'
    - '0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 3
  says: multisig module 0x6a59e9cd needs 3 of its 4 validators
  for:
  - what
  - evidence-2
  - justification
- id: p1634493807-5-code
  bytecode: '0x6a59e9cd52006ed0fe622c6c817de277ab21b10f'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0x6a59e9cd delegates to the multisig code 0xd4dacca0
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
  call: '0x20cdc85778b732073f7eecef3df25c0d310f8772'
  fn: owner()(address)
  is: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  says: the route's owner 0x738bb9f2 can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: "0x6eaa79591c4c855c464c1d54220c81c2af5c304f"
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: g-domains
  call: '0x20cdc85778b732073f7eecef3df25c0d310f8772'
  fn: domains()(uint32[])
  says: the route enrolls 2 origin domains
  is:
  - '1634493807'
  - '999'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-threshold
  call: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  fn: getThreshold()(uint256)
  says: the route owner 0x738bb9f2 is a Safe that needs 2 of its 3 owners
  is: 2
  for:
  - notes
- id: g-admin-owner
  call: '0xf7bf753605dc10846f1e46373babfc8cd4b88dc6'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0x738bb9f2, which can upgrade the route
  is: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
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
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000002193b9a68d61db6807fc5d6f7004b97912ade92e000000000000000000000000000000000000000000000000000000000000060500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a2500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000dc4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000015fc00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001967000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019df00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002b5600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002cff00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002ed500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003142000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000034ca000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000037fe00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003d840000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x879f30a5f230650ce4119509f42818eb9fc320267ba06167c7b37b7cc29e82d8"
  says: "this contract's code, its 13 immutable words zeroed, hashes to this"
  for: [action, evidence-1, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000006eaa79591c4c855c464c1d54220c81c2af5c304f000000000000000000000000000000000000000000000000000000000000060500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a2500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000dc4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000015fc00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001967000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019df00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002b5600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002cff00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002ed500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003142000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000034ca000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000037fe00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003d840000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x879f30a5f230650ce4119509f42818eb9fc320267ba06167c7b37b7cc29e82d8"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show the Mailbox delivers only after the default module, whose domain-999 path ends in 2-of-3 ECDSA multisigs; handle pays WBTC held; owner Safe can set the module; path live."
  claims: "f990066cc4ac231ac55a3ea2eced2fe50039d7306c490f78d27089e638ea8dbf"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "47b573d23c79b446dadadac62e557d46abac1f587ca274a9665f309059d92d29"
related: []
---

## What happens

This Hyperlane warp route holds about 5.46 WBTC as collateral and pays it to the recipient of a transfer message. A message from domain 999 passes when 2 of 3 validators sign with ECDSA, and one from domain 1634493807 when 3 of 4 do, so two forged keys can release the collateral.

## Evidence

- The [route](https://etherscan.io/address/0x6eaa79591c4c855c464c1d54220c81c2af5c304f#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has routers enrolled on domains 999 and 1634493807.
- It sets no module of its own; the Mailbox default reaches [a 2-of-3 multisig](https://etherscan.io/address/0xb132f197e02acf6f7654376856acdb680c4bc9b9) for domain 999, checking [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) signatures.
- It holds about 5.46 [WBTC](https://etherscan.io/token/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599?a=0x20cdc85778b732073f7eecef3df25c0d310f8772).

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and the collateral transfer pays them from the route's balance. Paths: domain 999: 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x31323033 (1 of 2), 0xb132f197 (2-of-3 multisig), 0xc81a3450 (2-of-3 multisig); domain 1634493807: 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0xb357df70 (1 of 2), 0x11f145b6 (3-of-4 multisig), 0x6a59e9cd (3-of-4 multisig). The pausable module on the way is not paused. Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0x738bb9f2 can set another security module, which is the fix once a post-quantum verifier exists. Guards: the pausable module 0x123039db is not paused and is owned by 0x60cc386c, an account without code; the Mailbox owner 0x562dfaac, a Safe needing 6 signatures, owns the default module and the default routing module 0x5777ee08, so it can reroute any origin; the route owner, a Safe needing 2 of 3, also owns the proxy admin. The path is live: the routers are enrolled and nothing on it is paused.

### Checks

- eth_getCode at block 26,590,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x2193b9a68d61db6807fc5d6f7004b97912ade92e
- EIP-1967 admin slot at block 26,590,000: 0xf7bf753605dc10846f1e46373babfc8cd4b88dc6
- Sourcify/Blockscout/Routescan for 0x20cdc85778b732073f7eecef3df25c0d310f8772: verified, name TransparentUpgradeableProxy
- Etherscan shows source for 0x2193b9a68d61db6807fc5d6f7004b97912ade92e only as a Similar Match of 0x6eaa79591c4c855c464c1d54220c81c2af5c304f, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,590,000: 0.00 ETH + 1 priced token = $255,823
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- Neither validator set (2-of-3 on domain 999, 3-of-4 on domain 1634493807) has a card of its own, so related stays empty.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read every enrolled origin (the card names the cheapest set) and the guards: owners, pause gates, proxy admin; checks g-* added. Confirmed.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
