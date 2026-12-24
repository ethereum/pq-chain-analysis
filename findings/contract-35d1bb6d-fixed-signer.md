---
id: contract-35d1bb6d-fixed-signer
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
  address: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb#code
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
  call: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc61209c6b133791c729d0cbe49d6da96c30a515f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c61209c6b133791c729d0cbe49d6da96c30a515f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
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
  call: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000c0ab87f029ce4571fa664ae868b51e7551bbb5a4d29b4efa2fff07d13ad6a972184b1f17571212edf0e53bf001bd71aeb378def83ff600caeb340518b9a9000011cdd710397eafda226b72ef21c6cf146cc767e05928dc8f6c4485bd394e6ced87a22311a717b52093fe7b3efa5f71c2bbb34756336a0d712a480c1a612d3c10d4431b49e14fd4cb3c838bcf4f0e550dae8220f530634c65cf425aaa7f63249be060df4730fbfc2f174e8b863c9e67bef87cdf50b6fa57feacb25dc89dce037199cf941c", "0x03000011cd61646a5c0000c0c72aa90f3d29298589869655a52aa31608ff6a2a911bbfc61cc45fd4bb0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c027740000000000000000000000004fe8bb17ec20a2f6cb776a93b4960792105aecb8000000000000000000000000000000000000000000002fa54641bae8aaa00000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000c0ab87f029ce4571fa664ae868b51e7551bbb5a4d29b4efa2fff07d13ad6a972184b1f17571212edf0e53bf001bd71aeb378def83ff600caeb340518b9a9000011cdd710397eafda226b72ef21c6cf146cc767e05928dc8f6c4485bd394e6ced87a22311a717b52093fe7a3efa5f71c2bbb34756336a0d712a480c1a612d3c10d4431b49e14fd4cb3c838bcf4f0e550dae8220f530634c65cf425aaa7f63249be060df4730fbfc2f174e8b863c9e67bef87cdf50b6fa57feacb25dc89dce037199cf941c", "0x03000011cd61646a5c0000c0c72aa90f3d29298589869655a52aa31608ff6a2a911bbfc61cc45fd4bb0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c027740000000000000000000000004fe8bb17ec20a2f6cb776a93b4960792105aecb8000000000000000000000000000000000000000000002fa54641bae8aaa00000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xad6eecbe94a93a11babf6d429491235f1d05789a80da83e40047780b2cf7c24a"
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
  code: "0xc61209c6b133791c729d0cbe49d6da96c30a515f"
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
  claims: "7f1c4ad6953bdb8943b44d2eeb82f1e093f5454cf502478a946a69f38d686858"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xad6eecbe94a93a11babf6d429491235f1d05789a80da83e40047780b2cf7c24a) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1633970780 for recipient 0x94a766ebdfbbff21428b6c504be7405e74c02774. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-67899664-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,686,489.
- Routes at block 26,690,000: 0x94a766ebdfbbff21428b6c504be7405e74c02774, 0x67899664446ccfadf75e0d3f5668be262acd1069, 0x20d0159c2369d115a7e430516e635267c08ace19, 0x0e993e49df1b7412ded493eaaf806730b74378b9 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
