---
id: contract-7f348403-fixed-signer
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
  address: "0x7f3484031676dee95956db3f215475971b2417a2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7f3484031676dee95956db3f215475971b2417a2#code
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
  call: "0x7f3484031676dee95956db3f215475971b2417a2"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xbcbed4d11e946844162cd92c6d09d1cf146b4006"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x7f3484031676dee95956db3f215475971b2417a2"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x7f3484031676dee95956db3f215475971b2417a2"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000bcbed4d11e946844162cd92c6d09d1cf146b4006"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x7f3484031676dee95956db3f215475971b2417a2"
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
  call: "0x7f3484031676dee95956db3f215475971b2417a2"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000009eaac366bfd70430cfee6e70265fefff1cfc9e47dd0496be8c7f555bbd9d3c59b5dcb361b261c78e2994dea59cdb87be855a84130001dcb8b55176901b523de1c196f81b5aa492a172f42b3708ff26c0678fe87640222a603fbc836aa3ef45e5d009c4b87459238f3bde806fed8f1937bf7c0d846939e6641c5aa2be9af3a162223641688f521fab136e3a406b76d305ca65ae586a74e41daa24eae9bdefdab1152fd57ebc5d49540524b3cd70c392dfba43bb15359aeacb701cbf7c6cec2c44bfb23208cc8ab992f13872cc1202a8c7528fd0de3586dfc737d0695f96486a1a1dc7c57f3e7e99ed9e6f80c4c742fa1538356db2fe742466d0361c", "0x030001dcbd00000082000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000000823a6f89fa6c625b69b77130b506571c1d4dffde61d54f3a30ba899b6bf62434c40000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x7f3484031676dee95956db3f215475971b2417a2"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000009eaac366bfd70430cfee6e70265fefff1cfc9e47dd0496be8c7f555bbd9d3c59b5dcb361b261c78e2994dea59cdb87be855a84130001dcb8b55176901b523de1c196f81b5aa492a172f42b3708ff26c0678fe87640222a603fbc836aa3ef45e5d109c4b87459238f3bde806fed8f1937bf7c0d846939e6641c5aa2be9af3a162223641688f521fab136e3a406b76d305ca65ae586a74e41daa24eae9bdefdab1152fd57ebc5d49540524b3cd70c392dfba43bb15359aeacb701cbf7c6cec2c44bfb23208cc8ab992f13872cc1202a8c7528fd0de3586dfc737d0695f96486a1a1dc7c57f3e7e99ed9e6f80c4c742fa1538356db2fe742466d0361c", "0x030001dcbd00000082000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000000823a6f89fa6c625b69b77130b506571c1d4dffde61d54f3a30ba899b6bf62434c40000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x073f4f23c10c56b8a2d4975c1e2a4fb0fcfc0508416e7e070aa349bb2354f0a5"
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
  code: "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4"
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
- id: "validator-4"
  code: "0xbcbed4d11e946844162cd92c6d09d1cf146b4006"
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
  claims: "11c060c03c04d148518080a115c08ea14dc0c4506cc6de44c7c12c347d2a3dd1"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x7f3484031676dee95956db3f215475971b2417a2#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x073f4f23c10c56b8a2d4975c1e2a4fb0fcfc0508416e7e070aa349bb2354f0a5) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 130 for recipient 0xec08fb4647f3f50d1162a578d481266687c60fc5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x7f3484031676dee95956db3f215475971b2417a2: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,606,743.
- Routes at block 26,690,000: 0xec08fb4647f3f50d1162a578d481266687c60fc5, 0xec03abb6de97b153cc31724cd8da9aa897d1b075 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
