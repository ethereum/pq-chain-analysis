---
id: staticmessageidmultisigism-ffd28a63-signer-quorum
format: 2
title: "Hyperlane module for six chains trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; its routes have two owners, who would each have to name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffd28a634c51262f129fed217c11e9ba166e2508#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 66889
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
  call: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x93911a19cd8914220f6287d515187e7751817683", "0xa9c4c16a4e2cf4628e1bb045cfee9de2f1c3c24a", "0xf9c6519dbd9a42bc6a60ea8daec3fa3830f40241"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  has: "00000000000000000000000093911a19cd8914220f6287d515187e7751817683000000000000000000000000a9c4c16a4e2cf4628e1bb045cfee9de2f1c3c24a000000000000000000000000f9c6519dbd9a42bc6a60ea8daec3fa3830f40241"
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
- id: "clone"
  bytecode: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xffd28a634c51262f129fed217c11e9ba166e2508"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xeb1b48b238e15a62e1858a601b6bffdf41163ae3"
  data: "0xde523cf3"
  is: "0x0000000000000000000000003299285f78c0f3223c2ca016ae496210c3fb78ab"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x3299285f78c0f3223c2ca016ae496210c3fb78ab"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000038010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000eb1b48b238e15a62e1858a601b6bffdf41163ae300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000f62181c03ae6f3ab6db38de672f050d08e6b2768000000000000000000000000f828f666958a324e0db0f6deb9dda996ef9bcb41"
  says: "0x3299285f wants one of its two modules, 0xf828f666 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xf828f666958a324e0db0f6deb9dda996ef9bcb41"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000038010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000eb1b48b238e15a62e1858a601b6bffdf41163ae300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ffd28a634c51262f129fed217c11e9ba166e2508"
  says: "for a message from Binance Smart Chain, 0xf828f666 hands the check to 0xffd28a63"
  for:
  - evidence-2
- id: "holds-eb1b48-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xeb1b48b238e15a62e1858a601b6bffdf41163ae3"]
  is: "42949841135"
  says: "the route 0xeb1b48b2 holds 42,949.8411 USDT"
  for:
  - what
  - evidence-2
- id: "holds-a9c9a8-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"]
  is: "23995884737"
  says: "the route 0xa9c9a8fb holds 23,995.8847 USDC"
  for:
  - what
- id: "can-change"
  call: "0xeb1b48b238e15a62e1858a601b6bffdf41163ae3"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca400000000000000000000000024c1506142b2c859aee36474e59ace09784f71e80000000000000000000000002d74f6edfd08261c927ddb6cb37af57ab89f0eff0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c67789546a7a983bf06453425231ab71c119153f"
  says: "the second module, with a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x40229693f00649180d0206bf381faa28bb83a818"
  data: "0x0e72cc06000000000000000000000000ffd28a634c51262f129fed217c11e9ba166e2508"
  from: "0x1cfd6a81e98de59e3eeb3ae35c3cb13fcb586e1e"
  is: "0x"
  says: "the owner of the route 0x40229693 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x40229693f00649180d0206bf381faa28bb83a818"
  data: "0x0e72cc06000000000000000000000000ffd28a634c51262f129fed217c11e9ba166e2508"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x71224921af49e647aa7e9939c6e2fa2af9b1599b"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000038000000000000000000000000ffd28a634c51262f129fed217c11e9ba166e2508"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the routing module 0x71224921 names another module there for Binance Smart Chain in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xe5ac04573b0de22f01d9c74d36146038617ab81f"
  data: "0x0e72cc06000000000000000000000000ffd28a634c51262f129fed217c11e9ba166e2508"
  from: "0x1cfd6a81e98de59e3eeb3ae35c3cb13fcb586e1e"
  is: "0x"
  says: "the owner of the route 0xe5ac0457 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-4"
  call: "0xeb1b48b238e15a62e1858a601b6bffdf41163ae3"
  data: "0x0e72cc06000000000000000000000000ffd28a634c51262f129fed217c11e9ba166e2508"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the route 0xeb1b48b2 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"
  fn: "interchainSecurityModule()(address)"
  is: "0xd26e884f265f2b692cdfaf5ad42f37036b0d0b7e"
  says: "the route 0xa9c9a8fb names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xd26e884f265f2b692cdfaf5ad42f37036b0d0b7e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000010120000000000000000000000002bef59e84615371304bd731601f6344f5f30450400000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004efdf322edcb59cd1353fc86cf0bf0dafd4b11fb00000000000000000000000071224921af49e647aa7e9939c6e2fa2af9b1599b"
  says: "for a message from Citrea to it, 0xd26e884f passes the check on to 0x71224921"
  for:
  - notes
- id: setter-other
  call: '0xeb1b48b238e15a62e1858a601b6bffdf41163ae3'
  data: '0x0e72cc06000000000000000000000000ffd28a634c51262f129fed217c11e9ba166e2508'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs three signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x8adb1f5b190e98f71e15958173a230ab901afc4d'
  file: contracts/token/CrossCollateralRouter.sol
  has: if (msg.sender == address(mailbox)) {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 299
  - 312
- id: route-router
  source: '0x8adb1f5b190e98f71e15958173a230ab901afc4d'
  file: contracts/token/CrossCollateralRouter.sol
  line: 311
  has: _requireAuthorizedRouter(_origin, _sender);
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x8adb1f5b190e98f71e15958173a230ab901afc4d'
  file: contracts/token/libs/TokenCollateral.sol
  has: token.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 60
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-f828f666
  call: '0xf828f666958a324e0db0f6deb9dda996ef9bcb41'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the routing module 0xf828f666 on the route's path is owned by 0x3965ac3d
  for:
  - notes
- id: setter-f828f666-owner
  call: '0xf828f666958a324e0db0f6deb9dda996ef9bcb41'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000380000000000000000000000007dc64c96f11eeb76ae8a24c8006261d7c753fcf2'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-f828f666-other
  call: '0xf828f666958a324e0db0f6deb9dda996ef9bcb41'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000380000000000000000000000007dc64c96f11eeb76ae8a24c8006261d7c753fcf2'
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
reviews:
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the route path resolves to it, and two owners would each have to act to switch every route (step 3, MEDIUM)."
  claims: "cf90bce2b976de42f2b724ca75cfae22c8a8400dcb16f5d14bd42085a9e6ec19"
related:
- contract-ffd28a63-fixed-signer
---
## What happens

This Hyperlane module decides whether messages from six chains are genuine: two of its three validators must have signed each with ECDSA. Four contracts trust it, and they hold about $66,900. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xffd28a634c51262f129fed217c11e9ba166e2508#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xeb1b48b238e15a62e1858a601b6bffdf41163ae3) holds 42,949.84 USDT and accepts messages from Binance Smart Chain through this module.
- [A second module](https://etherscan.io/address/0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module, 4 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xeb1b48b2 42,949.84 USDT; 0xa9c9a8fb 23,995.88 USDC). An aggregation module wants one of two: this module or 0x7dc64c96, with a threshold of four, so two keys are enough for the largest route. Rated MEDIUM (exposure rubric, step 3): no single owner can switch every route. Two owners would each have to act: 0x1cfd6a81 (setInterchainSecurityModule on 0x40229693 and 0xe5ac0457), 0x3965ac3d (set on the routing module 0x71224921 and setInterchainSecurityModule on 0xeb1b48b2).

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xffd28a634c51262f129fed217c11e9ba166e2508: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
