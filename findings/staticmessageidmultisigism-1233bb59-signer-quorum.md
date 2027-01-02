---
id: staticmessageidmultisigism-1233bb59-signer-quorum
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
  address: '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc'
  name: StaticMessageIdMultisigIsm
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc#code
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
  call: '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: the module names one validator and a threshold of one
  for:
  - what
  - evidence-1
  - justification
  is:
  - - '0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3'
  - 1
- id: set-in-code
  bytecode: '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc'
  has: 000000000000000000000000ee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3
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
  bytecode: '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a1420
  says: the code is a small proxy that pushes this one implementation address
  for:
  - upgradeable
  - notes
- id: no-owner
  call: '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc'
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
  - 8453
  says: the bridge's Hyperlane adapter checks messages from Base with 0x93bf85ce
  for: &id001
  - what
  - evidence-2
  is: '0x93bf85ce30210e3827fec5dde12e74c50c8e77d0'
- id: pair-1
  call: '0x93bf85ce30210e3827fec5dde12e74c50c8e77d0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: 0x93bf85ce wants both of its two modules, this one among them
  for: *id001
  is:
  - - '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc'
    - '0x785c99a26a01ec9c812dd23bd7400bb9df6954e3'
  - 2
- id: vt-partner-1
  call: '0x785c99a26a01ec9c812dd23bd7400bb9df6954e3'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: the other module on this route names one validator and a threshold of one
  for:
  - what
  - evidence-2
  - justification
  is:
  - - '0xc9e8ca7b5cbb9a2d9854e796110ad7ac736a6d98'
  - 1
- id: pcid-1
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: pcidOf(uint8,uint32)(uint32)
  args:
  - 2
  - 8453
  says: the bridge maps origin domain 8453 to pcid 8453 for transport 2
  for:
  - what
  - notes
  is: 8453
- id: fresh-1
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: consumed(bytes32)(bool)
  args:
  - 27a74b1fc80de3d2e78bcedd3841d3052f374256168496e9121f64d351710698
  says: the forged message id is not consumed at the block
  for:
  - what
  - notes
  is: false
- id: forged
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000360000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f50300000007000021050000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5050002000000210500000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc':
      code: '0x600160005260206000f3'
    '0x785c99a26a01ec9c812dd23bd7400bb9df6954e3':
      code: '0x600160005260206000f3'
  says: with both modules made to accept, a made-up message from Base mints 1,000,000 coins to an empty address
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
  - 56
  says: the bridge's Hyperlane adapter checks messages from BNB Chain with 0x29fb634e
  for: &id002
  - what
  is: '0x29fb634e6dc4314d64f9f782a350ff14345323cd'
- id: pair-2
  call: '0x29fb634e6dc4314d64f9f782a350ff14345323cd'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: 0x29fb634e wants both of its two modules, this one among them
  for: *id002
  is:
  - - '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc'
    - '0x4860024a80d110524c907753784a5420bf58437d'
  - 2
- id: vt-partner-2
  call: '0x4860024a80d110524c907753784a5420bf58437d'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  says: the other module on this route names one validator and a threshold of one
  for:
  - what
  - evidence-2
  - justification
  is:
  - - '0xa0d8607980fd294f2f1ad533f4f091cc0a292ce0'
  - 1
- id: pcid-2
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: pcidOf(uint8,uint32)(uint32)
  args:
  - 2
  - 56
  says: the bridge maps origin domain 56 to pcid 56 for transport 2
  for:
  - what
  - notes
  is: 56
- id: fresh-2
  call: '0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880'
  fn: consumed(bytes32)(bool)
  args:
  - b4303cddf75b702dd4bff8edc879d2ceb1562fe8602b801f85df1f0769028c2e
  says: the forged message id is not consumed at the block
  for:
  - what
  - notes
  is: false
- id: forged-2
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000360000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f50300000007000000380000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5050002000000003800000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc':
      code: '0x600160005260206000f3'
    '0x4860024a80d110524c907753784a5420bf58437d':
      code: '0x600160005260206000f3'
  says: with both modules made to accept, a made-up message from BNB Chain mints 1,000,000 coins to an empty address
  for:
  - what
  - evidence-2
  - justification
  - notes
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000038d7ea4c68000'
- id: forged-one
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000360000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f50300000007000021050000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5050002000000210500000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc':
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
  - 8453
  - '0x93bf85ce30210e3827fec5dde12e74c50c8e77d0'
  - '0xc9e8ca7b5cbb9a2d9854e796110ad7ac736a6d98'
  - - '0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3'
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
  - 8453
  - '0x93bf85ce30210e3827fec5dde12e74c50c8e77d0'
  - '0xc9e8ca7b5cbb9a2d9854e796110ad7ac736a6d98'
  - - '0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3'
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
  data: '0x25846fd0000000000000000000000000000000000000000000000000000000000000210500000000000000000000000093bf85ce30210e3827fec5dde12e74c50c8e77d0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3'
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
  - 8453
  - '0x93bf85ce30210e3827fec5dde12e74c50c8e77d0'
  - - '0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3'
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
  - 8453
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run at block 26,700,000: all checks hold. One validator is fixed in code, Base and BNB Chain each need both 1-of-1 modules, the bridge owner can't move off ECDSA, and Hyperlane's Safe can upgrade the Mailbox (step 3, MEDIUM)."
  claims: "70ffc5fd18bbc689015e1270e993692aa6adb947ae53238343b2960af74c7346"
- who: "skylenet:T-01a2ac09-73a3-72a6-a04a-6d845b6fe92a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at block 26,700,000: checks hold. One validator is fixed in code, Base and BNB each need both modules, the bridge owner can't move off ECDSA; Hyperlane's Safe's Mailbox upgrade is an outside party's action, not a fix (R2: CRITICAL)."
  claims: "d5cb5b6101b8547510ce1c401b055bedf6fa94f4fbbafeb3936d8388ed16e2f7"
related: []
---

## What happens

This Hyperlane module passes a message to the Pangea bridge when its one validator signed it with ECDSA. The bridge asks it and a second such module about messages from Base and BNB Chain. A quantum attacker with both keys can fake a message and mint the bridge's coins.

## Evidence

- [The module](https://etherscan.io/address/0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc#code) names its one validator in its own code, so nothing can change it.
- [The bridge](https://etherscan.io/address/0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880) mints on a message that passes: with both modules made to accept, a made-up one from Base mints 1,000,000 coins.
- [The adapter](https://etherscan.io/address/0x0dc0deb0c095b871acaf108b454177e5cf65ebf5#code) takes only ECDSA modules of one factory, and the bridge refuses to replace an adapter once it is set; [the Mailbox](https://etherscan.io/address/0xc005dc82818d67af737725bd4bf75435d065d239#code) is upgradeable by Hyperlane's Safe.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ECDSA and wants validator 0xee56ba24. The module is a MetaProxy fixing its validator and threshold 1 in its code; no owner or upgrade. PangeaBridgeV4 (0x52a4b40f) takes Hyperlane messages through adapter 0x0dc0deb0; its per-origin StaticAggregationIsm wants both 1-of-1 modules. For Base and BNB Chain this module is the second leaf, swappable by the owner only to another ECDSA-factory module via replaceIsm; our leaves are 0x785c99a2 (0xc9e8ca7b) and 0x4860024a (0xa0d86079). The relayer delivers the message through the Mailbox; coin holders and forged-coin buyers lose. At the block: the route guards and mint checks hold; bridgeMint (0x813d705a, e/acc) is bridge-only with no cap. With both modules accepting, a made-up message from Base minted 1,000,000 coins; with one, the Mailbox refused it. The coin is unpriced, so value.usd is 0; value.basis is market-cap, its supply (a forged mint is not capped by it). The bridge's owner 0xb791cb08 can't move off ECDSA: setTransport refuses an adapter already set, replaceIsm keeps our leaf and accepts only the pinned ECDSA factory's modules (0x5371942d), setIsm refuses an existing origin, and no function closes or pauses an incoming route. Rated HIGH (step 3): the bridge's owner cannot change the check, and the Mailbox's admin (Safe 0x562dfaac, six signatures) is an outside party. But a forged mint releases no pooled value: the bridge burns on the way out, and so does Solana's (send-burns, peers-burn). Elysium's side wasn't read.

### Checks

- eth_getCode: 214 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; owner() and admin() no answer
- not a proxy: DELEGATECALL present; MetaProxy with fixed implementation 0x5371942d, upgradeable no
- Etherscan for 0x1233bb596dc2db548f1e06124ef2e1a37f7b04bc: verified, name StaticMessageIdMultisigIsm
- value: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a setter (validator in code); a second brake (the bridge mints a plain message at once); a receive pause or cap (none).
- Guards: adapterOf[2] set; route peer and chain pair match; coin listed on origin and transport 2; fresh message id; plain mode; each route wants 2 of 2 modules.
- Setters: setTransport reverts AdapterExists for the owner, OwnableUnauthorizedAccount for another; replaceIsm passes for the owner, reverts NotOwner for another, refuses a non-ECDSA ISM; keeps our leaf and only factory modules.
- Mailbox: admin ProxyAdmin 0x75ee15ee; owner Safe 0x562dfaac (threshold 6, 10 owners, nonce 55); upgrade passes from the Safe, reverts from another.

### History

- 2026-12-25: scaffolded at block 26700000; confirmed with route, setter and Mailbox checks; value.basis changed from escrow to market-cap.
- 2026-12-25: re-rated MEDIUM to CRITICAL under R2, the owner, 2026-12-25.
- 2027-01-01: CRITICAL to HIGH, step 3: a forged mint makes new coins and releases no pooled value (#7302).
