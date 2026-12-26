---
id: staticmerklerootmultisigism-4042f8e0-signer-quorum
format: 2
title: "Hyperlane module for Mitosis trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have three owners, who would each have to name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777#code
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
  call: "0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x340058f071e8376c2ecff219e1e6620deea8a3c7", "0x401f25ff73769ed85bdb449a4347a4fd2678acfe", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  has: "000000000000000000000000340058f071e8376c2ecff219e1e6620deea8a3c7000000000000000000000000401f25ff73769ed85bdb449a4347a4fd2678acfe0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010001e79001010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010001e79001010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ce6027984a42b101103a95d8d70b5d092034fe4a"
  says: "for a message from Mitosis, 0x5777ee08 hands the check to 0xce602798"
  for:
  - evidence-2
- id: "step-3"
  call: "0xce6027984a42b101103a95d8d70b5d092034fe4a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010001e79001010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777000000000000000000000000c44760cb390d802df4a65f35a2a8c21d09c1982f"
  says: "0xce602798 wants one of its two modules, 0x4042f8e0 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000005000000000000000000000000340058f071e8376c2ecff219e1e6620deea8a3c7000000000000000000000000401f25ff73769ed85bdb449a4347a4fd2678acfe0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000001e7900000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0x5777ee08 names another module there for Mitosis in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000001e7900000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x36fda966cffff8a9cdc814f546db0e6378bfef35"
  fn: "interchainSecurityModule()(address)"
  is: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the route 0x36fda966 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010001e79001010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000036fda966cffff8a9cdc814f546db0e6378bfef35000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "for a message from Mitosis to it, 0x9890de74 passes the check on to 0x5777ee08"
  for:
  - notes
- id: "sw-r1"
  call: "0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a"
  data: "0x0e72cc060000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  from: "0x1248163214d9a0d6f02932a245370d3fd9613a82"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r1-other"
  call: "0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a"
  data: "0x0e72cc060000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r2"
  call: "0x36fda966cffff8a9cdc814f546db0e6378bfef35"
  data: "0x0e72cc060000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r2-other"
  call: "0x36fda966cffff8a9cdc814f546db0e6378bfef35"
  data: "0x0e72cc060000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r3"
  call: "0xaff06a0cdcd30965160709f8e56e9b0eb54b177a"
  data: "0x0e72cc060000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  from: "0x2ee05a650b3c13020d7425c77e5b129f0248e2be"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r3-other"
  call: "0xaff06a0cdcd30965160709f8e56e9b0eb54b177a"
  data: "0x0e72cc060000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ac94-7484-7463-bda3-2928bd827903, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-run at block 26,700,000 holds: the validators and threshold in the module's code, the path from the route to it, and the route owner's setter call that switches it while another account's call reverts."
  claims: "140eed685a3c32d6dc21165db0c0849fdbdbdd1378b929ce2a926d53ec5a6ccf"
related: []
---

## What happens

This Hyperlane module decides whether a message from Mitosis is genuine: three of its five validators must have signed it with ECDSA. Three contracts trust it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a) accepts messages from Mitosis through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0xc44760cb390d802df4a65f35a2a8c21d09c1982f) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module. They hold no priced token. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. An aggregation module wants one of two: this module or 0xc44760cb, with the same validators and the same threshold, so three validator keys are enough for the route named above. Rated MEDIUM (exposure rubric, step 3): its routes have three owners, 0x12481632, 0x2ee05a65, 0xa7eccdb9, who would each have to name another module by a setter call; up to ten is several (the owner's answer of 2026-12-25). Hyperlane's Safe 0x562dfaac isn't counted (R1/R2, the owner, 2026-12-25).

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (step 3): three route owners must each act (R1/R2, the owner, 2026-12-25; the owner's answer of 2026-12-25).
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
