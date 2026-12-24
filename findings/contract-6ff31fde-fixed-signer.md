---
id: contract-6ff31fde-fixed-signer
format: 2
title: "Hyperlane module stops if two of three fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its three validators are fixed in its code; if two take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474#code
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
  call: "0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  has: "000000000000000000000000008f24cbb1cc30ad0f19f2516ca75730e37efb5f0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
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
  call: "0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000073fbd25c3e817dc4b4cd9d00eff6d83dcde2dff609477f33855fb014e4177d0f4129e107ca159ff92c7edc949fc91e281439ad100006fd5e6381958b46cec3d8f1ad958707951725c3cf18c73f955e75d3ac95170850b0ff389c11fe2d4ddb3e79e64d80b38cd740085ce61e79386ae3d20bebf37611606a1b65847e15760e5b47d4d1cb8b0dad7f84ee6340feea75afa77362761b2c5ba9e711014b9fbd4de895c9dbd74953949952f34fad2ac6498ae1e3a1a3084487422f1c", "0x030006fd7100000089000000000000000000000000ec03abb6de97b153cc31724cd8da9aa897d1b07500000001000000000000000000000000ec03abb6de97b153cc31724cd8da9aa897d1b075000000000000008930f47e14677fe89b55d68d573034d58a817c57ac1d3d88d9fc1fa550d2c0fe5f000000000000000000000000e685056aec77686a83e2a6bdf37c6f71dd2fdb5f"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000073fbd25c3e817dc4b4cd9d00eff6d83dcde2dff609477f33855fb014e4177d0f4129e107ca159ff92c7edc949fc91e281439ad100006fd5e6381958b46cec3d8f1ad958707951725c3cf18c73f955e75d3ac95170850b0ff389c11fe2d4ddb3e78e64d80b38cd740085ce61e79386ae3d20bebf37611606a1b65847e15760e5b47d4d1cb8b0dad7f84ee6340feea75afa77362761b2c5ba9e711014b9fbd4de895c9dbd74953949952f34fad2ac6498ae1e3a1a3084487422f1c", "0x030006fd7100000089000000000000000000000000ec03abb6de97b153cc31724cd8da9aa897d1b07500000001000000000000000000000000ec03abb6de97b153cc31724cd8da9aa897d1b075000000000000008930f47e14677fe89b55d68d573034d58a817c57ac1d3d88d9fc1fa550d2c0fe5f000000000000000000000000e685056aec77686a83e2a6bdf37c6f71dd2fdb5f"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x88916df6ec532acc5e21ba9b5bea6dad4cfe3ac503b219bccb1cffbdb65a9006"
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
  code: "0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 3 has no code at the block"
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
  claims: "ee31858601bd80db6a38ccb89b67c044dbb3218242c652115c3e0cf4fa2f9d2b"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x88916df6ec532acc5e21ba9b5bea6dad4cfe3ac503b219bccb1cffbdb65a9006) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 137 for recipient 0xec03abb6de97b153cc31724cd8da9aa897d1b075. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-733bc1f0-multisig-ism-validators`, `hyperlaneadapter-01dcb90c-hyperlane-ism` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,691,150.
- Routes at block 26,690,000: 0xec08fb4647f3f50d1162a578d481266687c60fc5, 0xec004ab4870c4e177c66949329dcdb503ce41022, 0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b, 0xeb1b48b238e15a62e1858a601b6bffdf41163ae3, 0xa9c9a8fb36ce3e5ffbac3757da7141262723541f, 0xc972b26c1e208845ca8c18c6b83466bfceed8c2f, 0xec03abb6de97b153cc31724cd8da9aa897d1b075, 0x0720747cfc571579f4d182c394dea62fc16914b6 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
