---
id: contract-4bf5bea3-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: candidate
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4bf5bea3fea4444649319fadc8c1112e1b892acf#code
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
- id: routing-safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  at: 26700000
  says: "Hyperlane's Safe acts on 6 of its owners' approvals"
  for: [notes]
- id: routing-safe-owners
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getOwners()(address[])
  is: ["0x67476b5f4f7a812b11d1b25d574376a24d3e9349", "0x3b548e88ba3259a6f45deea91449cdda5cf164b3", "0x861fc61a961f8afdf115b8de274101b9ecea2f26", "0x82950a6356316272df1928c72f5f0a44d9673c88", "0x8c9b09eb2312311bcabc4069ea2329c734e770cd", "0x29ff839f1e3322f8408a25ad29f5092d3a734779", "0x3247fc16763c340eefc1e60eda172ef9db7c96b6", "0x2f43ac3cd6a22e4ba20d3d18d116b1f9420ed84b", "0xc3e966e79ef1aa4751221f55fb8a36589c24c0ca", "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"]
  at: 26700000
  says: "that Safe has 10 owners"
  for: [notes]
- id: routing-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  at: 26700000
  says: "Hyperlane's Safe owns the default routing, so it can name another module there"
  for: [notes]
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4bf5bea3fea4444649319fadc8c1112e1b892acf']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x490056f682a417c04c08de1be0c96965182bba20'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x490056f682a417c04c08de1be0c96965182bba20'
  fn: getOwners()(address[])
  is: ["0x08aa78e6b85995e67e70f3ac6c96a458b176bfd1", "0x4127d91308cd4232b7e548c1178e46ef3d126b8b"]
  at: 26700000
  says: "the Safe has 2 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100282b340101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006de5fabc6b4663bd6bdbc064bbb183e61af1dade00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100282b340101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006de5fabc6b4663bd6bdbc064bbb183e61af1dade00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000052f66868cd110dee92a35eab6e474e24a6407588"
  at: 26700000
  says: "for a message from Coti, 0x5777ee08 hands the check to 0x52f66868"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x52f66868cd110dee92a35eab6e474e24a6407588"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100282b340101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006de5fabc6b4663bd6bdbc064bbb183e61af1dade00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004bf5bea3fea4444649319fadc8c1112e1b892acf0000000000000000000000005d9244ec6d4f6b748fdafe17fd2971098f74a329"
  at: 26700000
  says: "0x52f66868 wants one of its two modules, 0x4bf5bea3 among them"
  for: [evidence-3, what, justification]
- id: money-holds-6de5fa-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade"]
  is: "65556188540"
  at: 26700000
  says: "the route 0x6de5fabc holds 65,556.1885 USDC"
  for: [what, justification, notes]
- id: money-r1-release
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d47500000000000000000000000000000000000000000000000000000000000000c4000000000000000000000000b0a73dba15454b3f84cec0f88cfc7d88b6de59b300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003635c9adc5dea00000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from XLayer takes 1,000 ezETH out of that lockbox"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade"
  data: "0x0e72cc060000000000000000000000004bf5bea3fea4444649319fadc8c1112e1b892acf"
  from: "0x490056f682a417c04c08de1be0c96965182bba20"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade"
  data: "0x0e72cc060000000000000000000000004bf5bea3fea4444649319fadc8c1112e1b892acf"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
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
  call: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000006d48135b7584e8bf828b6e23110bc0da4252704f653e78253d34ff3cec8462c151938e9c379220812a2950f1843dc9a5b70c0ef00000052c9d28d237be2fc0839e8826d01513f829bfaa56737cfe61ed9d859d59791c061e14ea423826c62b76b031050d8ef9f3790a737c2a4fc7c48e33e2e3e6e6a6ff151c0c66555f31e5ab03c93fdce16a8cc2e89f8074faa31384da6bdb432be9c4573f34a98818b06db147d9b581a3b83e5cf292d1f6287d183bdf252ffb8e4bcdac411c", "0x030000052c00282b34000000000000000000000000ee2e85df244e32d95d9f327d7a35ba3d2d412225000000010000000000000000000000006de5fabc6b4663bd6bdbc064bbb183e61af1dade0000000000000000000000004127d91308cd4232b7e548c1178e46ef3d126b8b0000000000000000000000000000000000000000000000000000000000c7fed4"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000006d48135b7584e8bf828b6e23110bc0da4252704f653e78253d34ff3cec8462c151938e9c379220812a2950f1843dc9a5b70c0ef00000052c9d28d237be2fc0839e8826d01513f829bfaa56737cfe61ed9d859d59791c061e14ea423826c62b76b131050d8ef9f3790a737c2a4fc7c48e33e2e3e6e6a6ff151c0c66555f31e5ab03c93fdce16a8cc2e89f8074faa31384da6bdb432be9c4573f34a98818b06db147d9b581a3b83e5cf292d1f6287d183bdf252ffb8e4bcdac411c", "0x030000052c00282b34000000000000000000000000ee2e85df244e32d95d9f327d7a35ba3d2d412225000000010000000000000000000000006de5fabc6b4663bd6bdbc064bbb183e61af1dade0000000000000000000000004127d91308cd4232b7e548c1178e46ef3d126b8b0000000000000000000000000000000000000000000000000000000000c7fed4"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x094bb3ea0a79a52101afb4de5b4e1015942e7e66100e8c33b01857d55a1a7365"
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
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  is: "empty"
  says: "validator 3 has no code at the block"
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
  claims: "dca84a4b57e083179085d21a65803d9fe61265ff7f558de404bb9b1df7b84210"
---

## What happens

This Hyperlane module passes messages from other chains only when two of its three fixed validators sign. 17 token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x4bf5bea3fea4444649319fadc8c1112e1b892acf#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x094bb3ea0a79a52101afb4de5b4e1015942e7e66100e8c33b01857d55a1a7365) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade#code) accepts no message from some chains that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 2632500 for recipient 0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 25 reach this module. 17 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 17 by a setting of the owner's. 8 more rely on it alone and are other kinds of contract, 2 of them provers that pay solvers back: 2 by a setting of the owner's, 6 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Routes at block 26,690,000: 0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade, 0x07c747b0d99abe8132f771cf6d2365d19ed1ffba, 0x5c43f06ef93bb0a2cd3c0f7b832aba1f4d6575ea, 0x156722a7827426d97cd7a9f15ad523873e75b271 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: origin-chain count dropped: no check read it (#6034).
