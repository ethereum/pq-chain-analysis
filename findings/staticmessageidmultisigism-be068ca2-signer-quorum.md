---
id: staticmessageidmultisigism-be068ca2-signer-quorum
format: 2
title: "Hyperlane module for chain 1890 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbe068ca2bcb1245466af900bb18cd966d9122544#code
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
evidence_level: bytecode
checks:
- id: "vt"
  call: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x41b89bb1d918e2e508304d4a5629f0c603e2b917", "0x5b831964488915ac4fb6ccba10b61c3f131cf7ef", "0x85988f5c4d6f0caa656f3ceeb3e23d63a5ca5960"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  has: "00000000000000000000000041b89bb1d918e2e508304d4a5629f0c603e2b9170000000000000000000000005b831964488915ac4fb6ccba10b61c3f131cf7ef00000000000000000000000085988f5c4d6f0caa656f3ceeb3e23d63a5ca5960"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x4d05576a8c5b9b1a68ca945694b3fd04822e379c"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "real"
  call: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c87ae8d6ca679fad0e22aa046b30004a4a1ddbf7737fbea1634c9f915d4017e6a18d8fb0a4a5a5e777f9b57d6813ae51e4d0d10d00000001c174b4df88c826a15f86dadbc43fd635d75d35ebc23c8be820a0dfa0a64aed3b4dece514cd5f163017ca4cf429d3c2a5a1e14c1224a15feb80c25a656179ffd41ccb10110d125ed031d434bf3f4a509ba3390811be779c8932065671c971303aa359b8340e4fae37e2c6d0ee0bd43a5659eb66f72fbf9b8d0b2c10f0502ff9342b1b", "0x0300000001000007620000000000000000000000002df2c5961fedb1251f4135d55fb4c0241b5e17a60000000100000000000000000000000056eea450ab5393fc0fffe283f3846448778daeb3000000000000000000000000231ba80a64af1a355763f02d4bbb56d6884de78500000000000000000000000000000000000000000000000000000000000f4240"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - evidence-3
- id: "altered"
  call: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c87ae8d6ca679fad0e22aa046b30004a4a1ddbf7737fbea1634c9f915d4017e6a18d8fb0a4a5a5e777f9b57d6813ae51e4d0d10d00000001c174b4df88c826a15f86dadbc43fd635d75d35ebc23c8be820a0dfa0a64aed3b4dece514cd5f163016ca4cf429d3c2a5a1e14c1224a15feb80c25a656179ffd41ccb10110d125ed031d434bf3f4a509ba3390811be779c8932065671c971303aa359b8340e4fae37e2c6d0ee0bd43a5659eb66f72fbf9b8d0b2c10f0502ff9342b1b", "0x0300000001000007620000000000000000000000002df2c5961fedb1251f4135d55fb4c0241b5e17a60000000100000000000000000000000056eea450ab5393fc0fffe283f3846448778daeb3000000000000000000000000231ba80a64af1a355763f02d4bbb56d6884de78500000000000000000000000000000000000000000000000000000000000f4240"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - evidence-3
- id: "delivery"
  tx: "0x481dee157afe1981fd97aa2f6bd62dd6e954eedbe7ecca6525652f95dcd0370a"
  to: "0x1af21f438a551bb56d6edeaf6a7932107788fb23"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-3
- id: "clone"
  bytecode: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  has: "734d05576a8c5b9b1a68ca945694b3fd04822e379c"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x56eea450ab5393fc0fffe283f3846448778daeb3"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x1af21f438a551bb56d6edeaf6a7932107788fb23"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000b4700630ae7f24882a8655b011f373844d744e41"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xb4700630ae7f24882a8655b011f373844d744e41"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000076201010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000056eea450ab5393fc0fffe283f3846448778daeb300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e6541deeaefc0f30fb6cf2d12ec9e7b872893d0b"
  says: "for a message from chain 1890, 0xb4700630 hands the check to 0xe6541dee"
  for:
  - evidence-2
- id: "step-2"
  call: "0xe6541deeaefc0f30fb6cf2d12ec9e7b872893d0b"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000076201010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000056eea450ab5393fc0fffe283f3846448778daeb300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000be068ca2bcb1245466af900bb18cd966d9122544000000000000000000000000e4d0ab94779a5fb3c053e2d64f4e43bd05870e12"
  says: "0xe6541dee wants two of its two modules, 0xbe068ca2 among them"
  for:
  - evidence-2
- id: "can-change"
  call: "0x1af21f438a551bb56d6edeaf6a7932107788fb23"
  fn: "owner()(address)"
  is: "0x776b950df1a85876b2f93b99b23c8ba1ea620c7a"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs two signatures"
  for:
  - justification
  - action
  - notes
- id: safe-threshold
  call: '0x776b950df1a85876b2f93b99b23c8ba1ea620c7a'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x776b950df1a85876b2f93b99b23c8ba1ea620c7a'
  fn: VERSION()(string)
  is: 1.5.0
  says: the owner is a Safe 1.5.0
  for:
  - notes
- id: route-handle
  source: '0xebe01b643def5fecf1fec3883c2ad795f0b0a93d'
  file: contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 97
  - 110
- id: route-router
  source: '0xebe01b643def5fecf1fec3883c2ad795f0b0a93d'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0xebe01b643def5fecf1fec3883c2ad795f0b0a93d'
  file: contracts/token/libs/TokenCollateral.sol
  has: token.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 60
- id: mailbox-process
  source: '0x2127e2e455d989f1687e8be2f9ef042c41769df8'
  file: contracts/Mailbox.sol
  line: 236
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-b4700630
  call: '0xb4700630ae7f24882a8655b011f373844d744e41'
  fn: owner()(address)
  is: '0x776b950df1a85876b2f93b99b23c8ba1ea620c7a'
  says: the routing module 0xb4700630 on the route's path is owned by 0x776b950d
  for:
  - notes
- id: setter-b4700630-owner
  call: '0xb4700630ae7f24882a8655b011f373844d744e41'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000762000000000000000000000000be068ca2bcb1245466af900bb18cd966d9122544'
  from: '0x776b950df1a85876b2f93b99b23c8ba1ea620c7a'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-b4700630-other
  call: '0xb4700630ae7f24882a8655b011f373844d744e41'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000762000000000000000000000000be068ca2bcb1245466af900bb18cd966d9122544'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0xb4700630ae7f24882a8655b011f373844d744e41"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000762000000000000000000000000be068ca2bcb1245466af900bb18cd966d9122544"
  from: "0x776b950df1a85876b2f93b99b23c8ba1ea620c7a"
  is: "0x"
  says: "the owner of the routing module 0xb4700630 names another module there for chain 1890 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xb4700630ae7f24882a8655b011f373844d744e41"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000762000000000000000000000000be068ca2bcb1245466af900bb18cd966d9122544"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x6eaad0a1ca4f82f2b69d532ce0b2c441cc1a984e"
  fn: "interchainSecurityModule()(address)"
  is: "0xb4700630ae7f24882a8655b011f373844d744e41"
  says: "the route 0x6eaad0a1 names its own module"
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "055b106fff7a0c95a941628aae3372aaeb26b237082d4a60d9cadb6b8d11864e"
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the path resolves to it via 0xb4700630, and owner 0x776b950d can switch it (step 3, LOW)."
  claims: "ef44d006825d5c8ab4c800a0a41f93a6af100a61bebc23d5acc11c88c9722de6"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x776b950d, controls (set on the routing module 0xb4700630), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "a42f44d785db1fd14324ab3dbef69d0db139353ebd82b0bbe4bee72c85a368ba"
related:
- contract-be068ca2-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 1890 is genuine: two of its three validators must have signed it with ECDSA. Three contracts trust it. A quantum attacker who derives two keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xbe068ca2bcb1245466af900bb18cd966d9122544#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0x56eea450ab5393fc0fffe283f3846448778daeb3) accepts messages from chain 1890 through this module, the Mailbox's default for that chain.
- [A delivered message](https://etherscan.io/tx/0x481dee157afe1981fd97aa2f6bd62dd6e954eedbe7ecca6525652f95dcd0370a) passes its check at the block; with one digit of a signature changed, it is refused.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is two. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x776b950d, controls (set on the routing module 0xb4700630), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xbe068ca2bcb1245466af900bb18cd966d9122544: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
