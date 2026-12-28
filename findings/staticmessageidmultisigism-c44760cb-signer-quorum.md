---
id: staticmessageidmultisigism-c44760cb-signer-quorum
format: 2
title: "Hyperlane module for Mitosis trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have three owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc44760cb390d802df4a65f35a2a8c21d09c1982f#code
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
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x340058f071e8376c2ecff219e1e6620deea8a3c7", "0x401f25ff73769ed85bdb449a4347a4fd2678acfe", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  has: "000000000000000000000000340058f071e8376c2ecff219e1e6620deea8a3c7000000000000000000000000401f25ff73769ed85bdb449a4347a4fd2678acfe0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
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
  says: "0xce602798 wants one of its two modules, 0xc44760cb among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - notes
- id: "twin"
  call: "0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000005000000000000000000000000340058f071e8376c2ecff219e1e6620deea8a3c7000000000000000000000000401f25ff73769ed85bdb449a4347a4fd2678acfe0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner is a Safe that needs six signatures
  for:
  - notes
- id: safe-version
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000001e7900000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000001e7900000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a"
  data: "0x0e72cc06000000000000000000000000c44760cb390d802df4a65f35a2a8c21d09c1982f"
  from: "0x1248163214d9a0d6f02932a245370d3fd9613a82"
  is: "0x"
  says: "the owner of the route 0x12481632 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a"
  data: "0x0e72cc06000000000000000000000000c44760cb390d802df4a65f35a2a8c21d09c1982f"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x36fda966cffff8a9cdc814f546db0e6378bfef35"
  data: "0x0e72cc06000000000000000000000000c44760cb390d802df4a65f35a2a8c21d09c1982f"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: "0x"
  says: "the owner of the route 0x36fda966 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xaff06a0cdcd30965160709f8e56e9b0eb54b177a"
  data: "0x0e72cc06000000000000000000000000c44760cb390d802df4a65f35a2a8c21d09c1982f"
  from: "0x2ee05a650b3c13020d7425c77e5b129f0248e2be"
  is: "0x"
  says: "the owner of the route 0xaff06a0c names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b0000000000000000000000000000000000000000000000000000000000000000000000000000000036fda966cffff8a9cdc814f546db0e6378bfef350000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000000000000000000000000000aff06a0cdcd30965160709f8e56e9b0eb54b177a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001248163214d9a0d6f02932a245370d3fd9613a82000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a7eccdb9be08178f896c26b7bbd8c3d4e844d9ba0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000002ee05a650b3c13020d7425c77e5b129f0248e2be"
  says: "who controls one route of each owner: 3 reads, no two owners the same"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 5 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "8bb8ee9c72c074bd2ddb3f2ecde79a17f57b75e60b6380caff797eeb2aadd990"
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 5 validators in code, the path resolves to it via 0x5777ee08, and owner 0x562dfaac can switch it (step 3, LOW)."
  claims: "78dc39d3c07fceaeef28c39445257efcffc8995597df110a4e19c62727498b35"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 23/23 checks ok at block 26700000: 0xc44760cb fixes 3 of 5 ECDSA validators; 3 independent route owners (MEDIUM)."
  claims: "cced9286299651484ba1522697b21890a6c94080a614f651bc898edcb59e9b79"
related:
- contract-c44760cb-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Mitosis is genuine: three of its five validators must have signed it with ECDSA. Three contracts trust it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xc44760cb390d802df4a65f35a2a8c21d09c1982f#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a) accepts messages from Mitosis through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module. They hold no priced token. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. An aggregation module wants one of two: this module or 0x4042f8e0, with the same validators and the same threshold, so three keys are enough for the route named above. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Three independent owners would each have to act: 0x12481632, 0xa7eccdb9, 0x2ee05a65. Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xc44760cb390d802df4a65f35a2a8c21d09c1982f: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
