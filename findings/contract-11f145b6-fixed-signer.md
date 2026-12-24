---
id: contract-11f145b6-fixed-signer
format: 2
title: "Hyperlane module refuses messages if two of four fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its four validators are fixed in its code; if two take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x11f145b615f8f7854bdbe08727b7e90fcdf55bec#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Move the routes that use this module to a new one before its validators' accounts take real code."
evidence_level: source
checks:
- id: "vt"
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x98ea4149045841d5d0423198bc3ad754227e8185", "0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000098ea4149045841d5d0423198bc3ad754227e81850000000000000000000000009a400971b5ae35bafb9d0bfaba49b45cdac6e8ef000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - evidence-3
  - justification
- id: "zero"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x21b2cb9408366f995752f33990fdd2c052d4efea6cb31c92bcb0ad3379c2ec1019b562b309d886bc9d00cda58c1836744dd5a4b92f06bc2212630dac85d6c2ed00000b870f015f671a7220bb883715bca14e75d7e8ec3d6d94a7b36c8f1eaca5b8f542cd5c26049dbbcadc7ce6b9f06eb444c0fa1dcf630f30c5f074cbf985d46f3fcea71b04965774560a38d310f295a3cc804ddab1c0d86300aaafaec65fefdb1e3225e615797aa646ee49a2bb08f2d867c01f9bc318d7f8e0fa76dd2fc46df8c265c6971b6b229da2ae5c3570a98a08c1b02b4c215a441fd90c57618b39008346ff8214597aac1c47a53271072caa80591cac64cc0abbeaa0c8cb49d2cd1b3674706fee481b", "0x0300000b87616c656f9ead2dff315bc231ba480bb07f088bec3726e78da0c6ee73aeb53d931e801d1200000001000000000000000000000000516e156e987175d74614cc2bc960f148a610f0b3000000000000000000000000203f6c61440dc84876060598b0e9cf86a48282ee0000000000000000000000000000000000000000000001019d03a2a426552d36000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x21b2cb9408366f995752f33990fdd2c052d4efea6cb31c92bcb0ad3379c2ec1019b562b309d886bc9d00cda58c1836744dd5a4b92f06bc2212630dac85d6c2ed00000b870f015f671a7220bb883715bca14e75d7e8ec3d6d94a7b36c8f1eaca5b8f542cd5c26049dbbcadc7ce7b9f06eb444c0fa1dcf630f30c5f074cbf985d46f3fcea71b04965774560a38d310f295a3cc804ddab1c0d86300aaafaec65fefdb1e3225e615797aa646ee49a2bb08f2d867c01f9bc318d7f8e0fa76dd2fc46df8c265c6971b6b229da2ae5c3570a98a08c1b02b4c215a441fd90c57618b39008346ff8214597aac1c47a53271072caa80591cac64cc0abbeaa0c8cb49d2cd1b3674706fee481b", "0x0300000b87616c656f9ead2dff315bc231ba480bb07f088bec3726e78da0c6ee73aeb53d931e801d1200000001000000000000000000000000516e156e987175d74614cc2bc960f148a610f0b3000000000000000000000000203f6c61440dc84876060598b0e9cf86a48282ee0000000000000000000000000000000000000000000001019d03a2a426552d36000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x834e2bb38258d1b7001c601387021e2c6c693bcd9eeda1f1715a38f438edc52f"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
- id: "validator-1"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x98ea4149045841d5d0423198bc3ad754227e8185"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "1d901344b6a238da46b1b11d4f7068ee9b4aec13194c41ddf1549c1d7821252f"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x11f145b615f8f7854bdbe08727b7e90fcdf55bec#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x834e2bb38258d1b7001c601387021e2c6c693bcd9eeda1f1715a38f438edc52f) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1634493807 for recipient 0x516e156e987175d74614cc2bc960f148a610f0b3. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-20cdc857-multisig-ism-validators`, `hypnative-38d44769-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x11f145b615f8f7854bdbe08727b7e90fcdf55bec: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,694,887.
- Routes at block 26,690,000: 0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a, 0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca, 0x516e156e987175d74614cc2bc960f148a610f0b3, 0x20cdc85778b732073f7eecef3df25c0d310f8772, 0x52e96c79dc3a1813577dbfb411b92e8c96cb3d91, 0x3c2064d78e4578e8f936e3db42aef044e33fbf31, 0xe5a2ccf532919f93855f324c1f8a7996065f53da, 0x83cb5e5744090e7fe871c6b735732161cb998b0c name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
