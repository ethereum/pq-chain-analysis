---
id: contract-c9ecf5cd-signer-quorum
format: 2
title: "Hyperlane module for chain 777178 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 109807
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
  call: "0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x534b282f945db7cc203e25f5237ed768f533daa8"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  has: "000000000000000000000000534b282f945db7cc203e25f5237ed768f533daa8"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x36b25e1fe5e517bf126e677098b02ac23dd82c99"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  has: "7336b25e1fe5e517bf126e677098b02ac23dd82c99"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x6d785ea3102d40a4e094c93c8bb2fe31e292e1b2"
  data: "0xde523cf3"
  is: "0x000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  says: "the route names a module itself, and it is the Mailbox's default one"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0xa9abc828378c9decd6268e6ddf298914ecba59cb"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "holds-6d785e-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6d785ea3102d40a4e094c93c8bb2fe31e292e1b2"]
  is: "84004222919"
  says: "the route 0x6d785ea3 holds 84,004.2229 USDT"
  for:
  - what
  - evidence-2
- id: "holds-09ac38-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x09ac387ae044f45eeb5d615f7c64dfb40f68c29c"]
  is: "25905017566"
  says: "the route 0x09ac387a holds 25,905.0176 USDC"
  for:
  - what
- id: "holds-39ef06-xaut"
  call: "0x68749665ff8d2d112fa859aa293f07a622782f38"
  fn: "balanceOf(address)(uint256)"
  args: ["0x39ef06c9b393de3f8df096b0ecce345677eed973"]
  is: "1509"
  says: "the route 0x39ef06c9 holds 0.0015 XAUt"
  for:
  - what
- id: "can-change"
  call: "0xa9abc828378c9decd6268e6ddf298914ecba59cb"
  fn: "owner()(address)"
  is: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x09ac387ae044f45eeb5d615f7c64dfb40f68c29c"
  data: "0x0e72cc06000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  is: "0x"
  says: "the owner of the route 0x09ac387a names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x09ac387ae044f45eeb5d615f7c64dfb40f68c29c"
  data: "0x0e72cc06000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x31fed334120a62e2d557fee0c35e92f0b52a78d4"
  data: "0x0e72cc06000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  is: "0x"
  says: "the owner of the route 0x31fed334 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0x39510fd11b2d9926f94204f35c665d2146e03d03"
  data: "0x0e72cc06000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  is: "0x"
  says: "the owner of the route 0x39510fd1 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-4"
  call: "0x39ef06c9b393de3f8df096b0ecce345677eed973"
  data: "0x0e72cc06000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  is: "0x"
  says: "the owner of the route 0x39ef06c9 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-5"
  call: "0x6d785ea3102d40a4e094c93c8bb2fe31e292e1b2"
  data: "0x0e72cc06000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  is: "0x"
  says: "the owner of the route 0x6d785ea3 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-6"
  call: "0x80a3560476e4ff6c7be334f7d2119591d7d55230"
  data: "0x0e72cc06000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  is: "0x"
  says: "the owner of the route 0x80a35604 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-7"
  call: "0x965b6c33625bc74b838dbd41630e30402bd790a2"
  data: "0x0e72cc06000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  is: "0x"
  says: "the owner of the route 0x965b6c33 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-8"
  call: "0xa9abc828378c9decd6268e6ddf298914ecba59cb"
  data: "0xf794687a000000000000000000000000c9ecf5cd64f77205e7af54e44ee62b82b2037db6"
  from: "0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the route holds 84,004.22 USDT; one owner sets the Mailbox default and each of its 7 routes' module, and another account is refused."
  claims: "466abea4c916daf998fe7d4af0a298a8165f828828436135bb1356c883def7ff"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xdbb26619, controls (setDefaultIsm on the Mailbox and setInterchainSecurityModule on its 7 routes)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "03c3675999869892364f5560e277c118fafb368e933f08097bc678bf39dd7c85"
related:
- contract-c9ecf5cd-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from chain 777178 is genuine: its one validator must have signed it with ECDSA. Eleven contracts trust it, and they hold about $110,000. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6#code) names its one validator in its own code, so nothing can change it.
- [The largest route](https://etherscan.io/address/0x6d785ea3102d40a4e094c93c8bb2fe31e292e1b2) holds 84,004.22 USDT and accepts messages from chain 777178 through this module, which it names itself and which is the Mailbox's default.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 11 of them reach this module, 7 by naming a module themselves. Value basis escrow: what those routes hold in ETH and priced tokens (0x6d785ea3 84,004.22 USDT; 0x09ac387a 25,905.02 USDC; 0x39ef06c9 0.0015 XAUt). 4 of them hold a token with no price here: 5.65 USAT, 7,144,061.04 MAKA, 6,007.11 RALLY, 43,720,143.30 MAKA. No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is one. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xdbb26619, controls (setDefaultIsm on the Mailbox and setInterchainSecurityModule on its 7 routes). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
