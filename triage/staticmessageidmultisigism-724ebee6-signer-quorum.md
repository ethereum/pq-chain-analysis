---
id: staticmessageidmultisigism-724ebee6-signer-quorum
format: 2
title: "Hyperlane module for Soneium trusts three of five ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; the Mailbox's owner can change the default module, and a route can name its own."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x724ebee61777f7836a5f806f253a9224bba60161"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x724ebee61777f7836a5f806f253a9224bba60161#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 5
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
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x6c5f6ab7a369222e6691218ad981fe08a5def094", "0x8d2f8ebd61d055d58768cf3b07cb2fb565d87716", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x724ebee61777f7836a5f806f253a9224bba60161"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000006c5f6ab7a369222e6691218ad981fe08a5def0940000000000000000000000008d2f8ebd61d055d58768cf3b07cb2fb565d87716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0x724ebee61777f7836a5f806f253a9224bba60161"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000074c0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000074c0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ee93a55405e906e6398bea531a03d50f471c2c4b"
  says: "for a message from Soneium, 0x5777ee08 hands the check to 0xee93a554"
  for:
  - evidence-2
- id: "step-3"
  call: "0xee93a55405e906e6398bea531a03d50f471c2c4b"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000074c0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001df08ab637fbcdb37bee4f325f82aee6684ec5b2000000000000000000000000724ebee61777f7836a5f806f253a9224bba60161"
  says: "0xee93a554 wants one of its two modules, 0x724ebee6 among them"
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
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x1df08ab637fbcdb37bee4f325f82aee6684ec5b2"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000006c5f6ab7a369222e6691218ad981fe08a5def0940000000000000000000000008d2f8ebd61d055d58768cf3b07cb2fb565d87716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-724ebee6-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Soneium is genuine: three of its five validators must have signed it with ECDSA. 13 contracts trust it, and they hold about $5. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x724ebee61777f7836a5f806f253a9224bba60161#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x7dac480d20f322d2ef108a59a465ccb5749371c4) holds 0.0028 ETH and accepts messages from Soneium through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0x1df08ab637fbcdb37bee4f325f82aee6684ec5b2) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 13 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x7dac480d 0.0028 ETH). 1 of them holds a token with no price here: 214,894,260.74 HERE. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 5 of them mint a token on a message, which no price here counts: hMERK, WETH-REL, uBTC, hMERK, relayWETH. An aggregation module wants one of two: this module or 0x1df08ab6, with the same validators and the same threshold, so three keys are enough for the largest route. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x724ebee61777f7836a5f806f253a9224bba60161: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
