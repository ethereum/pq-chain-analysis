---
id: contract-59d94f3e-fixed-signer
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
  address: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x59d94f3e44dacf6d62977838d1db93383dbfd455#code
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
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x101ce77261245140a0871f9407d6233c8230ec47", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  has: "000000000000000000000000101ce77261245140a0871f9407d6233c8230ec47000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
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
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000062200d92df6bb7ba89ce4d6800110450f94784e2cdb7a85e9c5a624ea4a4eab5374a8c4e7d70821c658886284b0940520f805e500000a3841ea359f2788dad18548d8c0430d16ec02f597a5c119e6b05890225b5ae88af6440886469bc101d8d5a17bb4b1812ff6b5dab2860e019454bd660ab171cba3111c1d1d793595574f46fb4220097ccbec18a30d46e945f5077a88c9a07ef55a2d137113e8bcc0bfb69cd0953d0911e3f1be2fd2344e35d835d6ccc42658a7c8a7a31c", "0x0300000a390000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab0598000000000000000000000000ddddd970e8f3fe621c2b8ad25a9ed15fd7988f7b0000000000000000000000000000000000000000000000135ce09ca1a2e8f7a0"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000062200d92df6bb7ba89ce4d6800110450f94784e2cdb7a85e9c5a624ea4a4eab5374a8c4e7d70821c658886284b0940520f805e500000a3841ea359f2788dad18548d8c0430d16ec02f597a5c119e6b05890225b5ae88af6440886469bc101d8d4a17bb4b1812ff6b5dab2860e019454bd660ab171cba3111c1d1d793595574f46fb4220097ccbec18a30d46e945f5077a88c9a07ef55a2d137113e8bcc0bfb69cd0953d0911e3f1be2fd2344e35d835d6ccc42658a7c8a7a31c", "0x0300000a390000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab0598000000000000000000000000ddddd970e8f3fe621c2b8ad25a9ed15fd7988f7b0000000000000000000000000000000000000000000000135ce09ca1a2e8f7a0"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x1528e6cacd897fb318b185156d816e6e036e112c78b9dfe990ea946ef5986c79"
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
  code: "0x101ce77261245140a0871f9407d6233c8230ec47"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  claims: "e7416c28b201eb7d34199e624c4cd99e7ec00dae7087b14fc729a5cbc2c1b357"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x59d94f3e44dacf6d62977838d1db93383dbfd455#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x1528e6cacd897fb318b185156d816e6e036e112c78b9dfe990ea946ef5986c79) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 42 for recipient 0xc210b2cb65ed3484892167f5e05f7ab496ab0598. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x59d94f3e44dacf6d62977838d1db93383dbfd455: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,971.
- Routes at block 26,690,000: 0xc210b2cb65ed3484892167f5e05f7ab496ab0598, 0xbadd47da87b2c3d78d073301a2c365975b04c15a, 0xe0c2e4f894d4cd33626e33b24582559f3156e1ab name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
