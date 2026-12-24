---
id: contract-969e8a22-fixed-signer
format: 2
title: "Hyperlane module stops if three of six fixed validators take real code"
status: candidate
severity: INFORMATIONAL
justification: "Its six validators are fixed in its code; if three take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x969e8a227e1547658c4e2ce46559fda67da69806"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x969e8a227e1547658c4e2ce46559fda67da69806#code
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
  call: "0x969e8a227e1547658c4e2ce46559fda67da69806"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x24c1506142b2c859aee36474e59ace09784f71e8", "0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc67789546a7a983bf06453425231ab71c119153f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x969e8a227e1547658c4e2ce46559fda67da69806"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x969e8a227e1547658c4e2ce46559fda67da69806"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca400000000000000000000000024c1506142b2c859aee36474e59ace09784f71e80000000000000000000000002d74f6edfd08261c927ddb6cb37af57ab89f0eff0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c67789546a7a983bf06453425231ab71c119153f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x969e8a227e1547658c4e2ce46559fda67da69806"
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
  call: "0x969e8a227e1547658c4e2ce46559fda67da69806"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000fdb9cd5f9daaa2e4474019405a328a88e7484f26c329fba640297d0f8546d4d8d02ba805bcaf7b6d845247773541fff24f90bab4000698aa6c21aafea96074b0cebe9296491044db49c655756c1716e2b03ca445ff3b7cf811a5c1740d485abf856405b3ee6691ce05c38fc78528a4df77be6ec6b5c095d51b2a48a22c2eade11056e7e32968f118fdc3dd204e8430a18a0e59af9ffbe573c167e6330f5b991d2f8eb28bb5c41cc2ef635e8d3802366fd3ba91a02918d1a4961ce8d7071bf282d0962a4e29cf509b6671b289384e416358a316b234985394215b209ac36b92f1a0c302ab344fced2cae1c3f0100c27c1d1823813700341fac6551ca334d67d13882b20183a01819101e5f6a29d215aed11472d515c592de8230f7e7c918192b081f0c3655069b0cfa27cac7854ea42656c76c306f7c1d7f824f6e41b", "0x0300069faa00000038000000000000000000000000365de036a1f7dccb621530d517133521debb201300000001000000000000000000000000b71183f48f7f7789d40551149be28a51f9a97f9a000000000000000000000000540e5dc0590aee53f3652d942199268cde559db9000000000000000000000000000000000000000000aa1ced6a4d01397c0f31f5"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x969e8a227e1547658c4e2ce46559fda67da69806"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000fdb9cd5f9daaa2e4474019405a328a88e7484f26c329fba640297d0f8546d4d8d02ba805bcaf7b6d845247773541fff24f90bab4000698aa6c21aafea96074b0cebe9296491044db49c655756c1716e2b03ca445ff3b7cf811a5c1740d485abf846405b3ee6691ce05c38fc78528a4df77be6ec6b5c095d51b2a48a22c2eade11056e7e32968f118fdc3dd204e8430a18a0e59af9ffbe573c167e6330f5b991d2f8eb28bb5c41cc2ef635e8d3802366fd3ba91a02918d1a4961ce8d7071bf282d0962a4e29cf509b6671b289384e416358a316b234985394215b209ac36b92f1a0c302ab344fced2cae1c3f0100c27c1d1823813700341fac6551ca334d67d13882b20183a01819101e5f6a29d215aed11472d515c592de8230f7e7c918192b081f0c3655069b0cfa27cac7854ea42656c76c306f7c1d7f824f6e41b", "0x0300069faa00000038000000000000000000000000365de036a1f7dccb621530d517133521debb201300000001000000000000000000000000b71183f48f7f7789d40551149be28a51f9a97f9a000000000000000000000000540e5dc0590aee53f3652d942199268cde559db9000000000000000000000000000000000000000000aa1ced6a4d01397c0f31f5"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x5ee8fff2a240c7373e947880290a338c28df20c60f8418535cfa40ade8ef9f81"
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
  code: "0x24c1506142b2c859aee36474e59ace09784f71e8"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "validator-6"
  code: "0xc67789546a7a983bf06453425231ab71c119153f"
  is: "empty"
  says: "validator 6 has no code at the block"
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
reviews: []
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from four of its six validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x969e8a227e1547658c4e2ce46559fda67da69806#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x5ee8fff2a240c7373e947880290a338c28df20c60f8418535cfa40ade8ef9f81) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 56 for recipient 0xb71183f48f7f7789d40551149be28a51f9a97f9a. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-3cf30c1d-multisig-ism-validators`, `hyperc20collateral-b71183f4-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x969e8a227e1547658c4e2ce46559fda67da69806: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,809.

### Questions

- Which routes name this module now, and which team runs them? The recipient of the re-run message is only one of them.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
