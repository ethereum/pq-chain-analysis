---
id: contract-20962487-fixed-signer
format: 2
title: "Hyperlane module stops if three of six fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its six validators are fixed in its code; if three take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x20962487898611373d7bc7382d5f44a8c8f98566#code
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
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0c760f4bcb508db9144b0579e26f5ff8d94daf4d", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x6fbceb2680c8181acf3d1b5f0189e3beaa985338", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  has: "0000000000000000000000000c760f4bcb508db9144b0579e26f5ff8d94daf4d0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000006fbceb2680c8181acf3d1b5f0189e3beaa985338000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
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
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c077a0cc408173349b1c9870c667b40fe3c01dd748e3402297adc1d24a543d22303ba9fb59ea1a8639a838d29ac9b097c181d2cc0004e0ae08764feb1305c76dccf6190887f422297ee4884d9a36080e02a913bc4a3a982666ce2d83cd1339ca167265142d292f906b2e34baee960a77e7b8778362f3dcb31ba7137b9c9b1f97db3a9839d0021538d0a5ae588d460c955e3daf02090dee1a7f44b619b8ec9a2e87b98c0bf1ff5b97e2c8411114ddb8de672ec6c9183d6491d51b3661ded34d580fabcf24d1d93a6f622f435fdbcc8bdcbb8c1da207b58956353c180077668a66066043a976d0462336e18d8d167edc4bc4b5f29312eaef03ca191b0b89300bbd6d1d3600a06d139a11bf51a2e46fabdeadb6c678e36f2aaff0477e37e226052f4fa3fb7535a3e3453514d39a8eb711c4c6fb18ecc2fd166c0fa2f21c", "0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c077a0cc408173349b1c9870c667b40fe3c01dd748e3402297adc1d24a543d22303ba9fb59ea1a8639a838d29ac9b097c181d2cc0004e0ae08764feb1305c76dccf6190887f422297ee4884d9a36080e02a913bc4a3a982666ce2d83cd1339ca177265142d292f906b2e34baee960a77e7b8778362f3dcb31ba7137b9c9b1f97db3a9839d0021538d0a5ae588d460c955e3daf02090dee1a7f44b619b8ec9a2e87b98c0bf1ff5b97e2c8411114ddb8de672ec6c9183d6491d51b3661ded34d580fabcf24d1d93a6f622f435fdbcc8bdcbb8c1da207b58956353c180077668a66066043a976d0462336e18d8d167edc4bc4b5f29312eaef03ca191b0b89300bbd6d1d3600a06d139a11bf51a2e46fabdeadb6c678e36f2aaff0477e37e226052f4fa3fb7535a3e3453514d39a8eb711c4c6fb18ecc2fd166c0fa2f21c", "0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc"]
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
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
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
  code: "0x6fbceb2680c8181acf3d1b5f0189e3beaa985338"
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
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "d9568055bb53aab72a6b79f7145bf3ac1e7419b2d59485b907828ae8e545624c"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from four of its six validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x20962487898611373d7bc7382d5f44a8c8f98566#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xca6b3afd795f6c47f534b599261c748549af912693931aad823d1645a52ea640) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 59144 for recipient 0xc59336d8edda9722b4f1ec104007191ec16f7087. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x20962487898611373d7bc7382d5f44a8c8f98566: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,691,774.
- Routes at block 26,690,000: 0xfcc1d596ad6cab0b5394eaa447d8626813180f32, 0xc59336d8edda9722b4f1ec104007191ec16f7087, 0x91f822fafc1db552e78f49941776acb2a78fd422 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
