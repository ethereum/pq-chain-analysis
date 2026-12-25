---
id: staticmessageidmultisigism-b6f86563-signer-quorum
format: 2
title: "Hyperlane module of the Pangea bridge trusts one ECDSA validator key"
status: candidate
severity: MEDIUM
justification: "Two forged keys mint coins; the bridge's owner can't change the check, only Hyperlane can, by an upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb6f86563ffb3eafe60421f503c7e60766d960374#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge and adapter that accept post-quantum modules, and ask Hyperlane to block this route until then."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 1]
  says: "the module names one validator and a threshold of one"
  for:
  - what
  - evidence-1
  - justification
- id: "set-in-code"
  bytecode: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  has: "000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validator stands in the module's own code, so nothing can change it"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - what
  - evidence-1
- id: "clone"
  bytecode: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - upgradeable
  - notes
- id: "no-owner"
  call: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - admin
  - notes
- id: "route-1"
  call: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  fn: "ismOf(uint32)(address)"
  args: [4663]
  is: "0xdcb699f88c288c85cd64a4312276992beb2c8866"
  says: "the bridge's Hyperlane adapter checks messages from Robinhood Chain with 0xdcb699f8"
  for:
  - what
  - evidence-2
- id: "pair-1"
  call: "0xdcb699f88c288c85cd64a4312276992beb2c8866"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xb6f86563ffb3eafe60421f503c7e60766d960374", "0xf73c4ed8aa3deb69aa57f5a0564a4325c571775a"], 2]
  says: "0xdcb699f8 wants both of its two modules, this one among them"
  for:
  - what
  - evidence-2
- id: "route-2"
  call: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  fn: "ismOf(uint32)(address)"
  args: [99901]
  is: "0x1a4ee312771d7642ae6207ff0c6d54bd3609b383"
  says: "the bridge's Hyperlane adapter checks messages from Elysium with 0x1a4ee312"
  for:
  - what
- id: "pair-2"
  call: "0x1a4ee312771d7642ae6207ff0c6d54bd3609b383"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x8b106a39cc6f87fc193999a8011f7d0aacdf2558", "0xb6f86563ffb3eafe60421f503c7e60766d960374"], 2]
  says: "0x1a4ee312 wants both of its two modules, this one among them"
  for:
  - what
- id: "route-3"
  call: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  fn: "ismOf(uint32)(address)"
  args: [1399811149]
  is: "0x5f89a0dc38a657f821890d92606be6c8eddac838"
  says: "the bridge's Hyperlane adapter checks messages from Solana with 0x5f89a0dc"
  for:
  - what
- id: "pair-3"
  call: "0x5f89a0dc38a657f821890d92606be6c8eddac838"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x1227e98d6b51ebae3a725e51acf416227966db76", "0xb6f86563ffb3eafe60421f503c7e60766d960374"], 2]
  says: "0x5f89a0dc wants both of its two modules, this one among them"
  for:
  - what
- id: "forged"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f50300000007000012370000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5050002000000123700000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000038d7ea4c68000"
  override:
    "0xb6f86563ffb3eafe60421f503c7e60766d960374":
      code: "0x600160005260206000f3"
    "0xf73c4ed8aa3deb69aa57f5a0564a4325c571775a":
      code: "0x600160005260206000f3"
  says: "with both modules made to accept, a made-up message through the Mailbox mints 1,000,000 coins of 0x813d705a"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: "forged-one"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000c005dc82818d67af737725bd4bf75435d065d2390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a47c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012000000100000001100000011000000120101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f50300000007000012370000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5050002000000123700000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe7777777777777777777777777777777777777777777777777777777777777777000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000813d705a97a8600ce28651e119ef57338181b6ea00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xb6f86563ffb3eafe60421f503c7e60766d960374":
      code: "0x600160005260206000f3"
  says: "with only this module made to accept, the Mailbox refuses the message and nothing is minted"
  for:
  - what
  - notes
- id: "adapter-fixed"
  call: "0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880"
  data: "0x7e8e1cfa00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf5"
  from: "0xb791cb08878255968e2abc99b7cf0eaa22bd7fc6"
  reverts_with: "0x63629d7a"
  says: "the bridge refuses to let its owner replace the Hyperlane adapter: one is already set"
  for:
  - justification
  - evidence-3
  - notes
- id: "replace-src"
  source: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  file: "src/v4/bridge/transports/HyperlaneAdapterV4.sol"
  lines: [210, 215]
  has: "_checkIsm(ism, ours, side, sideThreshold);"
  says: "replacing a route's check keeps the bridge's own validator module and runs _checkIsm"
  for:
  - evidence-3
  - justification
  - notes
- id: "only-ecdsa"
  source: "0x0dc0deb0c095b871acaf108b454177e5cf65ebf5"
  file: "src/v4/bridge/transports/HyperlaneAdapterV4.sol"
  lines: [143, 144]
  has: "multisigFactory.getAddress(vs, lt) != mods[i]"
  says: "_checkIsm accepts only modules of the one ECDSA multisig factory"
  for:
  - evidence-3
  - justification
  - notes
- id: "mailbox-admin"
  storage: "0xc005dc82818d67af737725bd4bf75435d065d239"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000075ee15ee1b4a75fa3e2fdf5df3253c25599cc659"
  says: "the Mailbox is an upgradeable proxy; this is its admin contract"
  for:
  - action
  - justification
  - notes
- id: "mailbox-owner"
  call: "0x75ee15ee1b4a75fa3e2fdf5df3253c25599cc659"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "Hyperlane's Safe owns that admin contract, so it can upgrade the Mailbox"
  for:
  - action
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane module passes a message to the Pangea bridge when its one validator signed it with ECDSA. The bridge asks it and a second such module about messages from Robinhood Chain, Elysium and Solana. A quantum attacker with both keys can fake a message and mint the bridge's coins.

## Evidence

- [The module](https://etherscan.io/address/0xb6f86563ffb3eafe60421f503c7e60766d960374#code) names its one validator in its own code, so nothing can change it.
- [The bridge](https://etherscan.io/address/0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880) mints on a message that passes: with both modules made to accept, a made-up one from Robinhood Chain mints 1,000,000 coins.
- [The adapter](https://etherscan.io/address/0x0dc0deb0c095b871acaf108b454177e5cf65ebf5#code) takes only ECDSA modules of one factory, and the bridge refuses to replace an adapter once it is set.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants the listed validator 0xa5962efa. PangeaBridgeV4 (0x52a4b40f) takes Hyperlane messages through one adapter, 0x0dc0deb0, which names a check per origin chain: a module that wants both of its two modules, each with one validator. For Robinhood Chain, Elysium and Solana this module is the second one, which the bridge's owner can swap, but only for another ECDSA module; the other is 0xf73c4ed8 for Robinhood Chain. An accepted plain message goes straight to bridgeMint on the coin's contract; no limit or delay applies. In a call with both modules replaced by code that accepts, a made-up message minted 1,000,000 coins of 0x813d705a. With this module alone replaced, the Mailbox refused it. The coins have no price here, so value.usd is 0; their trading pools, where forged coins could be sold, aren't counted. The bridge's owner 0xb791cb08 can't move off ECDSA: setTransport refuses an adapter that is already set, replaceIsm accepts only modules of one ECDSA factory and keeps the bridge's own, and no function closes an incoming route. Rated MEDIUM (exposure rubric, step 3; the lead's ruling on #5187): the fix is a contract upgrade by a known party, since messages pass through Hyperlane's Mailbox, which its Safe 0x562dfaac can upgrade.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xb6f86563ffb3eafe60421f503c7e60766d960374: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a setter: the validator is part of the code.
- Ruled out: a second brake: the bridge mints a plain message at once, whoever delivers it.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
