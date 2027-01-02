---
id: hyperc20-058d411a-hyperlane-mint
format: 2
title: "RIZ's Hyperlane route is shut, though forged signatures would satisfy it"
status: confirmed
severity: LOW
justification: "No security module answers for its only route, so every message fails; its owner, one key, can set one."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  name: "HypERC20"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c#code
  proxy_of: "0xe22815b0ca9f5fc763959312e2e31c0eb8c41ba1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x67070034a58e7f098614e2aba9cee3cde75b6127"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep the route shut, or set a module that checks post-quantum signatures before it reopens."
evidence_level: onchain
checks:
- id: "mint"
  source: "0xe22815b0ca9f5fc763959312e2e31c0eb8c41ba1"
  file: "contracts/token/HypERC20.sol"
  line: 76
  has: "_mint(_recipient, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what]
- id: "router"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  fn: "routers(uint32)(bytes32)"
  args: [753]
  is: "0x000000000000000000000000780faaaa430b79a14c3f88b11abc01acfbd8de1a"
  says: "its only router is on domain 753"
  for: [what, notes]
- id: "ism"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  fn: "interchainSecurityModule()(address)"
  is: "0x1e43fdb8e484e7bf6bb0402577ccf3f7d9def240"
  says: "its security module, a routing module"
  for: [what, evidence-1]
- id: "route"
  call: "0x1e43fdb8e484e7bf6bb0402577ccf3f7d9def240"
  fn: "module(uint32)(address)"
  args: [753]
  is: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for domain 753 it uses Hyperlane's default module"
  for: [what, evidence-1, notes]
- id: "route-modules"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x123039db6c480f8383e2c6bc6e164233aac94f88", "0x5777ee08c03e71a7381166d263bd67319a323adf"], 2]
  says: "which needs all 2 of its modules"
  for: [notes]
- id: "no-route"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0xfbc69aab00000000000000000000000000000000000000000000000000000000000002f1"
  reverts_with: "0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c4e6f2049534d20666f756e6420666f72206f726967696e3a2037353300000000"
  says: "one of them has no module for domain 753, so every message from there fails"
  for: [what, evidence-1, justification, notes]
- id: "owner"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  fn: "owner()(address)"
  is: "0x28119d556e53afe9d2aacd58201e84a55099133e"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0x28119d556e53afe9d2aacd58201e84a55099133e"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x28119d556e53afe9d2aacd58201e84a55099133e"
  min: 17
  says: "transactions it has sent"
  for: [notes]
- id: "ism-owner"
  call: "0x1e43fdb8e484e7bf6bb0402577ccf3f7d9def240"
  fn: "owner()(address)"
  is: "0x28119d556e53afe9d2aacd58201e84a55099133e"
  says: "the same key owns the routing module"
  for: [justification, notes]
- id: "set-ism"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  data: "0x0e72cc060000000000000000000000001e43fdb8e484e7bf6bb0402577ccf3f7d9def240"
  from: "0x28119d556e53afe9d2aacd58201e84a55099133e"
  is: "0x"
  says: "the owner can set another module"
  for: [what, evidence-2, justification, action, notes]
- id: "set-ism-other"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  data: "0x0e72cc060000000000000000000000001e43fdb8e484e7bf6bb0402577ccf3f7d9def240"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "default-owner"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the default routing module's owner, who could add the domain"
  for: [notes]
- id: "only-domain"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  fn: "domains()(uint32[])"
  is: [753]
  says: "domain 753 is the only one with a router"
  for: [what, notes]
- id: "router-mailbox"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  fn: "mailbox()(address)"
  is: "0xc005dc82818d67af737725bd4bf75435d065d239"
  says: "the router takes messages from Hyperlane's Ethereum mailbox"
  for: [notes]
- id: "mailbox-default"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "defaultIsm()(address)"
  is: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the module it returns for domain 753 is the mailbox's default"
  for: [what, evidence-1, notes]
- id: "fallback"
  bytecode: "0x1e43fdb8e484e7bf6bb0402577ccf3f7d9def240"
  has: "636e5f516e"
  says: "the routing module's code calls defaultIsm(), its fallback for a domain it has no module for"
  for: [notes]
- id: "mailbox-owner"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the same Safe owns the mailbox, which sets the default module"
  for: [notes]
- id: "hyperlane-safe"
  call: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "that Safe needs 6 signatures"
  for: [notes]
- id: "default-static"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  fn: "owner()(address)"
  reverts: true
  says: "the default aggregation module has no owner to change it"
  for: [notes]
- id: "set-route"
  call: "0x1e43fdb8e484e7bf6bb0402577ccf3f7d9def240"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000002f10000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  from: "0x28119d556e53afe9d2aacd58201e84a55099133e"
  is: "0x"
  says: "the owner key can set a module for domain 753 in the routing module"
  for: [justification, action, notes]
- id: "set-route-other"
  call: "0x1e43fdb8e484e7bf6bb0402577ccf3f7d9def240"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000002f10000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "enroll"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  data: "0xb49c53a70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000780faaaa430b79a14c3f88b11abc01acfbd8de1a"
  from: "0x28119d556e53afe9d2aacd58201e84a55099133e"
  is: "0x"
  says: "the owner key can enroll a router on another domain"
  for: [notes]
- id: "proxy-admin-owner"
  call: "0x67070034a58e7f098614e2aba9cee3cde75b6127"
  fn: "owner()(address)"
  is: "0x28119d556e53afe9d2aacd58201e84a55099133e"
  says: "the same key owns the proxy admin, which can upgrade the router"
  for: [admin, notes]
- id: "sender-rule"
  source: "0xe22815b0ca9f5fc763959312e2e31c0eb8c41ba1"
  file: "contracts/client/Router.sol"
  line: 102
  has: "require(_router == _sender, \"Enrolled router does not match sender\");"
  says: "a message counts only from the router enrolled for its origin"
  for: [notes]
- id: "set-default"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "Hyperlane's Safe can set the mailbox's default module"
  for: [notes]
- id: "set-default-other"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "set-default-route"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000002f10000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "and can add domain 753 to the default routing module"
  for: [notes]
- id: "supply"
  call: "0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c"
  fn: "totalSupply()(uint256)"
  is: 10000000000000
  says: "the supply here is 100,000 RIZ"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d4e9-bd8b-758e-bc79-b3928651401d, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-route reverts \"No ISM found for origin: 753\" on the only domain (only-domain), so the mint is dormant; set-ism, set-route and enroll pass from the owner, a plain key (owner-key)"
  claims: "4b72f9b3c4ef9cd7f7dd30b48d5f10096fd99e9ba74411f6cc19019b6949ff7e"
related: []
---

## What happens

This Hyperlane router mints RIZ on messages from domain 753, its only route. Its module sends them to Hyperlane's default module, which has no module for that domain, so every message fails. Its owner, one plain key, can set another module, so one forged key, the owner's, would reopen the mint.

## Evidence

- [Its module](https://etherscan.io/address/0x1e43fdb8e484e7bf6bb0402577ccf3f7d9def240#readContract) uses [the default one](https://etherscan.io/address/0x9890de74337228ffbef0a4d512ea1e77d8e97d61#readContract) for domain 753, and [its routing part](https://etherscan.io/address/0x5777ee08c03e71a7381166d263bd67319a323adf#readContract) has no module there.
- [The router](https://etherscan.io/address/0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c#readContract) is owned by a plain key, which can set another module.

## Reviewer notes

### Mechanism

Hyperlane's Mailbox 0xc005dc82 delivers a message once the recipient's module verifies it; the router then accepts it only from the router enrolled for its origin (Router.sol line 102), and 753 is its only domain. RIZ's module 0x1e43fdb8 (unverified code, a routing module) has no module of its own for 753 and falls back to the mailbox's default, the aggregation 0x9890de74, which needs both of its modules; the routing one, 0x5777ee08, reverts "No ISM found for origin: 753". So no message can be delivered, and the mint at HypERC20.sol line 76 cannot run. No other guard sits on the path: no cap, pause or rate limit.

Every guard that could reopen it, and who can call it:
- the router's module (setInterchainSecurityModule), its routers (enrollRemoteRouter), and the routing module's entry for 753 (set): the owner, the plain key 0x28119d55 (17 transactions), which owns both;
- the router's code: the proxy admin 0x67070034, owned by the same key;
- the mailbox's default module (setDefaultIsm) and the default routing module's domains: Hyperlane's Safe 0x562dfaac (6 signatures), which owns both. That is shared infrastructure outside RIZ's team;
- the default aggregation has no owner.
Any of these would route the domain to validators who sign with ECDSA, so one forged key, the owner's, is the fewest that reopens the mint.

Rating: LOW by the closed-path rule (#5908) and the census's ruling of 01-01 on #7194: the path is dormant, and one known operator can reopen it.

### Checks

- eth_getCode at block 26,740,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xe22815b0ca9f5fc763959312e2e31c0eb8c41ba1
- EIP-1967 admin slot at block 26,740,000: 0x67070034a58e7f098614e2aba9cee3cde75b6127
- Sourcify for 0x058d411ab9911f90c74f471bdc9d2bb4cf9b309c: verified, name TransparentUpgradeableProxy
- Sourcify for 0xe22815b0ca9f5fc763959312e2e31c0eb8c41ba1: verified, name HypERC20
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the router itself holds.
- Read through the proxy at block 26,740,000: domains(), mailbox(), owner(), and the owner-only setters as calls from the owner (pass) and from another address (refused).
- `whose` stays empty, as AGENTS.md allows at $0.
- Not read: the token on domain 753, and which validators a reopened route would use.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed as a dormant route for #6611: no module answers for its only domain, and its owner can set one (#5908).
- 2027-01-02: confirmed LOW by skylenet for #7471: every guard read at the block, the mailbox's default and its Safe added as a second way to reopen it; the front now gives the fewest forged keys, one, under the census's ruling of 01-02 on #7194.
