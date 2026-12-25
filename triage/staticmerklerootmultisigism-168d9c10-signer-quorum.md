---
id: staticmerklerootmultisigism-168d9c10-signer-quorum
format: 2
title: "Hyperlane module for Gnosis trusts two of two ECDSA validator keys"
status: candidate
severity: LOW
justification: "Two forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x168d9c10834d677c0d7157b6c8b459abfcdf6093"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x168d9c10834d677c0d7157b6c8b459abfcdf6093#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 7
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
  call: "0x168d9c10834d677c0d7157b6c8b459abfcdf6093"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x168d9c10834d677c0d7157b6c8b459abfcdf6093"
  has: "0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x168d9c10834d677c0d7157b6c8b459abfcdf6093"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x168d9c10834d677c0d7157b6c8b459abfcdf6093"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000640101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000640101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000001298c6e0c62bdf4023c3c0af697acecaf6205219"
  says: "for a message from Gnosis, 0x5777ee08 hands the check to 0x1298c6e0"
  for:
  - evidence-2
- id: "step-3"
  call: "0x1298c6e0c62bdf4023c3c0af697acecaf6205219"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000640101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000168d9c10834d677c0d7157b6c8b459abfcdf6093000000000000000000000000f1bcad47ca09525b6a0ffd667d79a8a54fdd0f78"
  says: "0x1298c6e0 wants one of its two modules, 0x168d9c10 among them"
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
- id: "holds-5f69f9-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5f69f9aeeb44e713fbfbeb136d712b22ce49eb88"]
  is: "1850000"
  says: "the route 0x5f69f9ae holds 1.8500 USDC"
  for:
  - what
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xf1bcad47ca09525b6a0ffd667d79a8a54fdd0f78"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a000000000000000000000000168d9c10834d677c0d7157b6c8b459abfcdf6093"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a000000000000000000000000168d9c10834d677c0d7157b6c8b459abfcdf6093"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  fn: "interchainSecurityModule()(address)"
  is: "0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  says: "the route 0x0720747c names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000640000000000000000000000005b93b4274325493ef91ce75cc98f4e66da2548c4000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b6000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b1a9acc818d937a01eefaf9568bb8c71b9f6a007000000000000000000000000de43714400a92f6d9895f6aee5fa24b6de7b9a05"
  says: "for a message from Gnosis to it, 0x1adc1a2e passes the check on to 0xde437144"
  for:
  - notes
- id: "sw-path-2"
  call: "0xde43714400a92f6d9895f6aee5fa24b6de7b9a05"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000640000000000000000000000005b93b4274325493ef91ce75cc98f4e66da2548c4000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b6000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Gnosis to it, 0xde437144 passes the check on to 0x9890de74, the Mailbox's default module"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane module decides whether a message from Gnosis is genuine: both of its validators must have signed it with ECDSA. Eight contracts trust it, and they hold about $7. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x168d9c10834d677c0d7157b6c8b459abfcdf6093#code) names its two validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x7dac480d20f322d2ef108a59a465ccb5749371c4) holds 0.0028 ETH and accepts messages from Gnosis through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0xf1bcad47ca09525b6a0ffd667d79a8a54fdd0f78) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 8 of them reach this module, 1 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x7dac480d 0.0028 ETH; 0x5f69f9ae 1.85 USDC). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. Don't add this value to others: the same routes already stand behind contract-eb2a48dd-hyperlane-multisig-ism-validators. The card of 0xf1bcad47 counts the same routes. 3 of them mint a token on a message, which no price here counts: hMERK, hMERK, HyperlaneRun. An aggregation module wants one of two: this module or 0xf1bcad47, with the same validators and the same threshold, so two validator keys are enough for the largest route. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x562dfaac, controls (setDefaultIsm on the Mailbox), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x168d9c10834d677c0d7157b6c8b459abfcdf6093: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
