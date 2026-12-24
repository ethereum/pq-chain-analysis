---
id: contract-22a4ee3b-fixed-signer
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
  address: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497#code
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
  call: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3571223e745dc0fcbdefa164c9b826b90c0d2dac", "0x4d4629f5bfeabe66edc7a78da26ef5273c266f97", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  has: "0000000000000000000000003571223e745dc0fcbdefa164c9b826b90c0d2dac0000000000000000000000004d4629f5bfeabe66edc7a78da26ef5273c266f970000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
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
  call: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xcbe37cc23094cb46b8fe04baf652dac1ee7693067b7ad3d8e212a19aef5712e3f2e80827e8bae99c4238b9b455ac29aa6a0845d0533266dea10760756a41e99c0004ff4ca904a2818839c1d64ed59c2d670ba2038ae2270d24bbcb0d86daca06d23ebece70a93e3bb63ba9c72179c532af8f27c921b1fe36255e09072dae1c659e023bb61bd3e26838df1a28625d455000b71b517f561f2cb87ff82b54458c1505fbe246ef643508c7d334342fda4944c40a90fdec70d20c329434c24d1f526db93e4869ec1cbe6f6a2fb723bcc99cc3b58c0dc606e503cb155a255aac3f552efc0bc443bfae7b5582504bc6294865b3b9cc41898b879770ed6ee1651f3cb60ad875d8c789e11c", "0x030004ff4c53f990bd4e38e43e87ba8942a6c5cfa81445cde1a08400a8d6cb5850f40135aed1ba1c1100000001000000000000000000000000c2495f3183f043627caecd56daaa726e3b2d9c0900000000000000000000000018c449e8be17bd57e4d20dbc936ca1cd2554e56d000000000000000000000000000000000000000000000000005344e435090400"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xcbe37cc23094cb46b8fe04baf652dac1ee7693067b7ad3d8e212a19aef5712e3f2e80827e8bae99c4238b9b455ac29aa6a0845d0533266dea10760756a41e99c0004ff4ca904a2818839c1d64ed59c2d670ba2038ae2270d24bbcb0d86daca06d23ebece70a93e3bb63ba9c72079c532af8f27c921b1fe36255e09072dae1c659e023bb61bd3e26838df1a28625d455000b71b517f561f2cb87ff82b54458c1505fbe246ef643508c7d334342fda4944c40a90fdec70d20c329434c24d1f526db93e4869ec1cbe6f6a2fb723bcc99cc3b58c0dc606e503cb155a255aac3f552efc0bc443bfae7b5582504bc6294865b3b9cc41898b879770ed6ee1651f3cb60ad875d8c789e11c", "0x030004ff4c53f990bd4e38e43e87ba8942a6c5cfa81445cde1a08400a8d6cb5850f40135aed1ba1c1100000001000000000000000000000000c2495f3183f043627caecd56daaa726e3b2d9c0900000000000000000000000018c449e8be17bd57e4d20dbc936ca1cd2554e56d000000000000000000000000000000000000000000000000005344e435090400"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x4158f944c4ae878803ca8070bf34db8c5b247e9a2b2f34e5f6ca2cf99aaf6aab"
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
  code: "0x3571223e745dc0fcbdefa164c9b826b90c0d2dac"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x4d4629f5bfeabe66edc7a78da26ef5273c266f97"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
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
  claims: "408106baf78a4455be3aa656406e6e879eded73b1ce8f72de450de2aa8148574"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x4158f944c4ae878803ca8070bf34db8c5b247e9a2b2f34e5f6ca2cf99aaf6aab) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1408864445 for recipient 0xc2495f3183f043627caecd56daaa726e3b2d9c09. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,761.
- Routes at block 26,690,000: 0xc2495f3183f043627caecd56daaa726e3b2d9c09, 0xe1de9910fe71cc216490ac7fcf019e13a34481d7, 0x69b1a59e98d94e1b9647c08cb295fc52597d20f0, 0x3ee1bea3a10f7508b76219f109ebe19419b3dd85, 0x647c621ceb36853ef6a907e397adf18568e70543, 0xef899e92da472e014be795ecce948308958e25a2 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
