---
id: contract-dc5172fc-signer-quorum
format: 2
title: "Hyperlane module for chain 70860602 trusts three of four ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdc5172fc42bf687863a23a475d8f856529f23222#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x012c55aaf08b998bcf2574ea3f7ac570dd520a17", "0x063cbcc499aae93b48f10c869de03905d32568da", "0x3160f2ddaaf2e50650abf34e82f9bb326d97afdf", "0xa4f6273675d9d674d76d10e085a64ae0ed6f0745"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  has: "000000000000000000000000012c55aaf08b998bcf2574ea3f7ac570dd520a17000000000000000000000000063cbcc499aae93b48f10c869de03905d32568da0000000000000000000000003160f2ddaaf2e50650abf34e82f9bb326d97afdf000000000000000000000000a4f6273675d9d674d76d10e085a64ae0ed6f0745"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "real"
  call: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000004b2f6f2865344ed36b9df66d098954f1c66b3a01b2da5f5924ddd1dac9262faa4f693b50302edcbb10ee6454b44bf9dca08454c0000003ac152d9750eafd1368a654c48809368683c51f5c39f40541aabeb057e1a39cb581cfb52e6c4e67d695f151ed3ae7fc1e63aef1b6048991038ceb74d5bc3399ade1b0f0e1cf4a9062bed1898c61e8eb63717fdfc968017b7d18e2d4f9b98e7cf3ca764190603af71e5891e04879d26a525aa2463cd4e806bede28979fa9a0f75fe5b1cb6740b3205fea65d12e07e6fcf62a8cdaff66638ffc38f7036034d442adc49e242041830c52ffcaedffdd20ccb5e324b64f38fcdaa863aeb79655ab4990100f31b", "0x030000003a04393f3a0000000000000000000000002781fe0a73af63568bcd26611e67cbfbe8690fa1000000010000000000000000000000002781fe0a73af63568bcd26611e67cbfbe8690fa1000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001e000100000404393f3a142a6055f069814481eb4b3fb222f2ce6b69d32c140000000000000000000000000000000000000000000000000000000000000000001b000100000101142a6055f069814481eb4b3fb222f2ce6b69d32c14000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000067000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001e000100000404393f3a1429163d789c2f891ca852579c583ce6a6278ef0300000000000000000000000000000000000000000000000000000000000000000001b000100000101145510f368085c88c6afc01158b53be83c7c9dc5ec0000000000000000000000000000000000000000000000000000000000000000000000006001030135288a6ac58b806ac6dd006ac82e800000000000000000000000174876e800000000000003f4800003f4800002a300000000000000000000056bc75e2d6310000002010348000000000000002200000000000000230000000000000025"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - evidence-3
- id: "altered"
  call: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000004b2f6f2865344ed36b9df66d098954f1c66b3a01b2da5f5924ddd1dac9262faa4f693b50302edcbb10ee6454b44bf9dca08454c0000003ac152d9750eafd1368a654c48809368683c51f5c39f40541aabeb057e1a39cb581cfb52e6c4e67d695e151ed3ae7fc1e63aef1b6048991038ceb74d5bc3399ade1b0f0e1cf4a9062bed1898c61e8eb63717fdfc968017b7d18e2d4f9b98e7cf3ca764190603af71e5891e04879d26a525aa2463cd4e806bede28979fa9a0f75fe5b1cb6740b3205fea65d12e07e6fcf62a8cdaff66638ffc38f7036034d442adc49e242041830c52ffcaedffdd20ccb5e324b64f38fcdaa863aeb79655ab4990100f31b", "0x030000003a04393f3a0000000000000000000000002781fe0a73af63568bcd26611e67cbfbe8690fa1000000010000000000000000000000002781fe0a73af63568bcd26611e67cbfbe8690fa1000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001e000100000404393f3a142a6055f069814481eb4b3fb222f2ce6b69d32c140000000000000000000000000000000000000000000000000000000000000000001b000100000101142a6055f069814481eb4b3fb222f2ce6b69d32c14000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000067000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001e000100000404393f3a1429163d789c2f891ca852579c583ce6a6278ef0300000000000000000000000000000000000000000000000000000000000000000001b000100000101145510f368085c88c6afc01158b53be83c7c9dc5ec0000000000000000000000000000000000000000000000000000000000000000000000006001030135288a6ac58b806ac6dd006ac82e800000000000000000000000174876e800000000000003f4800003f4800002a300000000000000000000056bc75e2d6310000002010348000000000000002200000000000000230000000000000025"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - evidence-3
- id: "delivery"
  tx: "0x931e3848b2aa5479572e87ed8930a93adfd8f09fd11a206222d2bd79912c6725"
  to: "0x1aea57049cc962b0b1ad5efdca2c99a62be3ee71"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-3
- id: "clone"
  bytecode: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  has: "735641bd06b156c76bc8384033cdf29516c9bff0d1"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x2781fe0a73af63568bcd26611e67cbfbe8690fa1"
  data: "0xde523cf3"
  reverts: true
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x1aea57049cc962b0b1ad5efdca2c99a62be3ee71"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000dc5172fc42bf687863a23a475d8f856529f23222"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "can-change"
  call: "0x1aea57049cc962b0b1ad5efdca2c99a62be3ee71"
  fn: "owner()(address)"
  is: "0xd01f5a8761f388797429c8c4957d9559ffde8b96"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x1aea57049cc962b0b1ad5efdca2c99a62be3ee71"
  data: "0xf794687a000000000000000000000000dc5172fc42bf687863a23a475d8f856529f23222"
  from: "0xd01f5a8761f388797429c8c4957d9559ffde8b96"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x1aea57049cc962b0b1ad5efdca2c99a62be3ee71"
  data: "0xf794687a000000000000000000000000dc5172fc42bf687863a23a475d8f856529f23222"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: owner-code
  code: '0xd01f5a8761f388797429c8c4957d9559ffde8b96'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0xd01f5a8761f388797429c8c4957d9559ffde8b96'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 4 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "6a7a1c0be655ae00ce316650c61a92668ce17d7a3709f42eaf5520fcfa2879e5"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xd01f5a87, controls (setDefaultIsm on the Mailbox)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "c858689e0a7c048fa2405069f4ad69cb1626357f3833b7f4bcc999e4e4534588"
related:
- contract-dc5172fc-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 70860602 is genuine: three of its four validators must have signed it with ECDSA. Two contracts trust it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xdc5172fc42bf687863a23a475d8f856529f23222#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0x2781fe0a73af63568bcd26611e67cbfbe8690fa1) accepts messages from chain 70860602 through this module, the Mailbox's default for that chain.
- [A delivered message](https://etherscan.io/tx/0x931e3848b2aa5479572e87ed8930a93adfd8f09fd11a206222d2bd79912c6725) passes its check at the block; with one digit of a signature changed, it is refused.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is three. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xd01f5a87, controls (setDefaultIsm on the Mailbox). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xdc5172fc42bf687863a23a475d8f856529f23222: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
