---
id: contract-95d6f544-fixed-signer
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
  address: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x95d6f544c89d4ee713a0397a7f46570d96c8fa11#code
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
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x698810f8ae471f7e34860b465aeeb03df407be47", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc1545f9fe903736b2e438b733740bd3516486da5", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  has: "0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000698810f8ae471f7e34860b465aeeb03df407be47000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c1545f9fe903736b2e438b733740bd3516486da5000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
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
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000000054d19613f20dd72721a146ed408971a2cca9bd104466f91dc7ba4d2a7ceaa18d69d95b611d519b397db45bd59d513782e6296a00002bb32f3842171662219f9622ff3e3e15c100e37de6ffd3210a47a50eb543a97b4e5d243a1dd425ebef338bf266b077ff288539967808adf5ad914da140feb41e30cd1b09c79d43ff56ea7ca6b6d88a1095ec54dfbfee2c5e7555ea3d3190c064857da225f225668bb7d589d5aaa2dbbf98066c0abfeb7543870c51af558c1288e66d3c1b9888ccce4509ce618d1a989afa6447be6ef19d0a84261b4dc9f8fe7ee92e0d905dbaf0a14b4e764d17aaaf14cb83fa1123512f052f69b4aa1f43ac038fc91a7b1c", "0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000000054d19613f20dd72721a146ed408971a2cca9bd104466f91dc7ba4d2a7ceaa18d69d95b611d519b397db45bd59d513782e6296a00002bb32f3842171662219f9622ff3e3e15c100e37de6ffd3210a47a50eb543a97b4e5d243a1dd425ebef338af266b077ff288539967808adf5ad914da140feb41e30cd1b09c79d43ff56ea7ca6b6d88a1095ec54dfbfee2c5e7555ea3d3190c064857da225f225668bb7d589d5aaa2dbbf98066c0abfeb7543870c51af558c1288e66d3c1b9888ccce4509ce618d1a989afa6447be6ef19d0a84261b4dc9f8fe7ee92e0d905dbaf0a14b4e764d17aaaf14cb83fa1123512f052f69b4aa1f43ac038fc91a7b1c", "0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x81b20e578be465e00c7165aad5b6cebbba46b94637cac33d9da79cc9da8f35f2"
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
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x698810f8ae471f7e34860b465aeeb03df407be47"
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
  code: "0xc1545f9fe903736b2e438b733740bd3516486da5"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the route sets no module of its own, so the Mailbox default applies
  for:
  - notes
- id: route-step-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855'
  is: '0xd61aa10bc5070962e679fc10bfd9b4b315f9cb0e'
  says: the routing module sends this origin to 0xd61aa10bc5070962e679fc10bfd9b4b315f9cb0e
  for:
  - notes
- id: route-step-3
  call: '0xd61aa10bc5070962e679fc10bfd9b4b315f9cb0e'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855'
  is:
  - - '0x95d6f544c89d4ee713a0397a7f46570d96c8fa11'
    - '0xafdc0567489621eb5a8efb665e7fd5260e0fbd17'
  - 1
  says: the module's tree includes 0x95d6f544c89d4ee713a0397a7f46570d96c8fa11 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "1daf1e4da7dab7ad03bbfade4212f64b94c4dadd29e25e1ed53becd499840594"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x95d6f544c89d4ee713a0397a7f46570d96c8fa11#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x81b20e578be465e00c7165aad5b6cebbba46b94637cac33d9da79cc9da8f35f2) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 480 for recipient 0x9a9c33115455a929d3d821cee4a01e38241bf375. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x95d6f544c89d4ee713a0397a7f46570d96c8fa11: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,610,097.

- Route check: Routes naming it at the block: hypxerc20lockbox-9a9c3311-multisig-ism-validators; hyperc20collateral-e1de9910-multisig-ism-validators; 0xec03abb6de97b153cc31724cd8da9aa897d1b075; and 1 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
