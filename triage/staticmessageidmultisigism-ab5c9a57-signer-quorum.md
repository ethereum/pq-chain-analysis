---
id: staticmessageidmultisigism-ab5c9a57-signer-quorum
format: 2
title: "Hyperlane module for Celo trusts three of five ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; the Mailbox's owner can change the default module, and a route can name its own."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab5c9a5704f9d542caa5c972813a51f85f9931c6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 400137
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
  call: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x033e391e9fc57a7b5dd6c91b69be9a1ed11c4986", "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x4a2423ef982b186729e779b6e54b0e84efea7285", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  has: "000000000000000000000000033e391e9fc57a7b5dd6c91b69be9a1ed11c49860000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000004a2423ef982b186729e779b6e54b0e84efea72850000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xab5c9a5704f9d542caa5c972813a51f85f9931c6"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4ec0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4ec0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000002f0239b508a85dc1aa2e33ce2b77e0d4b6600cd3"
  says: "for a message from Celo, 0x5777ee08 hands the check to 0x2f0239b5"
  for:
  - evidence-2
- id: "step-3"
  call: "0x2f0239b508a85dc1aa2e33ce2b77e0d4b6600cd3"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4ec0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ab5c9a5704f9d542caa5c972813a51f85f9931c6000000000000000000000000d92ef12e4c97194dbd4d37ced21bb367e18401af"
  says: "0x2f0239b5 wants one of its two modules, 0xab5c9a57 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-7dac48-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7dac480d20f322d2ef108a59a465ccb5749371c4"]
  is: "2790000000000000"
  says: "the route 0x7dac480d holds 0.0028 ETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xd92ef12e4c97194dbd4d37ced21bb367e18401af"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000005000000000000000000000000033e391e9fc57a7b5dd6c91b69be9a1ed11c49860000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000004a2423ef982b186729e779b6e54b0e84efea72850000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: setter-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  data: '0xf794687a000000000000000000000000ab5c9a5704f9d542caa5c972813a51f85f9931c6'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the Mailbox owner can change its default module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  data: '0xf794687a000000000000000000000000ab5c9a5704f9d542caa5c972813a51f85f9931c6'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner is a Safe that needs six signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: usdt-route-lockbox
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: lockbox()(address)
  is: '0x6d265c7dd8d76f25155f1a7687c693fdc1220d12'
  says: the route releases through the USDT lockbox 0x6d265c7d
  for:
  - notes
- id: usdt-route-token
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: wrappedToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the route's token is USDT
  for:
  - notes
- id: usdt-lockbox
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d265c7dd8d76f25155f1a7687c693fdc1220d12'
  is: '300492782170'
  says: the USDT lockbox holds 300,492.78 USDT
  for:
  - notes
- id: xaut-route-lockbox
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  fn: lockbox()(address)
  is: '0x0797c6f55f5c9005996a55959a341018cf69a963'
  says: the route releases through the XAUt lockbox 0x0797c6f5
  for:
  - notes
- id: xaut-route-token
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  fn: wrappedToken()(address)
  is: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  says: the route's token is XAUt
  for:
  - notes
- id: xaut-lockbox
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0797c6f55f5c9005996a55959a341018cf69a963'
  is: '27371715'
  says: the XAUt lockbox holds 27.37 XAUt
  for:
  - notes
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a4ec000000000000000000000000d92ef12e4c97194dbd4d37ced21bb367e18401af'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a4ec000000000000000000000000d92ef12e4c97194dbd4d37ced21bb367e18401af'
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
- contract-ab5c9a57-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Celo is genuine: three of its five validators must have signed it with ECDSA. 19 contracts trust it, and they hold about $400,137. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xab5c9a5704f9d542caa5c972813a51f85f9931c6#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x7dac480d20f322d2ef108a59a465ccb5749371c4) holds 0.0028 ETH and accepts messages from Celo through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0xd92ef12e4c97194dbd4d37ced21bb367e18401af) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 19 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x7dac480d 0.0028 ETH). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 3 of them mint a token on a message, which no price here counts: hMERK, hMERK, HyperlaneRun. An aggregation module wants one of two: this module or 0xd92ef12e, with the same validators and the same threshold, so three keys are enough for the largest route. The USDT route 0x88ac0fc4 releases through lockbox 0x6d265c7d, which holds 300,492.78 USDT. The XAUt route 0x9a9c3311 releases through lockbox 0x0797c6f5, which holds 27.37 XAUt. The route can be switched to another module with one setter call by the Mailbox owner 0x562dfaac27a84be6c96273f5c9594da1681c0da7 (also owner of the routing module 0x5777ee08c03e71a7381166d263bd67319a323adf).

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- meta-proxy: the runtime pushes the implementation address in its code and delegatecalls it; the validators and threshold stand in its own code, so it is not upgradeable
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xab5c9a5704f9d542caa5c972813a51f85f9931c6: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rating left open: the owner count is being finalized.

### Questions

- Rating open: the fewest owners who can switch all routes is being counted; the final list is pending.
