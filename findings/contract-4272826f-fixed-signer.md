---
id: contract-4272826f-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of four fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of four validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getOwners()(address[])
  is: ["0x47bbac4147c330c8fad542d1a52f1bb97716826b", "0x852d3d5dc1b8c8cff3bebd033025e54fa366fa94", "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba", "0x5b73a98165778bcce72979b4ee3facdb31728b8e", "0xc3e966e79ef1aa4751221f55fb8a36589c24c0ca", "0x003ddd9eeab62013b7332ab4cc6b10077a8ca961", "0xd7c3cc05e4311286e8e837ef6a8add9a54488b1e"]
  at: 26700000
  says: "the Safe has 7 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c40101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c40101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000059ba623f3f89ad94c879430bf9d9edd0c3d04cfa"
  at: 26700000
  says: "for a message from Subtensor, 0x5777ee08 hands the check to 0x59ba623f"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x59ba623f3f89ad94c879430bf9d9edd0c3d04cfa"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c40101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001b8074c672552fd1f9b1ac6a39561fd85ea15dbb0000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  at: 26700000
  says: "0x59ba623f wants one of its two modules, 0x4272826f among them"
  for: [evidence-3, what, justification]
- id: money-holds-3c43c4-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"]
  is: "45004664452"
  at: 26700000
  says: "the route 0x3c43c421 holds 45,004.6645 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"
  data: "0x0e72cc060000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"
  data: "0x0e72cc060000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000b2b0a80b2fa3fc9ab1564a4faf013d4d6084b325b7ca7b2ccba7b09c142866a57cad0b800d7d19a1f8e9480aa7a7c58728e51b9a00000dd03c72cc9cf59c2cb0eb2113a9e5883a2f8fbc0a09306ad69a8eb50ab835fcda35795d8c6af6f3e1a0212c931fc6edc1503e11422e3ab1d1fe5b3e85cf5452af441c1311d4496959cf6f15081c2343b840dacd9564c7d134cd419e367351b33988882b10d2221f431a2e0cf11a1ac1525ce521caa80426c055f86a0a5a83f60bebda1c810ac302f7f8acdfd176b6d1cdfce6d0aca11c8b303c74ef14f6b4dd18b253067f61d4ec6948e5fb97def8704331469e0b83d3b1fbaa9185bdd212f4804d82461c", "0x0300000dd0000003c4000000000000000000000000b833e8137fedf80de7e908dc6fea43a029142f20000000010000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b0000000000000000000000009c8235dd14f1d8bf860d8004cae7ea9c98f336a300000000000000000000000000000000000000000000000000000000001460fc"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000b2b0a80b2fa3fc9ab1564a4faf013d4d6084b325b7ca7b2ccba7b09c142866a57cad0b800d7d19a1f8e9480aa7a7c58728e51b9a00000dd03c72cc9cf59c2cb0eb2113a9e5883a2f8fbc0a09306ad69a8eb50ab835fcda35795d8c6af6f3e1a0202c931fc6edc1503e11422e3ab1d1fe5b3e85cf5452af441c1311d4496959cf6f15081c2343b840dacd9564c7d134cd419e367351b33988882b10d2221f431a2e0cf11a1ac1525ce521caa80426c055f86a0a5a83f60bebda1c810ac302f7f8acdfd176b6d1cdfce6d0aca11c8b303c74ef14f6b4dd18b253067f61d4ec6948e5fb97def8704331469e0b83d3b1fbaa9185bdd212f4804d82461c", "0x0300000dd0000003c4000000000000000000000000b833e8137fedf80de7e908dc6fea43a029142f20000000010000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b0000000000000000000000009c8235dd14f1d8bf860d8004cae7ea9c98f336a300000000000000000000000000000000000000000000000000000000001460fc"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xa65abd32cf8019f5cece87fe60076b1a3fe23398cec1e552e6408041c9e0133e"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
- id: "validator-1"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "54f510991c973c79d3aebedabb7d7df4f5ad5ec9f88b45632b4eb25e374d365b"
- who: "skylenet:T-01a2bed1-a3ef-76ec-9a5d-55e8a5555859, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 18 folder 01 on #6034 (comment 8167293496), for claims 2d3f2e721725; the census (CPerezz:census-01a28342) ran the node part. The reader: vt 4 validators/threshold 3, two-of-four claim, path checks, route switch by Safe 3/7, and the 45,004.6645 USDC check all match."
  claims: "a309159179dd5c931942487564895179ee72b017d12be14359a182f2b71175d4"
---

## What happens

This Hyperlane module passes messages from Subtensor only when three of its four fixed validators sign. One token route relies on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xa65abd32cf8019f5cece87fe60076b1a3fe23398cec1e552e6408041c9e0133e) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b#code) accepts no message from Subtensor that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 964 for recipient 0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 9 reach this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not. It can get another module: 1 by a setting of the owner's. 3 more rely on it alone and are other kinds of contract: 2 by a setting of the owner's, 1 by an upgrade. 5 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,684,032.
- Routes at block 26,690,000: 0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b, 0xfdf0ce858765429a63119b4abf5aa05e893e34c5 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
