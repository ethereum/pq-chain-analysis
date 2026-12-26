---
id: staticmessageidmultisigism-a9008ae3-signer-quorum
format: 2
title: "Hyperlane module for Dymension trusts six of nine ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Six forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 13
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
  call: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x01d8588fc378e5ff55b74e7adba438dc4c99cde9", "0x08d74b004f5afbe650f7c2c2c0c76756fd28b211", "0x601d0dbe7b7e03804696267802c96d56544f7767", "0x765a22e55bb8656bd01a2f796f8feca2cae944ed", "0xc5d0216ab6efdee1cc20ccf7698dc7b8ea353382", "0xe033db4c24729c2d6c16a07ff6dee5ac03dc42f4", "0xed8e62a2730b788679ba655cb6a083dc4e7d3216", "0xef832ca8bbbc0f8dabe08df0161ff3ce784c8bf4", "0xf8ee9e13c5c705d5008aab1f6d1a199ba88e774e"], 6]
  says: "the module names 9 validators and a threshold of 6"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  has: "00000000000000000000000001d8588fc378e5ff55b74e7adba438dc4c99cde900000000000000000000000008d74b004f5afbe650f7c2c2c0c76756fd28b211000000000000000000000000601d0dbe7b7e03804696267802c96d56544f7767000000000000000000000000765a22e55bb8656bd01a2f796f8feca2cae944ed000000000000000000000000c5d0216ab6efdee1cc20ccf7698dc7b8ea353382000000000000000000000000e033db4c24729c2d6c16a07ff6dee5ac03dc42f4000000000000000000000000ed8e62a2730b788679ba655cb6a083dc4e7d3216000000000000000000000000ef832ca8bbbc0f8dabe08df0161ff3ce784c8bf4000000000000000000000000f8ee9e13c5c705d5008aab1f6d1a199ba88e774e"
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
- id: "real"
  call: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000845f414c97e2014392b61a4043b98c9013923a02e5b7eecead5d962e6445cbbd00000b34c79d2bdda15c5b5d72bcf2a7a156855c9e63665cdbed537a78bb40f5edfcabc132239d3f6f3d52dc1ef019da2d84d04166c886978a9400bf111a923a1a8eeae51bba76e0013c749ed918d90a94bac9b4843417a06db291e7817f7f84ecc194d56e17db9f43ea06ddec2ffaedda9c264f4f90401c678eef2428848237df0978281f1b7aa7a803e3a79ebf07a9c4447ede89da277fbb0b02d150fa56dd4527d48ad860022143c5f52e2f849a49c31dbea85006669039c4781c497731ce8acf8be718611c8f74df8ea985c2b3c80a00a0d171f8c344b7c3d13c5e18088099582c1001240c3249ac23b3dc024ba9d0fb63fe8742871999d74755406f8a9830cedf0f934a571b0e4d31dbdde02899920eec674b188788f0b4925b25a46255f765952c333a48f215481909f13c05903d1ec3b258b95e9e9230d8b1aa468bd1725f4b924d72f32a1caf5de5f965f9d49d4157413d9dac70d1db1655c96cea50ce2a75d58ee7cc5d1b1caec5e5a2653a8e374fd85c0b3ccaf1d4ba5a37f9d2ba8120e8f9cb52b62c5e1b", "0x0300000b695d990b31726f757465725f6170700000000000000000000000000001000000000000000100000001000000000000000000000000408c4ecbe5d68a135be87e01adaf91906e9821270000000000000000000000009f97170f75732f1b9f9a5e4bc39d7ed71059a3680000000000000000000000000000000000000000000000068890a00ade8b4e96"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - evidence-3
- id: "altered"
  call: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000845f414c97e2014392b61a4043b98c9013923a02e5b7eecead5d962e6445cbbd00000b34c79d2bdda15c5b5d72bcf2a7a156855c9e63665cdbed537a78bb40f5edfcabc132239d3f6f3d52dc1ff019da2d84d04166c886978a9400bf111a923a1a8eeae51bba76e0013c749ed918d90a94bac9b4843417a06db291e7817f7f84ecc194d56e17db9f43ea06ddec2ffaedda9c264f4f90401c678eef2428848237df0978281f1b7aa7a803e3a79ebf07a9c4447ede89da277fbb0b02d150fa56dd4527d48ad860022143c5f52e2f849a49c31dbea85006669039c4781c497731ce8acf8be718611c8f74df8ea985c2b3c80a00a0d171f8c344b7c3d13c5e18088099582c1001240c3249ac23b3dc024ba9d0fb63fe8742871999d74755406f8a9830cedf0f934a571b0e4d31dbdde02899920eec674b188788f0b4925b25a46255f765952c333a48f215481909f13c05903d1ec3b258b95e9e9230d8b1aa468bd1725f4b924d72f32a1caf5de5f965f9d49d4157413d9dac70d1db1655c96cea50ce2a75d58ee7cc5d1b1caec5e5a2653a8e374fd85c0b3ccaf1d4ba5a37f9d2ba8120e8f9cb52b62c5e1b", "0x0300000b695d990b31726f757465725f6170700000000000000000000000000001000000000000000100000001000000000000000000000000408c4ecbe5d68a135be87e01adaf91906e9821270000000000000000000000009f97170f75732f1b9f9a5e4bc39d7ed71059a3680000000000000000000000000000000000000000000000068890a00ade8b4e96"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - evidence-3
- id: "delivery"
  tx: "0xe429cf4e452d718a4c2362676974d3a1e506687b5125a793ef02664b476d1363"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-3
- id: "clone"
  bytecode: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x4e19c3e50a9549970f5b7fdab76c9be71c878641"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "holds-4e19c3-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x4e19c3e50a9549970f5b7fdab76c9be71c878641"]
  is: "8451965449520777"
  says: "the route 0x4e19c3e5 holds 0.0085 ETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x4e19c3e50a9549970f5b7fdab76c9be71c878641"
  fn: "owner()(address)"
  is: "0x97e4720ce86428fc2609ea0b36a69f5fb68a6712"
  says: "the owner of the route, a Safe that needs two signatures"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x18e6c30487e61b117bde1218aef2d9bd7742c4cf"
  data: "0x0e72cc06000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  from: "0x97e4720ce86428fc2609ea0b36a69f5fb68a6712"
  is: "0x"
  says: "the owner of the route 0x18e6c304 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x18e6c30487e61b117bde1218aef2d9bd7742c4cf"
  data: "0x0e72cc06000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x408c4ecbe5d68a135be87e01adaf91906e982127"
  data: "0x0e72cc06000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  from: "0x97e4720ce86428fc2609ea0b36a69f5fb68a6712"
  is: "0x"
  says: "the owner of the route 0x408c4ecb names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0x4e19c3e50a9549970f5b7fdab76c9be71c878641"
  data: "0x0e72cc06000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  from: "0x97e4720ce86428fc2609ea0b36a69f5fb68a6712"
  is: "0x"
  says: "the owner of the route 0x4e19c3e5 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0x4e19c3e50a9549970f5b7fdab76c9be71c878641'
  data: '0x0e72cc06000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x97e4720ce86428fc2609ea0b36a69f5fb68a6712'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x97e4720ce86428fc2609ea0b36a69f5fb68a6712'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - notes
- id: route-handle
  source: '0x2927c15ed97e9462532904a8ef38d86c5e255af8'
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
  source: '0x2927c15ed97e9462532904a8ef38d86c5e255af8'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x2927c15ed97e9462532904a8ef38d86c5e255af8'
  file: contracts/token/HypNative.sol
  has: Address.sendValue(payable(_recipient), _amount);
  says: a delivered message sends the native token to the recipient
  for:
  - what
  - evidence-2
  line: 107
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 6 of 9 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "5dd336007309f312de8b8a1d024a83599234010a249ea59208caadfaa635cb65"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x97e4720c, controls (setInterchainSecurityModule on its 3 routes)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "60a9c05e9d3349458c1438fe3228b9a6e5ef134b2adf851c0326c86cc32917ef"
related:
- contract-a9008ae3-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Dymension is genuine: six of its nine validators must have signed it with ECDSA. Three contracts trust it, and they hold about $13. A quantum attacker who derives six keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1#code) names its nine validators and the threshold of six in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x4e19c3e50a9549970f5b7fdab76c9be71c878641) holds 0.0085 ETH and accepts messages from Dymension through this module.
- [A delivered message](https://etherscan.io/tx/0xe429cf4e452d718a4c2362676974d3a1e506687b5125a793ef02664b476d1363) passes its check at the block; with one digit of a signature changed, it is refused.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers six signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x4e19c3e5 0.0085 ETH). 2 of them mint a token on a message, which no price here counts: DYM, KAS. No second module can pass the same messages, so the threshold that counts for the route is six. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x97e4720c, controls (setInterchainSecurityModule on its 3 routes). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 470 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
