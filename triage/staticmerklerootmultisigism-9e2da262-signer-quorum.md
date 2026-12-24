---
id: staticmerklerootmultisigism-9e2da262-signer-quorum
format: 2
title: "Hyperlane module for Citrea trusts two of three ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 23993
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
  call: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xd2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"
  data: "0xde523cf3"
  is: "0x000000000000000000000000d26e884f265f2b692cdfaf5ad42f37036b0d0b7e"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xd26e884f265f2b692cdfaf5ad42f37036b0d0b7e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004efdf322edcb59cd1353fc86cf0bf0dafd4b11fb00000000000000000000000071224921af49e647aa7e9939c6e2fa2af9b1599b"
  says: "0xd26e884f wants one of its two modules, 0x4efdf322 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x4efdf322edcb59cd1353fc86cf0bf0dafd4b11fb"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Citrea, 0x4efdf322 hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000002a481c78331332c557a1b579e4d9ada50b906ca1"
  says: "for a message from Citrea, 0x5777ee08 hands the check to 0x2a481c78"
  for:
  - evidence-2
- id: "step-5"
  call: "0x2a481c78331332c557a1b579e4d9ada50b906ca1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000009e2da262fe04b8f96ef3ef99ed9c00a48a690db5000000000000000000000000f63348536c1c02f614939156cafedefd86bca135"
  says: "0x2a481c78 wants one of its two modules, 0x9e2da262 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-a9c9a8-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"]
  is: "23995884737"
  says: "the route 0xa9c9a8fb holds 23,995.8847 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xf63348536c1c02f614939156cafedefd86bca135"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-9e2da262-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Citrea is genuine: two of its three validators must have signed it with ECDSA. Seven contracts trust it, and they hold about $24,000. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xa9c9a8fb36ce3e5ffbac3757da7141262723541f) holds 23,995.88 USDC and accepts messages from Citrea through this module.
- [A second module](https://etherscan.io/address/0xf63348536c1c02f614939156cafedefd86bca135) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 7 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xa9c9a8fb 23,995.88 USDC). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 1 of them mints a token on a message, which no price here counts: sUSN. An aggregation module wants one of two: this module or 0xf6334853, with the same validators and the same threshold, so two keys are enough for the largest route. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
