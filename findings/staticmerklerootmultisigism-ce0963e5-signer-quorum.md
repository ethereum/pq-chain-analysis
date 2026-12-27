---
id: staticmerklerootmultisigism-ce0963e5-signer-quorum
format: 2
title: "Hyperlane module for chain 626 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xce0963e5759b37750e6b0af5dfce6384b73e1d01"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce0963e5759b37750e6b0af5dfce6384b73e1d01#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 54364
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
  call: "0xce0963e5759b37750e6b0af5dfce6384b73e1d01"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xda74df375633e752175e9b84d2745fd507090ac7", "0x99c1e5f0a1cf9561491f74773fab484d1ffe9bc3", "0xc32b401467d030cb9fd37f16b1a1a111fc28e7d3"], 2]
  says: "validatorsAndThreshold returns the fixed validators and threshold"
  for:
  - evidence-1
  - what
- id: "tail"
  bytecode: "0xce0963e5759b37750e6b0af5dfce6384b73e1d01"
  has: "000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000da74df375633e752175e9b84d2745fd507090ac700000000000000000000000099c1e5f0a1cf9561491f74773fab484d1ffe9bc3000000000000000000000000c32b401467d030cb9fd37f16b1a1a111fc28e7d300000000000000000000000000000000000000000000000000000000000000c0"
  says: "the clone tail encodes the validators and threshold"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02"
  has: "6020604051602081039080840390855afa15"
  says: "the implementation calls ecrecover"
  for:
  - evidence-1
  - what
- id: "noowner"
  selector: "0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02"
  fn: "owner()"
  absent: true
  says: "the implementation has no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0x81c2813aa88f66bca1e55838045aaceb72febfc1"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x82a729a4c7b2aebddbfccf533e7b75c61c45c23c"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000082ee09ac5616fd7d53bec4daf99f1c4f1b104df4"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x82ee09ac5616fd7d53bec4daf99f1c4f1b104df4"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000027201010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000081c2813aa88f66bca1e55838045aaceb72febfc100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dec953fdf8890aedb5c549df472a1231babce8ac000000000000000000000000ce0963e5759b37750e6b0af5dfce6384b73e1d01"
  says: "0x82ee09ac wants two of its two modules, 0xce0963e5 among them"
  for:
  - evidence-2
- id: "holds-81c281-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x81c2813aa88f66bca1e55838045aaceb72febfc1"]
  is: "52238309536"
  says: "the route 0x81c2813a holds 52,238.3095 USDC"
  for:
  - what
  - evidence-2
- id: "holds-bddb58-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbddb58bf21b12d70eed91b939ae061572010b11d"]
  is: "1366270827520424438"
  says: "the route 0xbddb58bf holds 1.3663 ETH"
  for:
  - what
- id: "holds-9cfdb1-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9cfdb123ce10cfbe276393d4b666aebbe766ad8f"]
  is: "4500300"
  says: "the route 0x9cfdb123 holds 4.5003 USDT"
  for:
  - what
- id: "can-change"
  call: "0x82a729a4c7b2aebddbfccf533e7b75c61c45c23c"
  fn: "owner()(address)"
  is: "0xa3e3d28b681142ab28c1fbf3419387f53d26af3e"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x82a729a4c7b2aebddbfccf533e7b75c61c45c23c"
  data: "0xf794687a000000000000000000000000ce0963e5759b37750e6b0af5dfce6384b73e1d01"
  from: "0xa3e3d28b681142ab28c1fbf3419387f53d26af3e"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x82a729a4c7b2aebddbfccf533e7b75c61c45c23c"
  data: "0xf794687a000000000000000000000000ce0963e5759b37750e6b0af5dfce6384b73e1d01"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: owner-code
  code: '0xa3e3d28b681142ab28c1fbf3419387f53d26af3e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0xa3e3d28b681142ab28c1fbf3419387f53d26af3e'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0xb0d6eed90f8e497b867f557c44a49c8c81fa0a5d'
  file: '@hyperlane-xyz/core/contracts/client/Router.sol'
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 96
  - 109
- id: route-router
  source: '0xb0d6eed90f8e497b867f557c44a49c8c81fa0a5d'
  file: '@hyperlane-xyz/core/contracts/client/Router.sol'
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0xb0d6eed90f8e497b867f557c44a49c8c81fa0a5d'
  file: contracts/HypERC20Collateral.sol
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 52
- id: mailbox-process
  source: '0x935aa587ff3fa7c507c63e52ff814157eeee6088'
  file: contracts/Mailbox.sol
  line: 228
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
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
  claims: "bc678d4b47a625ccbd6bc296ad7d465239c75a57a56c309fda534bbb8d4b5f7c"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xa3e3d28b, controls (setDefaultIsm on the Mailbox)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "d2e8dc1283508805ac66cc9418a7d27a7f385e8c44b806caec37cfcd8c8448fe"
related:
- contract-ce0963e5-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 626 is genuine: two of its three validators must have signed it with ECDSA. 17 contracts trust it, and they hold about $54,400. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xce0963e5759b37750e6b0af5dfce6384b73e1d01#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x81c2813aa88f66bca1e55838045aaceb72febfc1) holds 52,238.31 USDC and accepts messages from chain 626 through this module, the Mailbox's default for that chain.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 17 of them reach this module. Value basis escrow: what those routes hold in ETH and priced tokens (0x81c2813a 52,238.31 USDC; 0xbddb58bf 1.3663 ETH; 0x9cfdb123 4.50 USDT). 9 of them mint a token on a message, which no price here counts: kb-KDA, kb-ZUSD, kb-KTO, kb-AZUKI, kb-KDL, kb-CWC and others. No second module can pass the same messages, so the threshold that counts for the route is two. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xa3e3d28b, controls (setDefaultIsm on the Mailbox). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xce0963e5759b37750e6b0af5dfce6384b73e1d01: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
