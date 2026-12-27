---
id: staticmessageidmultisigism-e1bdd4ed-signer-quorum
format: 2
title: "Hyperlane module for chain 1685417575 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe1bdd4ed2d2802a8e67977188b31491fb841771d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 163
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
  call: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x18699aef9f22be06e5d5c4d924581e78a1935179", "0xa41ed5bc53873a441731bee7edb5a34a87c92037", "0xc99261f2d1aab4ef4ccc077063e777cc2bbcd9d2"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  has: "00000000000000000000000018699aef9f22be06e5d5c4d924581e78a1935179000000000000000000000000a41ed5bc53873a441731bee7edb5a34a87c92037000000000000000000000000c99261f2d1aab4ef4ccc077063e777cc2bbcd9d2"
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
  call: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc2faf853213216fb318cd0a8640e288081d01d03419d91107d5ed44334b385adc2aec53059f8ebff1864fe55c7f1fd1a78e73221ddac09807e1925c5ca3ce2f4000000483bd845bff513537e65684ac8b39d51c18be269d66da139cc0bb3010e2369dc88045821c7765226a1d97f077065e46cfdfa8fd169240273a9167cc4b2cd8ad2b21ceb7e8c476a2b005c1439064c3258181100c3f047d6b04c1a19a84c7b51fd6c1006bd201344c7e5f5c3ddaaf478f9903288887d9437d8e5eeddc29ad0c846a82f1b", "0x030000004864756e675cb0037ac700f772a1b4aaa451d12dfe189dfac452ec33c62c81f44d8415deab0000000100000000000000000000000055ff32d12026aca7532ad13b1098bc1b2a89e2210000000000000000000000008ca569600a8cd09177d255cbbc9c5202439be92b00000000000000000000000000000000000000000000000006d57688dce665e7"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - evidence-3
- id: "altered"
  call: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc2faf853213216fb318cd0a8640e288081d01d03419d91107d5ed44334b385adc2aec53059f8ebff1864fe55c7f1fd1a78e73221ddac09807e1925c5ca3ce2f4000000483bd845bff513537e65684ac8b39d51c18be269d66da139cc0bb3010e2369dc88045821c7765226a1d87f077065e46cfdfa8fd169240273a9167cc4b2cd8ad2b21ceb7e8c476a2b005c1439064c3258181100c3f047d6b04c1a19a84c7b51fd6c1006bd201344c7e5f5c3ddaaf478f9903288887d9437d8e5eeddc29ad0c846a82f1b", "0x030000004864756e675cb0037ac700f772a1b4aaa451d12dfe189dfac452ec33c62c81f44d8415deab0000000100000000000000000000000055ff32d12026aca7532ad13b1098bc1b2a89e2210000000000000000000000008ca569600a8cd09177d255cbbc9c5202439be92b00000000000000000000000000000000000000000000000006d57688dce665e7"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - evidence-3
- id: "delivery"
  tx: "0xf93114c43c1705f69123ec6b6a0de632b8f960d5cfdf4109991785eb0388560b"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-3
- id: "clone"
  bytecode: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x55ff32d12026aca7532ad13b1098bc1b2a89e221"
  data: "0xde523cf3"
  is: "0x000000000000000000000000841f358ab457488a468fe0456de37899f5d570e3"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x841f358ab457488a468fe0456de37899f5d570e3"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000164756e6701010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000055ff32d12026aca7532ad13b1098bc1b2a89e22100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000001a410fca0002b4218d3db7445262898a43ee51a10000000000000000000000007d158f2788af187c87fc7029abb5f04964af24df000000000000000000000000e1bdd4ed2d2802a8e67977188b31491fb841771d"
  says: "0x841f358a wants three of its three modules, 0xe1bdd4ed among them"
  for:
  - evidence-2
- id: "holds-55ff32-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x55ff32d12026aca7532ad13b1098bc1b2a89e221"]
  is: "104427930957897869"
  says: "the route 0x55ff32d1 holds 0.1044 ETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x55ff32d12026aca7532ad13b1098bc1b2a89e221"
  fn: "owner()(address)"
  is: "0xbd6b3d78416dba5d348ab35b6bb0341188edcc09"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x55ff32d12026aca7532ad13b1098bc1b2a89e221"
  data: "0x0e72cc06000000000000000000000000e1bdd4ed2d2802a8e67977188b31491fb841771d"
  from: "0xbd6b3d78416dba5d348ab35b6bb0341188edcc09"
  is: "0x"
  says: "the owner of the route 0x55ff32d1 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x55ff32d12026aca7532ad13b1098bc1b2a89e221"
  data: "0x0e72cc06000000000000000000000000e1bdd4ed2d2802a8e67977188b31491fb841771d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: owner-code
  code: '0xbd6b3d78416dba5d348ab35b6bb0341188edcc09'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0xbd6b3d78416dba5d348ab35b6bb0341188edcc09'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0x4447e23eb7fd1444458512ad094e68e482cfabc4'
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
  source: '0x4447e23eb7fd1444458512ad094e68e482cfabc4'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x4447e23eb7fd1444458512ad094e68e482cfabc4'
  file: contracts/token/libs/TokenCollateral.sol
  has: Address.sendValue(payable(_recipient), _amount);
  says: a delivered message sends the native token to the recipient
  for:
  - what
  - evidence-2
  line: 21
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "daf546b0d42db45b757d63985acf81f43b9b1f01b3402fd249c42125c6505951"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xbd6b3d78, controls (setInterchainSecurityModule on 0x55ff32d1)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "1779e7c4775232e8d6cede2c7f3f9e0db5568917647d421c5de528b177a91c1e"
related:
- contract-e1bdd4ed-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 1685417575 is genuine: two of its three validators must have signed it with ECDSA. One contract trusts it, and holds about $163. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xe1bdd4ed2d2802a8e67977188b31491fb841771d#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x55ff32d12026aca7532ad13b1098bc1b2a89e221) holds 0.1044 ETH and accepts messages from chain 1685417575 through this module.
- [A delivered message](https://etherscan.io/tx/0xf93114c43c1705f69123ec6b6a0de632b8f960d5cfdf4109991785eb0388560b) passes its check at the block; with one digit of a signature changed, it is refused.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0x55ff32d1 0.1044 ETH). No second module can pass the same messages, so the threshold that counts for the route is two. 1 route also caps the amount with a rate limit (0x55ff32d1). Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xbd6b3d78, controls (setInterchainSecurityModule on 0x55ff32d1). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xe1bdd4ed2d2802a8e67977188b31491fb841771d: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
