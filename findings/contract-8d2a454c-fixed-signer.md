---
id: contract-8d2a454c-fixed-signer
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
  address: "0x8d2a454c38599de222414ed73a8e207d0748cab1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8d2a454c38599de222414ed73a8e207d0748cab1#code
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
  call: "0x8d2a454c38599de222414ed73a8e207d0748cab1"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa40203b5301659f1e201848d92f5e81f64f206f5", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xff9c1e7b266a36eda0d9177d4236994d94819dc0"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x8d2a454c38599de222414ed73a8e207d0748cab1"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x8d2a454c38599de222414ed73a8e207d0748cab1"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a40203b5301659f1e201848d92f5e81f64f206f5000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000ff9c1e7b266a36eda0d9177d4236994d94819dc0"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x8d2a454c38599de222414ed73a8e207d0748cab1"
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
  call: "0x8d2a454c38599de222414ed73a8e207d0748cab1"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000a8a311b69f688c1d9928259d872c31ca0d473642c9aa4d98af265914ce75643e5662a3bbf3d18deb568e92f7e496f54fb0ef54d700020d6f72bbc1a2a76a5250f7c35a2b2dfcdd08be7e9841eb67b62c80f350eeb32afd8f72ee3fa6527018dce530c75c49daadd0dbe0fede960d98309bacea0c608deda51bc1e48da4324259144fc5565954efe4bef25b41b587e5219ac692f21e1be5017f77124e632ccb9c240ab3149691e10297c00c9066407ca97c11e08b93f8973abe1cb7f4a1bb8b6614b9fdb8a0872df858a755159c66c4ba076acf6ea3760a5e3b2c33c19c57e23f71bfd7be54937f36cbebb795b04712c577f026da4b7dc2acf9aa1b", "0x0300020d6f0000def10000000000000000000000000de665377a5b0d390469d0ea0fcae55e0c14f4c400000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000094a468fcb53a043bf5cd95ef21892e02c71134be00000000000000000000000000000000000000000000000000000002f20fd83a"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x8d2a454c38599de222414ed73a8e207d0748cab1"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000a8a311b69f688c1d9928259d872c31ca0d473642c9aa4d98af265914ce75643e5662a3bbf3d18deb568e92f7e496f54fb0ef54d700020d6f72bbc1a2a76a5250f7c35a2b2dfcdd08be7e9841eb67b62c80f350eeb32afd8f72ee3fa6527018dce430c75c49daadd0dbe0fede960d98309bacea0c608deda51bc1e48da4324259144fc5565954efe4bef25b41b587e5219ac692f21e1be5017f77124e632ccb9c240ab3149691e10297c00c9066407ca97c11e08b93f8973abe1cb7f4a1bb8b6614b9fdb8a0872df858a755159c66c4ba076acf6ea3760a5e3b2c33c19c57e23f71bfd7be54937f36cbebb795b04712c577f026da4b7dc2acf9aa1b", "0x0300020d6f0000def10000000000000000000000000de665377a5b0d390469d0ea0fcae55e0c14f4c400000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000094a468fcb53a043bf5cd95ef21892e02c71134be00000000000000000000000000000000000000000000000000000002f20fd83a"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x1cac209886b367263342e764165e3f2ca23369d1529416444437e40eb8f45ebe"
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
  code: "0xa40203b5301659f1e201848d92f5e81f64f206f5"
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
- id: "validator-5"
  code: "0xff9c1e7b266a36eda0d9177d4236994d94819dc0"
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
  claims: "5e34f324b883f030afeae98375d3aa97e0b0b4f42797c66c7e22786ee38df702"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x8d2a454c38599de222414ed73a8e207d0748cab1#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x1cac209886b367263342e764165e3f2ca23369d1529416444437e40eb8f45ebe) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 57073 for recipient 0xe1de9910fe71cc216490ac7fcf019e13a34481d7. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x8d2a454c38599de222414ed73a8e207d0748cab1: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,645,432.
- Routes at block 26,690,000: 0xe1de9910fe71cc216490ac7fcf019e13a34481d7, 0x88ac0fc430130983c0ddeb4c22574056d8340ca8, 0xc59336d8edda9722b4f1ec104007191ec16f7087 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
