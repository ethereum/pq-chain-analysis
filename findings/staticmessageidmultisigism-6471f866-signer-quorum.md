---
id: staticmessageidmultisigism-6471f866-signer-quorum
format: 2
title: "Hyperlane module for chain 7771777 trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2
  whose: users
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x1c0b14cba165a6ee6fcdd7cc5eb77e7fd75b49a8", "0x46a9781108593c95b289dc3e1cd4f13ac93c4089", "0x5957a112fd0c75077a3028c6f8c97da4717dd756", "0x8ccf761bfcfa583f7cee2ada990de3a953d1f37a", "0xb9d04a459072170beb13e7b5fcbcfcd3c097bcda"], 3]
  says: "the clone's fixed set is 5 validators with a threshold of 3"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers threshold ECDSA signatures and matches them to validators in order"
  for:
  - evidence-1
  - what
- id: "noowner"
  call: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  fn: "owner()(address)"
  reverts: true
  says: "the clone has no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0x9a8f7e1329f021b84211d31f0ec1bcd1d50799f3"
  data: "0xde523cf3"
  is: "0x0000000000000000000000007436ca3c3b95d57cee12a9bed1d1a122678648e6"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x7436ca3c3b95d57cee12a9bed1d1a122678648e6"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001007696810101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009a8f7e1329f021b84211d31f0ec1bcd1d50799f300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062be4e7780b83add1ec832610a16253e8472fc10000000000000000000000006471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  says: "0x7436ca3c wants one of its two modules, 0x6471f866 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-9a8f7e"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9a8f7e1329f021b84211d31f0ec1bcd1d50799f3"]
  is: "1000000"
  says: "the route 0x9a8f7e13 holds 1 USDT"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x9a8f7e1329f021b84211d31f0ec1bcd1d50799f3"
  fn: "owner()(address)"
  is: "0x400e7d720785d2d18c32e65db7133708d2e650a1"
  says: "the owner of the route, a Safe that needs two signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x062be4e7780b83add1ec832610a16253e8472fc1"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000001c0b14cba165a6ee6fcdd7cc5eb77e7fd75b49a800000000000000000000000046a9781108593c95b289dc3e1cd4f13ac93c40890000000000000000000000005957a112fd0c75077a3028c6f8c97da4717dd7560000000000000000000000008ccf761bfcfa583f7cee2ada990de3a953d1f37a000000000000000000000000b9d04a459072170beb13e7b5fcbcfcd3c097bcda"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x2a1a585ee56afab42ca3b92ed136657638949afe"
  data: "0x0e72cc060000000000000000000000006471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  from: "0x400e7d720785d2d18c32e65db7133708d2e650a1"
  is: "0x"
  says: "the owner of the route 0x2a1a585e names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x2a1a585ee56afab42ca3b92ed136657638949afe"
  data: "0x0e72cc060000000000000000000000006471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x9a8f7e1329f021b84211d31f0ec1bcd1d50799f3"
  data: "0x0e72cc060000000000000000000000006471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  from: "0x400e7d720785d2d18c32e65db7133708d2e650a1"
  is: "0x"
  says: "the owner of the route 0x9a8f7e13 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0x9a8f7e1329f021b84211d31f0ec1bcd1d50799f3'
  data: '0x0e72cc060000000000000000000000006471f866fdbfbaf0ea8260e167bc07b0afc388e0'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x400e7d720785d2d18c32e65db7133708d2e650a1'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x400e7d720785d2d18c32e65db7133708d2e650a1'
  fn: VERSION()(string)
  is: 1.5.0
  says: the owner is a Safe 1.5.0
  for:
  - notes
- id: route-handle
  source: '0x9bae77c382cf3ea13c57905e5c84609a3dc68233'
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
  source: '0x9bae77c382cf3ea13c57905e5c84609a3dc68233'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x9bae77c382cf3ea13c57905e5c84609a3dc68233'
  file: contracts/token/libs/TokenCollateral.sol
  has: token.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 60
- id: set-in-code
  bytecode: '0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0'
  has: 0000000000000000000000001c0b14cba165a6ee6fcdd7cc5eb77e7fd75b49a800000000000000000000000046a9781108593c95b289dc3e1cd4f13ac93c40890000000000000000000000005957a112fd0c75077a3028c6f8c97da4717dd7560000000000000000000000008ccf761bfcfa583f7cee2ada990de3a953d1f37a000000000000000000000000b9d04a459072170beb13e7b5fcbcfcd3c097bcda
  says: the validators stand in the module's own code, so nothing can change them
  for:
  - evidence-1
  - upgradeable
- id: route-ism-2
  call: '0x2a1a585ee56afab42ca3b92ed136657638949afe'
  data: '0xde523cf3'
  is: '0x0000000000000000000000007436ca3c3b95d57cee12a9bed1d1a122678648e6'
  says: the other route names the same module
  for:
  - evidence-2
  - what
- id: holds-2a1a58-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a1a585ee56afab42ca3b92ed136657638949afe'
  is: '1000000'
  says: the route 0x2a1a585e holds 1 USDC
  for:
  - what
  - evidence-2
- id: clone
  bytecode: '0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0'
  has: 5371942d3ed75b10d77f0f4184ddc85cc35a1420
  says: the code is a small proxy that pushes this one implementation address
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 5 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "564a76888ace2fb08c885368677a76869ff85cb8881da0603741902ae6e59da7"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x400e7d72, controls (setInterchainSecurityModule on 0x2a1a585e and 0x9a8f7e13)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "ff85e516b6b206f00450f3c9dec114271acf0de433c0094ef5b56bd691fe4451"
related:
- contract-6471f866-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 7771777 is genuine: three of its five validators must have signed it with ECDSA. Two contracts trust it, and they hold about $2. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x9a8f7e1329f021b84211d31f0ec1bcd1d50799f3) holds 1 USDT and accepts messages from chain 7771777 through this module.
- [A second module](https://etherscan.io/address/0x062be4e7780b83add1ec832610a16253e8472fc1) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. Value basis escrow. 2 of them hold a token with no price here: 1 USDC, 1 USDT. An aggregation module wants one of two: this module or 0x062be4e7, with the same validators and the same threshold, so three keys are enough for the largest route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x400e7d72, controls (setInterchainSecurityModule on 0x2a1a585e and 0x9a8f7e13). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
