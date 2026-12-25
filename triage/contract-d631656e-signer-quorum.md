---
id: contract-d631656e-signer-quorum
format: 2
title: "Hyperlane module for Polygon and chain 7337 trusts two ECDSA validator keys"
status: candidate
severity: LOW
justification: "Two forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd631656ee8aa6876d53de929b4522109662aa8f1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd631656ee8aa6876d53de929b4522109662aa8f1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 239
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
  call: "0xd631656ee8aa6876d53de929b4522109662aa8f1"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x2d7ad75654abed2cbdf7b887f72ad1277c54abc7", "0x7f505c5e602d52b54bc45a71a443752d40b70329", "0xbb4b520688e978f4b74c080db2b9c87c41eb3ef2"], 2]
  says: "validatorsAndThreshold returns the fixed validators and threshold"
  for:
  - evidence-1
  - what
- id: "tail"
  bytecode: "0xd631656ee8aa6876d53de929b4522109662aa8f1"
  has: "0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000002d7ad75654abed2cbdf7b887f72ad1277c54abc70000000000000000000000007f505c5e602d52b54bc45a71a443752d40b70329000000000000000000000000bb4b520688e978f4b74c080db2b9c87c41eb3ef200000000000000000000000000000000000000000000000000000000000000c0"
  says: "the clone tail encodes the validators and threshold"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x6c636c05c19c4b74d445480d3086659e00925f40"
  has: "6020604051602081039080840390855afa15"
  says: "the implementation calls ecrecover"
  for:
  - evidence-1
  - what
- id: "noowner"
  selector: "0x6c636c05c19c4b74d445480d3086659e00925f40"
  fn: "owner()"
  absent: true
  says: "the implementation has no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9"
  data: "0xde523cf3"
  is: "0x00000000000000000000000005d53dd9ac8ca38487c06ecac818ae6f6bd73278"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x05d53dd9ac8ca38487c06ecac818ae6f6bd73278"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001ca901010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000054db829cb6ef7e996fd67ad5fdd2ac28add069b900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d631656ee8aa6876d53de929b4522109662aa8f1"
  says: "for a message from chain 7337, 0x05d53dd9 hands the check to 0xd631656e"
  for:
  - evidence-2
- id: "holds-54db82-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9"]
  is: "174580000"
  says: "the route 0x54db829c holds 174.5800 USDT"
  for:
  - what
  - evidence-2
- id: "holds-b00336-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb0033665fc09ac63b3d1e8ddea809a6bd2dfaf97"]
  is: "64820298"
  says: "the route 0xb0033665 holds 64.8203 USDC"
  for:
  - what
- id: "can-change"
  call: "0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9"
  fn: "owner()(address)"
  is: "0xd91389a4f36e9476bf696b0aa5c8bbef550598b0"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: setter-owner
  call: '0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9'
  data: '0x0e72cc06000000000000000000000000d631656ee8aa6876d53de929b4522109662aa8f1'
  from: '0xd91389a4f36e9476bf696b0aa5c8bbef550598b0'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9'
  data: '0x0e72cc06000000000000000000000000d631656ee8aa6876d53de929b4522109662aa8f1'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: owner-code
  code: '0xd91389a4f36e9476bf696b0aa5c8bbef550598b0'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0xd91389a4f36e9476bf696b0aa5c8bbef550598b0'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0x165f5849afe4336390e204ec0b4965cfa62e8658'
  file: contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 96
  - 109
- id: route-router
  source: '0x165f5849afe4336390e204ec0b4965cfa62e8658'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x165f5849afe4336390e204ec0b4965cfa62e8658'
  file: contracts/token/HypERC20Collateral.sol
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 100
- id: mailbox-process
  source: '0x7b2da89916736d4cf2f9aa1edd3fef0afa4af7b6'
  file: contracts/Mailbox.sol
  line: 236
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-05d53dd9
  call: '0x05d53dd9ac8ca38487c06ecac818ae6f6bd73278'
  fn: owner()(address)
  is: '0xd91389a4f36e9476bf696b0aa5c8bbef550598b0'
  says: the routing module 0x05d53dd9 on the route's path is owned by 0xd91389a4
  for:
  - notes
- id: setter-05d53dd9-owner
  call: '0x05d53dd9ac8ca38487c06ecac818ae6f6bd73278'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001ca9000000000000000000000000d631656ee8aa6876d53de929b4522109662aa8f1'
  from: '0xd91389a4f36e9476bf696b0aa5c8bbef550598b0'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-05d53dd9-other
  call: '0x05d53dd9ac8ca38487c06ecac818ae6f6bd73278'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001ca9000000000000000000000000d631656ee8aa6876d53de929b4522109662aa8f1'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-d631656e-fixed-signer
---

## What happens

This Hyperlane module decides whether messages from Polygon and chain 7337 are genuine: two of its three validators must have signed each with ECDSA. Six contracts trust it, and they hold about $239. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xd631656ee8aa6876d53de929b4522109662aa8f1#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9) holds 174.58 USDT and accepts messages from chain 7337 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 6 of them reach this module, 5 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x54db829c 174.58 USDT; 0xb0033665 64.82 USDC). 1 of them mints a token on a message, which no price here counts: GSF. No second module can pass the same messages, so the threshold that counts for the route is two. The route can be switched to another module with one setter call by the route's owner 0xd91389a4f36e9476bf696b0aa5c8bbef550598b0 (also owner of the routing module 0x05d53dd9ac8ca38487c06ecac818ae6f6bd73278).

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- meta-proxy: the runtime pushes the implementation address in its code and delegatecalls it; the validators and threshold stand in its own code, so it is not upgradeable
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xd631656ee8aa6876d53de929b4522109662aa8f1: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rating left open: the owner count is being finalized.

### Questions

- Rating open: the fewest owners who can switch all routes is being counted; the final list is pending.
