---
id: contract-ffd28a63-fixed-signer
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
  address: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xffd28a634c51262f129fed217c11e9ba166e2508#code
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
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f764ec3569598fde1e4fda5696fffbb640cb56a6/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [notes]
- id: "vt"
  call: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x93911a19cd8914220f6287d515187e7751817683", "0xa9c4c16a4e2cf4628e1bb045cfee9de2f1c3c24a", "0xf9c6519dbd9a42bc6a60ea8daec3fa3830f40241"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  has: "00000000000000000000000093911a19cd8914220f6287d515187e7751817683000000000000000000000000a9c4c16a4e2cf4628e1bb045cfee9de2f1c3c24a000000000000000000000000f9c6519dbd9a42bc6a60ea8daec3fa3830f40241"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xffd28a634c51262f129fed217c11e9ba166e2508"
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
  call: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000040ca4155c0334f7e0f6d7f80536b59ef8831c9fb5ab469a32f4e855486b79b5802209610cc647e47f78071ea7cdddd7d8ec3d6b4000021d923c3c81a61ed14c3fcae2c2c03cfeb1ed778ef1cc5ff1535274f82c05658d90b44034cf707b06ce9e4cc745dac0c2cee9439563d5d4f37df17bde2961367c9561cde47bef0c53b2bd8df69530a71e155d454f0f34c53b71770784895827609c8904f241b73b13f87c29f73566a8d044f3a6fb342664cb16c911f40a97af045230d1b", "0x03000021d9000010120000000000000000000000002bef59e84615371304bd731601f6344f5f30450400000001000000000000000000000000eb1b48b238e15a62e1858a601b6bffdf41163ae3000000000000000000000000b9fafd93155331d4b92949f2fbfeaaffc547e2a90000000000000000000000000000000000000000000000000000000000623dc8"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000040ca4155c0334f7e0f6d7f80536b59ef8831c9fb5ab469a32f4e855486b79b5802209610cc647e47f78071ea7cdddd7d8ec3d6b4000021d923c3c81a61ed14c3fcae2c2c03cfeb1ed778ef1cc5ff1535274f82c05658d90b44034cf707b06ce9e5cc745dac0c2cee9439563d5d4f37df17bde2961367c9561cde47bef0c53b2bd8df69530a71e155d454f0f34c53b71770784895827609c8904f241b73b13f87c29f73566a8d044f3a6fb342664cb16c911f40a97af045230d1b", "0x03000021d9000010120000000000000000000000002bef59e84615371304bd731601f6344f5f30450400000001000000000000000000000000eb1b48b238e15a62e1858a601b6bffdf41163ae3000000000000000000000000b9fafd93155331d4b92949f2fbfeaaffc547e2a90000000000000000000000000000000000000000000000000000000000623dc8"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x577e4959646050d0cad06abb7d2e81e9cc1345eb44ffb987db9931d84c4f4624"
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
  code: "0x93911a19cd8914220f6287d515187e7751817683"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xa9c4c16a4e2cf4628e1bb045cfee9de2f1c3c24a"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xf9c6519dbd9a42bc6a60ea8daec3fa3830f40241"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0xeb1b48b238e15a62e1858a601b6bffdf41163ae3'
  fn: interchainSecurityModule()(address)
  is: '0x3299285f78c0f3223c2ca016ae496210c3fb78ab'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x3299285f78c0f3223c2ca016ae496210c3fb78ab'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000000000038000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eb1b48b238e15a62e1858a601b6bffdf41163ae3'
  is:
  - - '0xf62181c03ae6f3ab6db38de672f050d08e6b2768'
    - '0xf828f666958a324e0db0f6deb9dda996ef9bcb41'
  - 1
  says: the module's tree includes 0xf828f666958a324e0db0f6deb9dda996ef9bcb41 for this origin
  for:
  - notes
- id: route-step-2
  call: '0xf828f666958a324e0db0f6deb9dda996ef9bcb41'
  fn: route(bytes)(address)
  args:
  - '0x030000000000000038000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eb1b48b238e15a62e1858a601b6bffdf41163ae3'
  is: '0xffd28a634c51262f129fed217c11e9ba166e2508'
  says: the routing module sends this origin to 0xffd28a634c51262f129fed217c11e9ba166e2508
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "58b1dbddc7e47f93f18f8051dd2eb24567eeea5d52e4f334a67819f37ce8c731"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4 readers match routes.tsv; the 2 holding USDC/USDT (24.0k, 42.9k) have another module for every chain they use; the other 2 hold nothing (my scan); search named"
  claims: "c4a75fb2f28b45c49d230f33bc7044bc2b3b745924170484d1f10f37dd9f6318"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xffd28a634c51262f129fed217c11e9ba166e2508#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x577e4959646050d0cad06abb7d2e81e9cc1345eb44ffb987db9931d84c4f4624) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 4114 for recipient 0xeb1b48b238e15a62e1858a601b6bffdf41163ae3. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 4 reach this module. 2 of them hold or pay out tokens, and can still pass a message through a module with other validators. The other 2 hold no tokens. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xffd28a634c51262f129fed217c11e9ba166e2508: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,691,471.

- Route check: Routes naming it at the block: CrossCollateralRouter 0xeb1b48b238e15a62e1858a601b6bffdf41163ae3; CrossCollateralRouter 0xa9c9a8fb36ce3e5ffbac3757da7141262723541f. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
