---
id: contract-891458e8-fixed-signer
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
  address: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x891458e81a164d83932b9f9487211e336fdc2f8b#code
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
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x28e00979336d4faef1eed9ac35ad3adc5e5ec5bd", "0x3c9a49f0e601c186e134aee2c75c482869dc0dc6", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  has: "00000000000000000000000028e00979336d4faef1eed9ac35ad3adc5e5ec5bd0000000000000000000000003c9a49f0e601c186e134aee2c75c482869dc0dc60000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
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
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000d0d6fe6f7a9c6cd1dd6d370267f2a650cd1c08d4afee231cdef74199ae907928db5422ef096f7064adb6c7f5ca61d5a34878af300000004278d9fcd7fd81eae33827ffda46dcffe01c4202d8f120d2653cd76e93dfab62eb0259cd4e5184059730badda250c3f5b98cd671d6bbba468bd5a4a60cbbf2fa761c37901056033d52a1f76c49a3d00c9f318dfdb8debb8c3fd5cd43ebcdd85eac48245a1ca28a72632af1096edd58d8ce1097e0d1591fc0be8ac14d2b739fd8fe061c2c3dfb6abae99b502be1d7ea3846a31d38dabaac1bfb1cbe2c8777f360ccac284b9d1df89f42076ca51e35c6f5e6920728819d7bcc9262124ed73e44f836f2271b", "0x030000004f2b6653dc00000000000000000000000032fc841db3cebb8b1d3b70966ec5d17fa4b1959100000001000000000000000000000000ec03abb6de97b153cc31724cd8da9aa897d1b075000000002b6653dc55b1da73d5eb2545c79d3d07646e34198c213ea27ec060fb4e1e1a899b7846df000000000000000000000000256b70644f5d77bc8e2bb82c731ddf747ecb1471"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000d0d6fe6f7a9c6cd1dd6d370267f2a650cd1c08d4afee231cdef74199ae907928db5422ef096f7064adb6c7f5ca61d5a34878af300000004278d9fcd7fd81eae33827ffda46dcffe01c4202d8f120d2653cd76e93dfab62eb0259cd4e5184059731badda250c3f5b98cd671d6bbba468bd5a4a60cbbf2fa761c37901056033d52a1f76c49a3d00c9f318dfdb8debb8c3fd5cd43ebcdd85eac48245a1ca28a72632af1096edd58d8ce1097e0d1591fc0be8ac14d2b739fd8fe061c2c3dfb6abae99b502be1d7ea3846a31d38dabaac1bfb1cbe2c8777f360ccac284b9d1df89f42076ca51e35c6f5e6920728819d7bcc9262124ed73e44f836f2271b", "0x030000004f2b6653dc00000000000000000000000032fc841db3cebb8b1d3b70966ec5d17fa4b1959100000001000000000000000000000000ec03abb6de97b153cc31724cd8da9aa897d1b075000000002b6653dc55b1da73d5eb2545c79d3d07646e34198c213ea27ec060fb4e1e1a899b7846df000000000000000000000000256b70644f5d77bc8e2bb82c731ddf747ecb1471"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x165aa5dc1cd7a9bf881e09ea62fb2f4d2a1e9aefdb9f8cd548924627a4d6142c"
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
  code: "0x28e00979336d4faef1eed9ac35ad3adc5e5ec5bd"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x3c9a49f0e601c186e134aee2c75c482869dc0dc6"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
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
  claims: "a679da04148783e9abfb010b3f0af842130fc35068c0d737b0848f5d1a0520de"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x891458e81a164d83932b9f9487211e336fdc2f8b#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x165aa5dc1cd7a9bf881e09ea62fb2f4d2a1e9aefdb9f8cd548924627a4d6142c) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 728126428 for recipient 0xec03abb6de97b153cc31724cd8da9aa897d1b075. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x891458e81a164d83932b9f9487211e336fdc2f8b: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,558,778.
- Routes at block 26,690,000: 0x647c621ceb36853ef6a907e397adf18568e70543, 0x88ac0fc430130983c0ddeb4c22574056d8340ca8, 0xec03abb6de97b153cc31724cd8da9aa897d1b075, 0xe2d6a63d4f932a47aad0b1fcbcd7baf541410d5a name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
