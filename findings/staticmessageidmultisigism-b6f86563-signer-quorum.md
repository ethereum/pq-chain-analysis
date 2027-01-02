---
id: staticmessageidmultisigism-b6f86563-signer-quorum
format: 2
title: Hyperlane module of the Pangea bridge trusts one ECDSA validator key
status: confirmed
severity: HIGH
justification: Two forged keys mint coins that dilute every holder, and nobody who runs the bridge can change the check.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xb6f86563ffb3eafe60421f503c7e60766d960374'
  name: StaticMessageIdMultisigIsm
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xb6f86563ffb3eafe60421f503c7e60766d960374#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: null
  basis: market-cap
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Ask Hyperlane's Safe to upgrade the Mailbox to block or re-check these routes, and deploy a bridge that accepts post-quantum modules.
evidence_level: source
checks:
- id: vt
  call: '0xb6f86563ffb3eafe60421f503c7e60766d960374'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: the module names one validator and a threshold of one
  for:
  - what
  - evidence-1
  - justification
  is:
  - - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 1
- id: set-in-code
  bytecode: '0xb6f86563ffb3eafe60421f503c7e60766d960374'
  has: 000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03
  says: the validator stands in the module's own code, so nothing can change it
  for:
  - evidence-1
  - upgradeable
  - justification
  - notes
- id: meta
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 25
  has: return abi.decode(MetaProxy.metadata(), (address[], uint8));
  says: validators and threshold are read from the module's own code
  for:
  - evidence-1
  - upgradeable
  - justification
  - notes
- id: recover
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines:
  - 81
  - 96
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: verify requires a threshold and recovers one signature per step, matching listed validators
  for:
  - what
  - evidence-1
  - justification
- id: clone
  bytecode: '0xb6f86563ffb3eafe60421f503c7e60766d960374'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a1420
  says: the code is a small proxy that pushes this one implementation address
  for:
  - upgradeable
  - notes
- id: no-owner
  call: '0xb6f86563ffb3eafe60421f503c7e60766d960374'
  fn: owner()(address)
  reverts: true
  says: the module answers no owner call
  for:
  - admin
  - notes
- id: route-1
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: ismOf(uint32)(address)
  args:
  - 4663
  says: the bridge's Hyperlane adapter checks messages from Robinhood Chain with 0xdcb699f8
  for: &id001
  - what
  - evidence-2
  is: '0xdcb699f88c288c85cd64a4312276992beb2c8866'
- id: pair-1
  call: '0xdcb699f88c288c85cd64a4312276992beb2c8866'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: 0xdcb699f8 wants both of its two modules, this one among them
  for: *id001
  is:
  - - '0xb6f86563ffb3eafe60421f503c7e60766d960374'
    - '0xf73c4ed8aa3deb69aa57f5a0564a4325c571775a'
  - 2
- id: vt-partner-1
  call: '0xf73c4ed8aa3deb69aa57f5a0564a4325c571775a'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: the other module on this route names one validator and a threshold of one
  for:
  - what
  - evidence-2
  - justification
  is:
  - - '0xcb999d5998c4bbcb4a94253ff6c02f3ada153e18'
  - 1
- id: pcid-1
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: pcidOf(uint8,uint32)(uint32)
  args:
  - 2
  - 4663
  says: the bridge maps origin domain 4663 to pcid 4663 for transport 2
  for:
  - what
  - notes
  is: 4663
- id: fresh-1
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: consumed(bytes32)(bool)
  args:
  - 8c5430564d1414761bbbdf0e8369c1a13a3532d5457f26122b48a9ef369cada3
  says: the forged message id is not consumed at the block
  for:
  - what
  - notes
  is: false
- id: forged
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000360000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f50300000007000012370000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5050002000000123700000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0xb6f86563ffb3eafe60421f503c7e60766d960374':
      code: '0x600160005260206000f3'
    '0xf73c4ed8aa3deb69aa57f5a0564a4325c571775a':
      code: '0x600160005260206000f3'
  says: with both modules made to accept, a made-up message from Robinhood Chain mints 1,000,000 coins to an empty address
  for:
  - what
  - evidence-2
  - justification
  - notes
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000038d7ea4c68000'
- id: route-2
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: ismOf(uint32)(address)
  args:
  - 99901
  says: the bridge's Hyperlane adapter checks messages from Elysium with 0x1a4ee312
  for: &id002
  - what
  is: '0x1a4ee312771d7642ae6207ff0c6d54bd3609b383'
- id: pair-2
  call: '0x1a4ee312771d7642ae6207ff0c6d54bd3609b383'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: 0x1a4ee312 wants both of its two modules, this one among them
  for: *id002
  is:
  - - '0x8b106a39cc6f87fc193999a8011f7d0aacdf2558'
    - '0xb6f86563ffb3eafe60421f503c7e60766d960374'
  - 2
- id: vt-partner-2
  call: '0x8b106a39cc6f87fc193999a8011f7d0aacdf2558'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: the other module on this route names one validator and a threshold of one
  for:
  - what
  - evidence-2
  - justification
  is:
  - - '0x4e8029e1a93022767c7c42866a90a9e600f7fcbc'
  - 1
- id: pcid-2
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: pcidOf(uint8,uint32)(uint32)
  args:
  - 2
  - 99901
  says: the bridge maps origin domain 99901 to pcid 99901 for transport 2
  for:
  - what
  - notes
  is: 99901
- id: fresh-2
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: consumed(bytes32)(bool)
  args:
  - 309dfeedc56ecb2c6ed27ad2ed713368be3c1c894ceda9c879942419a0de1146
  says: the forged message id is not consumed at the block
  for:
  - what
  - notes
  is: false
- id: forged-2
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000360000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f503000000070001863d0000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5050002000001863d00000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0x8b106a39cc6f87fc193999a8011f7d0aacdf2558':
      code: '0x600160005260206000f3'
    '0xb6f86563ffb3eafe60421f503c7e60766d960374':
      code: '0x600160005260206000f3'
  says: with both modules made to accept, a made-up message from Elysium mints 1,000,000 coins to an empty address
  for:
  - what
  - evidence-2
  - justification
  - notes
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000038d7ea4c68000'
- id: route-3
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: ismOf(uint32)(address)
  args:
  - 1399811149
  says: the bridge's Hyperlane adapter checks messages from Solana with 0x5f89a0dc
  for: &id003
  - what
  is: '0x5f89a0dc38a657f821890d92606be6c8eddac838'
- id: pair-3
  call: '0x5f89a0dc38a657f821890d92606be6c8eddac838'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: 0x5f89a0dc wants both of its two modules, this one among them
  for: *id003
  is:
  - - '0x1227e98d6b51ebae3a725e51acf416227966db76'
    - '0xb6f86563ffb3eafe60421f503c7e60766d960374'
  - 2
- id: vt-partner-3
  call: '0x1227e98d6b51ebae3a725e51acf416227966db76'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: the other module on this route names one validator and a threshold of one
  for:
  - what
  - evidence-2
  - justification
  is:
  - - '0xc2fcc75652dd57744059299e269fb2b693827701'
  - 1
- id: pcid-3
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: pcidOf(uint8,uint32)(uint32)
  args:
  - 2
  - 1399811149
  says: the bridge maps origin domain 1399811149 to pcid 1399811149 for transport 2
  for:
  - what
  - notes
  is: 1399811149
- id: fresh-3
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: consumed(bytes32)(bool)
  args:
  - fa82108871c1cc4f4fd02241e008b8692154722d8a36f3a6ab9bb32ba59587ed
  says: the forged message id is not consumed at the block
  for:
  - what
  - notes
  is: false
- id: forged-3
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000360000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f50300000007536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505000200536f6c4d00000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0x1227e98d6b51ebae3a725e51acf416227966db76':
      code: '0x600160005260206000f3'
    '0xb6f86563ffb3eafe60421f503c7e60766d960374':
      code: '0x600160005260206000f3'
  says: with both modules made to accept, a made-up message from Solana mints 1,000,000 coins to an empty address
  for:
  - what
  - evidence-2
  - justification
  - notes
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000038d7ea4c68000'
- id: forged-one
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000360000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f50300000007000012370000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5050002000000123700000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0xb6f86563ffb3eafe60421f503c7e60766d960374':
      code: '0x600160005260206000f3'
  says: with only this module made to accept, the Mailbox refuses the message and nothing is minted
  for:
  - what
  - notes
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
- id: adapter-of
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: adapterOf(uint8)(address)
  args:
  - 2
  says: the bridge's Hyperlane transport (2) is the adapter at the block
  for:
  - what
  - evidence-3
  - notes
  is: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
- id: settransport-src
  source: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  file: src/v4/bridge/PangeaBridgeV4.sol
  lines:
  - 117
  - 125
  has: if (adapterOf[tid] != address(0)) revert AdapterExists(tid);
  says: setTransport refuses a transport whose adapter is already set
  for:
  - justification
  - evidence-3
  - notes
- id: adapter-fixed
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: setTransport(uint8,address)
  args:
  - 2
  - '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  from: '0xb791cb08878255968e2abc99b7cf0eaa22bd7fc6'
  reverts_with: '0x63629d7a'
  says: 'the bridge refuses to let its owner replace the Hyperlane adapter: one is already set'
  for:
  - justification
  - evidence-3
  - notes
- id: settransport-other
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: setTransport(uint8,address)
  args:
  - 2
  - '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot call setTransport
  for:
  - justification
  - evidence-3
  - notes
- id: replace-src
  source: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  file: src/v4/bridge/transports/HyperlaneAdapterV4.sol
  lines:
  - 210
  - 215
  has: _checkIsm(ism, ours, side, sideThreshold);
  says: replacing a route's check keeps the bridge's own validator module and runs _checkIsm
  for:
  - evidence-3
  - justification
  - notes
- id: only-ecdsa
  source: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  file: src/v4/bridge/transports/HyperlaneAdapterV4.sol
  lines:
  - 143
  - 144
  has: multisigFactory.getAddress(vs, lt) != mods[i]
  says: _checkIsm accepts only modules of the one ECDSA multisig factory
  for:
  - evidence-3
  - justification
  - notes
- id: keeps-ours
  source: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  file: src/v4/bridge/transports/HyperlaneAdapterV4.sol
  lines:
  - 156
  - 157
  has: if (!found || ours == address(0)) revert IsmWithoutOurs(ism);
  says: a replacement ISM must include the bridge's own validator module
  for:
  - evidence-3
  - justification
  - notes
- id: setism-src
  source: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  file: src/v4/bridge/transports/HyperlaneAdapterV4.sol
  lines:
  - 188
  - 202
  has: if (ismOf[origin] != address(0)) revert IsmExists(origin);
  says: setIsm refuses an origin that already has an ISM
  for:
  - evidence-3
  - justification
  - notes
- id: setism-fixed
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: setIsm(uint32,address,address,address[],uint8)
  args:
  - 4663
  - '0xdcb699f88c288c85cd64a4312276992beb2c8866'
  - '0xcb999d5998c4bbcb4a94253ff6c02f3ada153e18'
  - - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 1
  from: '0xb791cb08878255968e2abc99b7cf0eaa22bd7fc6'
  reverts_with: '0x7db5b1dc'
  says: setIsm refuses an origin that already has an ISM
  for:
  - justification
  - evidence-3
  - notes
- id: setism-other
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: setIsm(uint32,address,address,address[],uint8)
  args:
  - 4663
  - '0xdcb699f88c288c85cd64a4312276992beb2c8866'
  - '0xcb999d5998c4bbcb4a94253ff6c02f3ada153e18'
  - - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 1
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot call setIsm
  for:
  - justification
  - notes
- id: multisig-factory
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: multisigFactory()(address)
  says: the adapter's pinned multisig factory is 0xfa21d962
  for:
  - evidence-3
  - justification
  - notes
  is: '0xfa21d9628adce86531854c2b7ef00f07394b0b69'
- id: factory-impl
  call: '0xfa21d9628adce86531854c2b7ef00f07394b0b69'
  fn: implementation()(address)
  says: the factory produces modules on the ECDSA StaticMessageIdMultisigIsm implementation
  for:
  - evidence-3
  - justification
  - notes
  is: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
- id: ism-factory
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: ismFactory()(address)
  says: the adapter's pinned aggregation factory is 0x46fa191a
  for:
  - evidence-3
  - justification
  - notes
  is: '0x46fa191ad972d9674ed752b69f9659a0d7b22846'
- id: replace-owner
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  data: '0x25846fd00000000000000000000000000000000000000000000000000000000000001237000000000000000000000000dcb699f88c288c85cd64a4312276992beb2c8866000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  from: '0xb791cb08878255968e2abc99b7cf0eaa22bd7fc6'
  says: the bridge's owner can call replaceIsm with the current ECDSA ISM
  for:
  - justification
  - evidence-3
  - action
  - notes
  is: 0x
- id: replace-other
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: replaceIsm(uint32,address,address[],uint8)
  args:
  - 4663
  - '0xdcb699f88c288c85cd64a4312276992beb2c8866'
  - - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 1
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot call replaceIsm
  for:
  - justification
  - evidence-3
  - notes
- id: replace-non-ecdsa
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: replaceIsm(uint32,address,address[],uint8)
  args:
  - 4663
  - '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  - []
  - 0
  from: '0xb791cb08878255968e2abc99b7cf0eaa22bd7fc6'
  reverts: true
  says: replaceIsm refuses a non-ECDSA ISM
  for:
  - justification
  - evidence-3
  - notes
- id: receive-src
  source: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  file: src/v4/bridge/PangeaBridgeV4.sol
  lines:
  - 302
  - 337
  has: if (msg.sender != adapterOf[tid] || msg.sender == address(0)) revert NotAdapter();
  says: a message is accepted only from the set adapter, with the route's peer, chain pair, fresh id and listed coin; no receive pause
  for:
  - what
  - justification
  - notes
- id: listed-src
  source: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  file: src/v4/bridge/BridgeStateV4.sol
  lines:
  - 277
  - 289
  has: if ((a & b) >> tid & 1 == 0) revert TransportNotListed(tid);
  says: the coin must list the origin chain and transport 2
  for:
  - what
  - notes
- id: mint-src
  source: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  file: src/v4/bridge/PangeaBridgeV4.sol
  line: 476
  has: 'if (credited != 0) PangeaCoinV4(c.token).bridgeMint(composed ? address(this) : to, credited);'
  says: an accepted plain message mints the message's amount to its recipient
  for:
  - what
  - evidence-2
  - notes
- id: coin-mint
  source: '0x813d705a97a8600ce28651e119ef57338181b6ea'
  file: src/v4/bridge/PangeaCoinV4.sol
  lines:
  - 188
  - 191
  has: function bridgeMint(address to, uint256 amount) external {
  says: the coin mints only for the bridge, with no cap in bridgeMint
  for:
  - what
  - evidence-2
  - notes
- id: coin-supply
  call: '0x813d705a97a8600ce28651e119ef57338181b6ea'
  fn: totalSupply()(uint256)
  says: the minted coin's reported supply is 6,000,000,000 at the block
  for:
  - what
  - notes
  is: '6000000000000000000'
- id: coin-local
  call: '0x813d705a97a8600ce28651e119ef57338181b6ea'
  fn: localSupply()(uint256)
  says: the minted coin's local supply is 1,000,000,000 at the block
  for:
  - what
  - notes
  is: '1000000000000000000'
- id: mailbox-admin
  storage: '0xc005dc82818d67af737725bd4bf75435d065d239'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  says: the Mailbox is an upgradeable proxy; this is its admin contract
  for:
  - action
  - justification
  - notes
  is: '0x00000000000000000000000075ee15ee1b4a75fa3e2fdf5df3253c25599cc659'
- id: mailbox-impl
  storage: '0xc005dc82818d67af737725bd4bf75435d065d239'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the Mailbox runs the Hyperlane Mailbox implementation 0x7b4d881c
  for:
  - action
  - justification
  - notes
  is: '0x0000000000000000000000007b4d881c122a5e61adcffb56a2e3ce9927d53455'
- id: mailbox-owner
  call: '0x75ee15ee1b4a75fa3e2fdf5df3253c25599cc659'
  fn: owner()(address)
  says: Hyperlane's Safe owns that admin contract, so it can upgrade the Mailbox
  for:
  - action
  - justification
  - notes
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
- id: mailbox-own-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: owner()(address)
  says: the Mailbox's own owner is the same Safe
  for:
  - action
  - justification
  - notes
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
- id: upgrade-src
  source: '0x75ee15ee1b4a75fa3e2fdf5df3253c25599cc659'
  file: ProxyAdmin.sol
  line: 7730
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the Mailbox admin's upgrade function is owner-only
  for:
  - action
  - justification
  - notes
- id: mailbox-upgrade-owner
  call: '0x75ee15ee1b4a75fa3e2fdf5df3253c25599cc659'
  data: '0x99a88ec4000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000007b4d881c122a5e61adcffb56a2e3ce9927d53455'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the Safe can upgrade the Mailbox through its admin contract
  for:
  - action
  - justification
  - notes
  is: 0x
- id: mailbox-upgrade-other
  call: '0x75ee15ee1b4a75fa3e2fdf5df3253c25599cc659'
  fn: upgrade(address,address)
  args:
  - '0xc005dc82818d67af737725bd4bf75435d065d239'
  - '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot upgrade the Mailbox
  for:
  - action
  - justification
  - notes
- id: safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  says: the Mailbox's owner is a Safe that needs six signatures
  for:
  - action
  - justification
  - notes
  is: 6
- id: safe-version
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  says: the owner is a Safe 1.3.0
  for:
  - notes
  is: 1.3.0
- id: safe-nonce
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: nonce()(uint256)
  says: the Safe has executed 55 transactions, so it is live
  for:
  - action
  - notes
  is: 55
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13115
  - 13119
  has: function process(bytes calldata _metadata, bytes calldata _message)
  says: a relayer delivers a message through the Mailbox; no validator sends it
  for:
  - what
  - justification
  - notes
- id: mailbox-verify
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
  - notes
- id: send-burns
  source: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  file: src/v4/bridge/PangeaBridgeV4.sol
  line: 182
  has: PangeaCoinV4(c.token).bridgeBurn(msg.sender, burnLD - fee);
  says: the bridge burns what it sends to another chain; it locks nothing
  for:
  - justification
  - notes
- id: peers-burn
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/f59cf82a70f8d3601ae510a8cc17008f479b43dc/peer-chains/README.md'
  says: Solana's bridge burns what it sends here too, and the same bridge code runs on Base, BNB Chain and Robinhood Chain
  for:
  - justification
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ac09-73a3-72a6-a04a-6d845b6fe92a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at block 26,700,000: all checks hold. One validator is fixed in code, each of its three routes needs both 1-of-1 modules, the bridge owner can't move off ECDSA, and Hyperlane's Safe can upgrade the Mailbox (step 3, MEDIUM)."
  claims: "f56c59ab38201b6e47aa2042a3364e718042ddff02992df078a373931d2cb26b"
- who: "skylenet:T-01a2ac09-73a3-72a6-a04a-6d845b6fe92a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at block 26,700,000: checks hold. One validator is fixed in code, its three routes need both modules, the bridge owner can't move off ECDSA; Hyperlane's Safe's Mailbox upgrade is an outside party's action, not a fix (R2: CRITICAL)."
  claims: "929aaa7703cd7f875171b92232316f807e48debb93fca3e1227d5e0ba392776d"
related:
- contract-b6f86563-fixed-signer
---

## What happens

This Hyperlane module passes a message to the Pangea bridge when its one validator signed it with ECDSA. The bridge asks it and a second such module about messages from Robinhood Chain, Elysium and Solana. A quantum attacker with both keys can fake a message and mint the bridge's coins.

## Evidence

- [The module](https://etherscan.io/address/0xb6f86563ffb3eafe60421f503c7e60766d960374#code) names its one validator in its own code, so nothing can change it.
- [The bridge](https://etherscan.io/address/0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880) mints on a message that passes: with both modules made to accept, a made-up one from Robinhood Chain mints 1,000,000 coins.
- [The adapter](https://etherscan.io/address/0x0dc0deb0c095b871acaf108b454177e5cf65ebf5#code) takes only ECDSA modules of one factory, and the bridge refuses to replace an adapter once it is set; [the Mailbox](https://etherscan.io/address/0xc005dc82818d67af737725bd4bf75435d065d239#code) is upgradeable by Hyperlane's Safe.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ECDSA and wants validator 0xa5962efa. The module is a MetaProxy fixing its validator and threshold 1 in its code; no owner or upgrade. PangeaBridgeV4 (0x52a4b40f) takes Hyperlane messages through adapter 0x0dc0deb0; its per-origin StaticAggregationIsm wants both 1-of-1 modules. For Robinhood Chain, Elysium and Solana this module is the second leaf, swappable by the owner only to another ECDSA-factory module via replaceIsm; our leaves are 0xf73c4ed8 (0xcb999d59), 0x8b106a39 (0x4e8029e1) and 0x1227e98d (0xc2fcc756). The relayer delivers the message through the Mailbox; coin holders and forged-coin buyers lose. At the block: the route guards and mint checks hold; bridgeMint (0x813d705a, e/acc) is bridge-only with no cap. With both modules accepting, a made-up message from Robinhood Chain minted 1,000,000 coins; with one, the Mailbox refused it. The coin is unpriced, so value.usd is 0 (basis: its supply). The bridge's owner 0xb791cb08 can't move off ECDSA: setTransport refuses an adapter already set, replaceIsm keeps our leaf and accepts only the pinned ECDSA factory's modules (0x5371942d), setIsm refuses an existing origin, and no function closes or pauses an incoming route. Rated HIGH (step 3): the bridge's owner cannot change the check, and the Mailbox's admin (Safe 0x562dfaac, six signatures) is an outside party. But a forged mint releases no pooled value: the bridge burns on the way out, and so does Solana's (send-burns, peers-burn). Elysium's side wasn't read.

### Checks

- eth_getCode: 214 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; owner() and admin() no answer
- not a proxy: DELEGATECALL present; MetaProxy with fixed implementation 0x5371942d, upgradeable no
- Etherscan for 0xb6f86563ffb3eafe60421f503c7e60766d960374: verified, name StaticMessageIdMultisigIsm
- value: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a setter (validator in code); a second brake (the bridge mints a plain message at once); a receive pause or cap (none).
- Guards: adapterOf[2] set; route peer and chain pair match; coin listed on origin and transport 2; fresh message id; plain mode; each route wants 2 of 2 modules.
- Setters: setTransport reverts AdapterExists for the owner, OwnableUnauthorizedAccount for another; replaceIsm passes for the owner, reverts NotOwner for another, refuses a non-ECDSA ISM; keeps our leaf and only factory modules.
- Mailbox: admin ProxyAdmin 0x75ee15ee; owner Safe 0x562dfaac (threshold 6, 10 owners, nonce 55); upgrade passes from the Safe, reverts from another.

### History

- 2026-12-25: scaffolded at block 26700000; confirmed with route, setter and Mailbox checks; value.basis changed from escrow to market-cap.
- 2026-12-25: re-rated MEDIUM to CRITICAL under R2, the owner, 2026-12-25.
- 2027-01-01: CRITICAL to HIGH, step 3: a forged mint makes new coins and releases no pooled value (#7302).
