---
id: contract-b206d4a2-fixed-signer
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
  address: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8#code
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
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4488dbc191c39ae026b4a1fdb2aefe21960226d5", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x74de235ace64fa8a3d5e3d5e414360888e655c62", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  has: "0000000000000000000000004488dbc191c39ae026b4a1fdb2aefe21960226d50000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000074de235ace64fa8a3d5e3d5e414360888e655c62000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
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
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000084eea61d679f42d92145fa052c89900cbacce95aa0acc3b47583c689be05ecddb6e3c81791b92c72fe2824b723853b6701bde9a300011984eaaf670b3a20a198cd482525b11580b91dcf03704ed3037223dc76e6423ebae86b51eadb10b6cc7be2e9e5c98d3698af5d84bb5f2c8c30d8fe85bdcc7e84adea1c1e3a5b14f2741b2540eae59c2aa5a76b89d736165c4037e974bfd139b17797f4192465377222c50782e13d28c70165d578c87f6a341ac21eb66143170161266a1c0ac9f5c8addd7e0a9d816c485fa650445c277824192362ad1e58dd1e07a04577004ced46cf944ab0612485581b80aefcc437fad99e4277d41035762a2b23446f1b", "0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000084eea61d679f42d92145fa052c89900cbacce95aa0acc3b47583c689be05ecddb6e3c81791b92c72fe2824b723853b6701bde9a300011984eaaf670b3a20a198cd482525b11580b91dcf03704ed3037223dc76e6423ebae86b51eadb10b6cc7be3e9e5c98d3698af5d84bb5f2c8c30d8fe85bdcc7e84adea1c1e3a5b14f2741b2540eae59c2aa5a76b89d736165c4037e974bfd139b17797f4192465377222c50782e13d28c70165d578c87f6a341ac21eb66143170161266a1c0ac9f5c8addd7e0a9d816c485fa650445c277824192362ad1e58dd1e07a04577004ced46cf944ab0612485581b80aefcc437fad99e4277d41035762a2b23446f1b", "0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x51cebffd3e5424aeb9ca004c64302fd126770b2c1d54a4a45a76e1bd4685705b"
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
  code: "0x4488dbc191c39ae026b4a1fdb2aefe21960226d5"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x74de235ace64fa8a3d5e3d5e414360888e655c62"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the route sets no module of its own, so the Mailbox default applies
  for:
  - notes
- id: route-step-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x8ee4cf34afa7191841da1ae60fd51872afbc8546'
  says: the routing module sends this origin to 0x8ee4cf34afa7191841da1ae60fd51872afbc8546
  for:
  - notes
- id: route-step-3
  call: '0x8ee4cf34afa7191841da1ae60fd51872afbc8546'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000119840000a86a00000000000000000000000027fc7d54c893da63c0ae6d57e1b2b13a706909280000000100000000000000000000000001dcb90cf13b82cde4a0bacc655585a83af3ccc1000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b60000000000000000000000004d1863d22d0ed8579f8999388bcc833cb057c2d60000000000000000000000009ded9406f088c10621be628eeff40c1df396c172000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002340000000000000000000000000000000000000000000051ca90fa9ae8b18fe2df0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - - '0x062750269c37cf8d71128723a14f79281b4ea12f'
    - '0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8'
  - 1
  says: the module's tree includes 0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8 for this origin
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 4 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "56984581945d4ce55e97e15b2c8bf3f2371089e02ad0e6b1e97aa9f808e97ca9"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x51cebffd3e5424aeb9ca004c64302fd126770b2c1d54a4a45a76e1bd4685705b) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 43114 for recipient 0x01dcb90cf13b82cde4a0bacc655585a83af3ccc1. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperlaneadapter-01dcb90c-hyperlane-ism` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,688,993.

- Route check: Routes naming it at the block: hyperlaneadapter-01dcb90c-hyperlane-ism; hypxerc20lockbox-9a9c3311-multisig-ism-validators; HyperlaneAdapter 0x156722a7827426d97cd7a9f15ad523873e75b271; and 1 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
