---
id: contract-93c14683-fixed-signer
format: 2
title: "Hyperlane module stops if three of five fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its five validators are fixed in its code; if three take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x93c1468366e5901c0fb8fc6b52a75a5484d3c448#code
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
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x28464752829b3ea59a497fca0bdff575c534c3ff", "0x2b7514a2f77bd86bbf093fe6bb67d8611f51c659", "0x38c7a4ca1273ead2e867d096adbcdd0e2acb21d8", "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d", "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  has: "00000000000000000000000028464752829b3ea59a497fca0bdff575c534c3ff0000000000000000000000002b7514a2f77bd86bbf093fe6bb67d8611f51c65900000000000000000000000038c7a4ca1273ead2e867d096adbcdd0e2acb21d8000000000000000000000000cb6bcbd0de155072a7ff486d9d7286b0f71dcc2d000000000000000000000000d90ea26ff731d967c5ea660851f7d63cb04ab820"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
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
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5e7ba39820ea7c1b719899679ec1c428ead1b3c950b6c13f63bc1795c611850f200066af7a30b59f6880b477e302f16b1b3201bc9c937d24ddf933dcb138e62d1d02c926c37d494c99cad84124e5197be9fc69bb37fccb451c9861cdaa43e22b19c5bda471b62441757c63eec3326c9798020660f7e7adb821f78d48dd7e1141011976433e87c2f865822809aed3fef4581aac3e102df16068fc536b4fe87712cfe2df445c71bf7c93b8a1c6f939eda2376ea3abccb32c84ec854004d6fa78ce5579e487437b109512b7e9619c09e5fbdcb056544959522eafc549f6e526416e03c7f451731a51b", "0x0300066af7536f6c4dbad0506ac845d49a34d26dfae1d0a2ec5927a008acc29d58091b4fc8369ed62500000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000099e06797c9feb52391e2c14718f001be71ec15190000000000000000000000000000000000000000002bb376810847fcad110000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5e7ba39820ea7c1b719899679ec1c428ead1b3c950b6c13f63bc1795c611850f200066af7a30b59f6880b477e302f16b1b3201bc9c937d24ddf933dcb138e62d1d02c926c37d494c99cad84124f5197be9fc69bb37fccb451c9861cdaa43e22b19c5bda471b62441757c63eec3326c9798020660f7e7adb821f78d48dd7e1141011976433e87c2f865822809aed3fef4581aac3e102df16068fc536b4fe87712cfe2df445c71bf7c93b8a1c6f939eda2376ea3abccb32c84ec854004d6fa78ce5579e487437b109512b7e9619c09e5fbdcb056544959522eafc549f6e526416e03c7f451731a51b", "0x0300066af7536f6c4dbad0506ac845d49a34d26dfae1d0a2ec5927a008acc29d58091b4fc8369ed62500000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000099e06797c9feb52391e2c14718f001be71ec15190000000000000000000000000000000000000000002bb376810847fcad110000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x668a3300e60d369f1b51923e018e897b0cc72a331331026da00c9325f766c5dc"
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
  code: "0x28464752829b3ea59a497fca0bdff575c534c3ff"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x2b7514a2f77bd86bbf093fe6bb67d8611f51c659"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x38c7a4ca1273ead2e867d096adbcdd0e2acb21d8"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"
  is: "empty"
  says: "validator 5 has no code at the block"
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
  claims: "011f08288da14ff0f2a2509b411d47788237304cc97ae42f21359f97cba02a34"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x93c1468366e5901c0fb8fc6b52a75a5484d3c448#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x668a3300e60d369f1b51923e018e897b0cc72a331331026da00c9325f766c5dc) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1399811149 for recipient 0x261a172eb72d8d32837d123e8acc4d2e44117195. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x93c1468366e5901c0fb8fc6b52a75a5484d3c448: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,693,082.
- Routes at block 26,690,000: 0x261a172eb72d8d32837d123e8acc4d2e44117195 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
