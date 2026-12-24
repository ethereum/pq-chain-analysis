---
id: contract-0684cd58-fixed-signer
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
  address: "0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d#code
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
  call: "0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d", "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cb6bcbd0de155072a7ff486d9d7286b0f71dcc2d000000000000000000000000d90ea26ff731d967c5ea660851f7d63cb04ab820"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d"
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
  call: "0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5fc5a573075e436982cfa6d81927f6766cffb6b15bce049b5fe0d92d00ce27cc300066c149707b1a9bd07b3791f751b6c0695ccd87824c217b251fd1dfdfed16984f619f72710c5d634942b7021cb5e89dca4002683ce8142852ca432d940ce845078acf21c9f36000f10bc12d111234e78a77c6a6b37c1c08a360f5704e056d4b2dea480df47bc37a8bceb0d6e6e1d4155f4fd3f11234190b574bd03d145bff817720e3c981cf907a37439314fdfe5983e9ce10bbd5e7e320b9715389c5a8f20a7d1e05f2efe35b42eacc006509e61e600cc8a7a5757f9544793ef7e3252d5c16970948275d31b", "0x0300066c14536f6c4df5324d5c5be7eb842fb738d13de87ee39cb9b6629ea6566c14241cd27a9b788b00000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f000000000000000000000000af10cd0d54a4a53e4f0230a132cd15ebe5388b5a0000000000000000000000000000000000000000000000000000000002a8deca"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5fc5a573075e436982cfa6d81927f6766cffb6b15bce049b5fe0d92d00ce27cc300066c149707b1a9bd07b3791f751b6c0695ccd87824c217b251fd1dfdfed16984f619f72710c5d634942b7020cb5e89dca4002683ce8142852ca432d940ce845078acf21c9f36000f10bc12d111234e78a77c6a6b37c1c08a360f5704e056d4b2dea480df47bc37a8bceb0d6e6e1d4155f4fd3f11234190b574bd03d145bff817720e3c981cf907a37439314fdfe5983e9ce10bbd5e7e320b9715389c5a8f20a7d1e05f2efe35b42eacc006509e61e600cc8a7a5757f9544793ef7e3252d5c16970948275d31b", "0x0300066c14536f6c4df5324d5c5be7eb842fb738d13de87ee39cb9b6629ea6566c14241cd27a9b788b00000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f000000000000000000000000af10cd0d54a4a53e4f0230a132cd15ebe5388b5a0000000000000000000000000000000000000000000000000000000002a8deca"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x03fa466ca548b8355671440038f31ec4fe6e3ea1e94d2232739dc5c75d50059d"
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
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"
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
  claims: "8d8d7e721fe13edf7d7c3c66d1d151ecb437abd3437418864909c7770b30b0b8"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x03fa466ca548b8355671440038f31ec4fe6e3ea1e94d2232739dc5c75d50059d) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1399811149 for recipient 0xa9c9a8fb36ce3e5ffbac3757da7141262723541f. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,989.
- Routes at block 26,690,000: 0xeb1b48b238e15a62e1858a601b6bffdf41163ae3, 0xa9c9a8fb36ce3e5ffbac3757da7141262723541f, 0x7396b724a43c1d654a89b44996da84d1e1a9b568, 0xec08fb4647f3f50d1162a578d481266687c60fc5, 0xec004ab4870c4e177c66949329dcdb503ce41022, 0x67899664446ccfadf75e0d3f5668be262acd1069, 0xe1de9910fe71cc216490ac7fcf019e13a34481d7, 0xc972b26c1e208845ca8c18c6b83466bfceed8c2f, 0xe24a3dc889621612422a64e6388927901608b91d, 0xec03abb6de97b153cc31724cd8da9aa897d1b075, 0x647c621ceb36853ef6a907e397adf18568e70543, 0x863f08a3d3b14fbd3d42ffd061d0e290f7dbc538, 0x516e156e987175d74614cc2bc960f148a610f0b3 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
