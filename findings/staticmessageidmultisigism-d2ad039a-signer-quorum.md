---
id: staticmessageidmultisigism-d2ad039a-signer-quorum
format: 2
title: "Hyperlane module for chain 651940 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2ad039a051109b4725951fb38fb72e7188e695d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 110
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
  call: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x56f7ae17802e525a7a70d6ffac500bc2432b1d4a", "0xfbdd1cfa04267b573905a6bd781e17a9f67e75db", "0xf6673329896de18d8f1282eb494d246ebc389389"], 2]
  says: "the clone's fixed set is 3 validators with a threshold of 2"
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
  call: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  fn: "owner()(address)"
  reverts: true
  says: "the clone has no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0xc7aeae7064cd141d921666cc32e3fb29f0c050e5"
  data: "0xde523cf3"
  is: "0x000000000000000000000000164b72a9a4eef189e3786ffe2e4c5b9082aa066e"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x164b72a9a4eef189e3786ffe2e4c5b9082aa066e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010009f2a4010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c7aeae7064cd141d921666cc32e3fb29f0c050e500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d000000000000000000000000a4fd35efb064e4bdaed829b74c7ae5c0966f225d000000000000000000000000ea1096ccab2e1b34490a7d3c85bdc35f65d7e448"
  says: "0x164b72a9 wants three of its three modules, 0xd2ad039a among them"
  for:
  - evidence-2
- id: "holds-c7aeae-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc7aeae7064cd141d921666cc32e3fb29f0c050e5"]
  is: "110000000"
  says: "the route 0xc7aeae70 holds 110.0000 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xc7aeae7064cd141d921666cc32e3fb29f0c050e5"
  fn: "owner()(address)"
  is: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x7e08742e7f5883b07d3f0a74c2830ac703217942"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  is: "0x"
  says: "the owner of the route 0x7e08742e names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x7e08742e7f5883b07d3f0a74c2830ac703217942"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x991be91a590a38f2338f9ecc78f58d67a230ab5d"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  is: "0x"
  says: "the owner of the route 0x991be91a names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xba9046a9674f42f968092a332e54a7f7133c2cf5"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  is: "0x"
  says: "the owner of the route 0xba9046a9 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-4"
  call: "0xc7aeae7064cd141d921666cc32e3fb29f0c050e5"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  is: "0x"
  says: "the owner of the route 0xc7aeae70 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-5"
  call: "0xc9925b6db3920cb852a8770e324b42865315100b"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  is: "0x"
  says: "the owner of the route 0xc9925b6d names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-6"
  call: "0xd6f35597f1673e8947e6520cc0e3619332b6e7f9"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  is: "0x"
  says: "the owner of the route 0xd6f35597 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xc7aeae7064cd141d921666cc32e3fb29f0c050e5'
  data: '0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: owner-code
  code: '0xe4b9ff64fd185cfc90de32e767e73ae282830227'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
- id: owner-sent
  nonce: '0xe4b9ff64fd185cfc90de32e767e73ae282830227'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0x00b084df58a2f98466f1669f2edacd658ec9a842'
  file: hyperlane/node_modules/@hyperlane-xyz/core/contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 97
  - 110
- id: route-router
  source: '0x00b084df58a2f98466f1669f2edacd658ec9a842'
  file: hyperlane/node_modules/@hyperlane-xyz/core/contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x00b084df58a2f98466f1669f2edacd658ec9a842'
  file: hyperlane/node_modules/@hyperlane-xyz/core/contracts/token/HypERC20.sol
  has: _mint(_recipient, _amount);
  says: a delivered message mints the token to the recipient
  for:
  - what
  - evidence-2
  line: 78
- id: set-in-code
  bytecode: '0xd2ad039a051109b4725951fb38fb72e7188e695d'
  has: 00000000000000000000000056f7ae17802e525a7a70d6ffac500bc2432b1d4a000000000000000000000000fbdd1cfa04267b573905a6bd781e17a9f67e75db000000000000000000000000f6673329896de18d8f1282eb494d246ebc389389
  says: the validators stand in the module's own code, so nothing can change them
  for:
  - evidence-1
  - upgradeable
- id: clone
  bytecode: '0xd2ad039a051109b4725951fb38fb72e7188e695d'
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "c94028fef1eb7122854f964cd00b05ef99a77d29323326fa4647ddba3f738a3f"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xe4b9ff64, controls (setInterchainSecurityModule on its 6 routes)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "7197a3d2745e53e0623301ba2b893207ff22e3fc042ca8525a65919957bccb06"
related:
- contract-d2ad039a-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 651940 is genuine: two of its three validators must have signed it with ECDSA. Six contracts trust it, and they hold about $110. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xd2ad039a051109b4725951fb38fb72e7188e695d#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xc7aeae7064cd141d921666cc32e3fb29f0c050e5) holds 110 USDC and accepts messages from chain 651940 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 6 of them reach this module, 6 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xc7aeae70 110 USDC). 6 of them mint a token on a message, which no price here counts: MZUSDC, pWALL, ABPT, MZUSD, MZUSDT, ABPU. No second module can pass the same messages, so the threshold that counts for the route is two. 6 routes also cap the amount with a rate limit (0x7e08742e, 0x991be91a, 0xba9046a9). Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xe4b9ff64, controls (setInterchainSecurityModule on its 6 routes). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xd2ad039a051109b4725951fb38fb72e7188e695d: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
