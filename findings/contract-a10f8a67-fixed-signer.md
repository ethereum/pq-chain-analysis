---
id: contract-a10f8a67-fixed-signer
format: 2
title: "Hyperlane messages stop at this module if both fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its two validators are fixed in its code; if both take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b#code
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
  call: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0c760f4bcb508db9144b0579e26f5ff8d94daf4d", "0xcb3e44edd2229860bdbaa58ba2c3817d111bee9a"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  has: "0000000000000000000000000c760f4bcb508db9144b0579e26f5ff8d94daf4d000000000000000000000000cb3e44edd2229860bdbaa58ba2c3817d111bee9a"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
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
  call: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c077a0cc408173349b1c9870c667b40fe3c01dd748e3402297adc1d24a543d22303ba9fb59ea1a8639a838d29ac9b097c181d2cc0004e0ae08764feb1305c76dccf6190887f422297ee4884d9a36080e02a913bc4a3a982666ce2d83cd1339ca167265142d292f906b2e34baee960a77e7b8778362f3dcb31b", "0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c077a0cc408173349b1c9870c667b40fe3c01dd748e3402297adc1d24a543d22303ba9fb59ea1a8639a838d29ac9b097c181d2cc0004e0ae08764feb1305c76dccf6190887f422297ee4884d9a36080e02a913bc4a3a982666ce2d83cd1339ca177265142d292f906b2e34baee960a77e7b8778362f3dcb31b", "0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xca6b3afd795f6c47f534b599261c748549af912693931aad823d1645a52ea640"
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
  code: "0x0c760f4bcb508db9144b0579e26f5ff8d94daf4d"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xcb3e44edd2229860bdbaa58ba2c3817d111bee9a"
  is: "empty"
  says: "validator 2 has no code at the block"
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
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: interchainSecurityModule()(address)
  is: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc'
  is:
  - - '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
    - '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  - 2
  says: the module's tree includes 0x99fe35ffb3548a676168d47c1ec0dbe450959eab for this origin
  for:
  - notes
- id: route-step-2
  call: '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  fn: route(bytes)(address)
  args:
  - '0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc'
  is: '0x75ee694344fe40534feb6876733fdc1052ca9090'
  says: the routing module sends this origin to 0x75ee694344fe40534feb6876733fdc1052ca9090
  for:
  - notes
- id: route-step-3
  call: '0x75ee694344fe40534feb6876733fdc1052ca9090'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc'
  is:
  - - '0x33e58b3dbba834820f35a1d5e43ea57690167397'
    - '0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b'
  - 1
  says: the module's tree includes 0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 2 validators and threshold 1 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "2e9450b07a092279c1f95027a6967b7e8bfbbc255d72bf4790c19d3b4097248f"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from one of its two validators, fixed in its code. Once both of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b#code) returns two validators and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xca6b3afd795f6c47f534b599261c748549af912693931aad823d1645a52ea640) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 59144 for recipient 0xc59336d8edda9722b4f1ec104007191ec16f7087. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,691,774.

- Route check: Routes naming it at the block: hypxerc20lockbox-c59336d8-multisig-ism-validators. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
