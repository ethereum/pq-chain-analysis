---
id: staticmessageidmultisigism-17972f08-signer-quorum
format: 2
title: "Hyperlane module for chain 88888888 trusts three of four ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x17972f088ad3e10c3e15e4960f8547230362c57e"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x17972f088ad3e10c3e15e4960f8547230362c57e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 17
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
  call: "0x17972f088ad3e10c3e15e4960f8547230362c57e"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x2f3bc8d740dbfc310d78124db8476040f9cd7357", "0x2cc539a1383128ab0e2007d24543445a665b1947", "0xb45dea8d034afd3a9753732cae9efe15b7f97fd0", "0xcc315d2c581315d5961bdafd1944b3b4c7dbac57"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x17972f088ad3e10c3e15e4960f8547230362c57e"
  has: "0000000000000000000000002f3bc8d740dbfc310d78124db8476040f9cd73570000000000000000000000002cc539a1383128ab0e2007d24543445a665b1947000000000000000000000000b45dea8d034afd3a9753732cae9efe15b7f97fd0000000000000000000000000cc315d2c581315d5961bdafd1944b3b4c7dbac57"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x17972f088ad3e10c3e15e4960f8547230362c57e"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x17972f088ad3e10c3e15e4960f8547230362c57e"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xd05909852ae07118857f9d071781671d12c0f36c"
  data: "0xde523cf3"
  is: "0x00000000000000000000000017972f088ad3e10c3e15e4960f8547230362c57e"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "holds-d05909-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd05909852ae07118857f9d071781671d12c0f36c"]
  is: "11452120"
  says: "the route 0xd0590985 holds 11.4521 USDC"
  for:
  - what
  - evidence-2
- id: "holds-9d259a-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9d259aa1ec7324c7433b89d2935b08c30f3154cb"]
  is: "3539251761562652"
  says: "the route 0x9d259aa1 holds 0.0035 ETH"
  for:
  - what
- id: "can-change"
  call: "0xd05909852ae07118857f9d071781671d12c0f36c"
  fn: "owner()(address)"
  is: "0xdec7a9906d143288cd412c0e627ba3b9a91fc8a1"
  says: "the owner of the route, a contract"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x9d259aa1ec7324c7433b89d2935b08c30f3154cb"
  data: "0x0e72cc0600000000000000000000000017972f088ad3e10c3e15e4960f8547230362c57e"
  from: "0xdec7a9906d143288cd412c0e627ba3b9a91fc8a1"
  is: "0x"
  says: "the owner of the route 0x9d259aa1 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x9d259aa1ec7324c7433b89d2935b08c30f3154cb"
  data: "0x0e72cc0600000000000000000000000017972f088ad3e10c3e15e4960f8547230362c57e"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xd05909852ae07118857f9d071781671d12c0f36c"
  data: "0x0e72cc0600000000000000000000000017972f088ad3e10c3e15e4960f8547230362c57e"
  from: "0xdec7a9906d143288cd412c0e627ba3b9a91fc8a1"
  is: "0x"
  says: "the owner of the route 0xd0590985 names another module in one call"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 3 of 4 validators fixed in code; the largest route holds 11.45 USDC; one owner names another module on both routes, and another account is refused."
  claims: "d69548d566ff082b799d1cd3a5e132a1b9f323211bb174021639322f6d435a25"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xdec7a990, controls (setInterchainSecurityModule on 0x9d259aa1 and 0xd0590985)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "2a4cc0e00c6b52d8c63983cb7de04180d321b3e0dec79e2032d962fc76228273"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 88888888 is genuine: three of its four validators must have signed it with ECDSA. Two contracts trust it, and they hold about $17. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x17972f088ad3e10c3e15e4960f8547230362c57e#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xd05909852ae07118857f9d071781671d12c0f36c) holds 11.45 USDC and accepts messages from chain 88888888 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xd0590985 11.45 USDC; 0x9d259aa1 0.0035 ETH). No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is three. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xdec7a990, controls (setInterchainSecurityModule on 0x9d259aa1 and 0xd0590985). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x17972f088ad3e10c3e15e4960f8547230362c57e: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
