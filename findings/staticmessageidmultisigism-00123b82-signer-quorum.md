---
id: staticmessageidmultisigism-00123b82-signer-quorum
format: 2
title: "Hyperlane module for Celestia trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have two owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 45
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
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x21e93a81920b73c0e98aed8e6b058dae409e4909", "0x9a8e2a9726ea990b5770830bd32d27b1e0434ee4", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xa6c998f0db2b56d7a63faf30a9b677c8b9b6faab", "0xe3a63fcd0348b0caee7894664e9ce5815e21362d"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  has: "00000000000000000000000021e93a81920b73c0e98aed8e6b058dae409e49090000000000000000000000009a8e2a9726ea990b5770830bd32d27b1e0434ee4000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000a6c998f0db2b56d7a63faf30a9b677c8b9b6faab000000000000000000000000e3a63fcd0348b0caee7894664e9ce5815e21362d"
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
  bytecode: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x26cba9f11119892a7540a26b67cbcb9c08f586cd"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000143454c4501010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000026cba9f11119892a7540a26b67cbcb9c08f586cd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000143454c4501010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000026cba9f11119892a7540a26b67cbcb9c08f586cd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000096638d023d65b1d296c760bcdcc86bf8cd4bc065"
  says: "for a message from Celestia, 0x5777ee08 hands the check to 0x96638d02"
  for:
  - evidence-2
- id: "step-3"
  call: "0x96638d023d65b1d296c760bcdcc86bf8cd4bc065"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000143454c4501010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000026cba9f11119892a7540a26b67cbcb9c08f586cd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000123b82b27c57d32e0bd19a6e8b528425f4ec5c0000000000000000000000003516a79e417e4a4b128f8f63cf0445cb9764fb98"
  says: "0x96638d02 wants one of its two modules, 0x00123b82 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-26cba9-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x26cba9f11119892a7540a26b67cbcb9c08f586cd"]
  is: "29050000000000000"
  says: "the route 0x26cba9f1 holds 0.0290 ETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - notes
- id: "twin"
  call: "0x3516a79e417e4a4b128f8f63cf0445cb9764fb98"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000021e93a81920b73c0e98aed8e6b058dae409e49090000000000000000000000009a8e2a9726ea990b5770830bd32d27b1e0434ee4000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000a6c998f0db2b56d7a63faf30a9b677c8b9b6faab000000000000000000000000e3a63fcd0348b0caee7894664e9ce5815e21362d"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner is a Safe that needs six signatures
  for:
  - notes
- id: safe-version
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x497d0000b4dae03a8cf4b1a7625cec1e4c0ccd05'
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
  source: '0x497d0000b4dae03a8cf4b1a7625cec1e4c0ccd05'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x497d0000b4dae03a8cf4b1a7625cec1e4c0ccd05'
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
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000043454c450000000000000000000000003516a79e417e4a4b128f8f63cf0445cb9764fb98'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000043454c450000000000000000000000003516a79e417e4a4b128f8f63cf0445cb9764fb98'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x26cba9f11119892a7540a26b67cbcb9c08f586cd"
  data: "0x0e72cc0600000000000000000000000000123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  from: "0x47c63c94f2f4e9ee31f7f27549e1c557becaa026"
  is: "0x"
  says: "the owner of the route 0x26cba9f1 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x26cba9f11119892a7540a26b67cbcb9c08f586cd"
  data: "0x0e72cc0600000000000000000000000000123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x6cf5640464be070157d3173c69ca8f294c7595df"
  data: "0x0e72cc0600000000000000000000000000123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  from: "0x3f34d6f5bfb23ed318fad34ddbf5a8e0c6096174"
  is: "0x"
  says: "the owner of the route 0x6cf56404 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000026cba9f11119892a7540a26b67cbcb9c08f586cd0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b000000000000000000000000000000000000000000000000000000000000000000000000000000006cf5640464be070157d3173c69ca8f294c7595df0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000047c63c94f2f4e9ee31f7f27549e1c557becaa0260000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000003f34d6f5bfb23ed318fad34ddbf5a8e0c6096174"
  says: "who controls one route of each owner: 2 reads, no two owners the same"
  for:
  - justification
  - action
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
  claims: "09cab80175988454acff5f5c2ede9b17122a1180d3ed10aa19a5f798ae737773"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 26/26 checks ok at block 26700000: 0x00123b82 fixes 3 of 5 ECDSA validators; 2 independent route owners (MEDIUM)."
  claims: "1a9d1d232e62624e98e68dd4128c932ce690f3331e50dedadd9b0363ae8dc9c5"
related:
- contract-00123b82-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Celestia is genuine: three of its five validators must have signed it with ECDSA. Five contracts trust it, and they hold about $45. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x26cba9f11119892a7540a26b67cbcb9c08f586cd) holds 0.0290 ETH and accepts messages from Celestia through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0x3516a79e417e4a4b128f8f63cf0445cb9764fb98) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 5 of them reach this module. Value basis escrow: what those routes hold in ETH and priced tokens (0x26cba9f1 0.0290 ETH). 1 of them holds a token with no price here: 20.43 eUSD. 1 of them mints a token on a message, which no price here counts: TIA. An aggregation module wants one of two: this module or 0x3516a79e, with the same validators and the same threshold, so three keys are enough for the largest route. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Two independent owners would each have to act: 0x47c63c94 (4 routes), 0x3f34d6f5. Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
