---
id: staticmerklerootmultisigism-913875a1-signer-quorum
format: 2
title: "Hyperlane module for BOB trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have two owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x913875a156e1e0b98f450b075dd90fb898fee77c"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x913875a156e1e0b98f450b075dd90fb898fee77c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 4
  whose: users
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x913875a156e1e0b98f450b075dd90fb898fee77c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x53d2738453c222e49c556d937bcef3f80f1c2eec", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xb574b2b5822a8cb9ca071e7d43865694f23b0bde", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x913875a156e1e0b98f450b075dd90fb898fee77c"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000053d2738453c222e49c556d937bcef3f80f1c2eec000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000b574b2b5822a8cb9ca071e7d43865694f23b0bde000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0x913875a156e1e0b98f450b075dd90fb898fee77c"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x913875a156e1e0b98f450b075dd90fb898fee77c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e7c6e7b505de5a28730bd49ef8176af315246160"
  says: "for a message from BOB, 0x5777ee08 hands the check to 0xe7c6e7b5"
  for:
  - evidence-2
- id: "step-3"
  call: "0xe7c6e7b505de5a28730bd49ef8176af315246160"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000023c712f82ea520b5461c2f8244107704b6b25c23000000000000000000000000913875a156e1e0b98f450b075dd90fb898fee77c"
  says: "0xe7c6e7b5 wants one of its two modules, 0x913875a1 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-7dac48-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7dac480d20f322d2ef108a59a465ccb5749371c4"]
  is: "2790000000000000"
  says: "the route 0x7dac480d holds 0.0028 ETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - notes
- id: "twin"
  call: "0x23c712f82ea520b5461c2f8244107704b6b25c23"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000053d2738453c222e49c556d937bcef3f80f1c2eec000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000b574b2b5822a8cb9ca071e7d43865694f23b0bde000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0x0e72cc06000000000000000000000000913875a156e1e0b98f450b075dd90fb898fee77c"
  from: "0xe584b655a6d3d818998670f73c9c0702b66498e2"
  is: "0x"
  says: "the owner of the route 0x7dac480d names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0x0e72cc06000000000000000000000000913875a156e1e0b98f450b075dd90fb898fee77c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xfd5cb210313f186fa40ebc1b3c0571443a917573"
  data: "0x0e72cc06000000000000000000000000913875a156e1e0b98f450b075dd90fb898fee77c"
  from: "0x8fe3a2a5ae6baa201c26fc7830eb713f33d6b313"
  is: "0x"
  says: "the owner of the route 0xfd5cb210 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000000000000000000000000000fd5cb210313f186fa40ebc1b3c0571443a9175730000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000e584b655a6d3d818998670f73c9c0702b66498e20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000008fe3a2a5ae6baa201c26fc7830eb713f33d6b313"
  says: "who controls one route of each owner: 2 reads, no two owners the same"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae57-fad2-72d3-88bd-3e7743a35c35, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 3 of 5 validators fixed in code; the largest route holds 0.0028 ETH; two owners each switch their routes by a setter; the relay pools release nothing."
  claims: "9b1d4298deb7421a562d69ad295bda8428ff0402013aaf9dc9899ab64beff44e"
related: []
---

## What happens

This Hyperlane module decides whether a message from BOB is genuine: three of its five validators must have signed it with ECDSA. Five contracts trust it, and they hold about $4. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x913875a156e1e0b98f450b075dd90fb898fee77c#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x7dac480d20f322d2ef108a59a465ccb5749371c4) holds 0.0028 ETH and accepts messages from BOB through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0x23c712f82ea520b5461c2f8244107704b6b25c23) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 5 of them reach this module. Value basis escrow: what those routes hold in ETH and priced tokens (0x7dac480d 0.0028 ETH). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. Don't add this value to others: the same routes already stand behind contract-eb2a48dd-hyperlane-multisig-ism-validators. The card of 0x23c712f8 counts the same routes. 5 of them mint a token on a message, which no price here counts: hMERK, WETH-REL, hMERK, relayWETH, HyperlaneRun. An aggregation module wants one of two: this module or 0x23c712f8, with the same validators and the same threshold, so three validator keys are enough for the largest route. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Two independent owners would each have to act: 0xe584b655 (2 routes), 0x8fe3a2a5. The relay pools 0x19426e12 and 0x57b68c4e can't change the check either; depositors can withdraw, and it releases nothing. Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x913875a156e1e0b98f450b075dd90fb898fee77c: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
