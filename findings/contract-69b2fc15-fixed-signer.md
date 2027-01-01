---
id: contract-69b2fc15-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if one of two fixed validators takes real code"
status: confirmed
severity: HIGH
justification: "If one of two validators takes real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f#code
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
action: "Switch every contract that relies on this module to one with other validators before one moves to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-proposer
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b']
  is: 'true'
  at: 26700000
  says: "a Safe may schedule the change in the timelock that owns the route"
  for: [justification, action, notes]
- id: actor-executor
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63', '0x0000000000000000000000000000000000000000']
  is: 'true'
  at: 26700000
  says: "anyone may execute it after the delay"
  for: [justification, action, notes]
- id: actor-delay
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: getMinDelay()(uint256)
  is: '86400'
  at: 26700000
  says: "the timelock's delay, 24 hours"
  for: [justification, action, notes]
- id: actor-safe-threshold
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the proposer is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-safe-owners
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getOwners()(address[])
  is: ["0x6c3c260e03f12cf3996f511cdc6f6871c429c613", "0xe8ee742a454a5ea53c19b3e68790ee602be2e17b", "0xe94af0a0c085d40a2a2e7e928ebdd5600181495c"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000e3010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  at: 26700000
  says: "0xe6896bbb wants two of its two modules, 0xcb0407ec among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000e3010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000069b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  at: 26700000
  says: "for a message from Prom, 0xcb0407ec hands the check to 0x69b2fc15"
  for: [evidence-3, what, justification]
- id: money-holds-ba18df-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xba18df45758a09647f1902a06807844ea5dd47b4"]
  is: "90147586125"
  at: 26700000
  says: "the route 0xba18df45 holds 90,147.5861 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc0600000000000000000000000069b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  from: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc0600000000000000000000000069b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xf0f07c7be1cf6ee577c9a71f042a4b59106b94cb", "0x967e0b3bd10d9b7765a2d434f660511aa912b78d"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  has: "000000000000000000000000f0f07c7be1cf6ee577c9a71f042a4b59106b94cb000000000000000000000000967e0b3bd10d9b7765a2d434f660511aa912b78d"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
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
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000f147bbd944c610f86dae6c7668497d22932c1e4a250912fb5c11a158ab8d16e96c8a5322f3bec0ad26861fc542b326ffa291a8ce0000285c4d7aa64c01831c2cb35ffd6e9b46d5e0f7231b109480982d67b8076bb2846dae6d572c584a0c360c0e264e8b1e9980ef3e270d412a73c9ee076e482c993c31a71b02161165521de89aa4c618e32e97cf6e500dad3181844b1810802e0e5045b84a3c59ba6975cf62cdbbe4c18e6bfbfc75f1cbe1a6bb7d49363a4644a4a031d9f21b", "0x030000285c000000e30000000000000000000000007e942605b5028e3b751dbb5ef8afc5cf85a5a7ed00000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4000000000000000000000000d7c6dab96fce04c20e25288231d552ca3ef7339e00000000000000000000000000000000000000000000000000000000082a7440"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000f147bbd944c610f86dae6c7668497d22932c1e4a250912fb5c11a158ab8d16e96c8a5322f3bec0ad26861fc542b326ffa291a8ce0000285c4d7aa64c01831c2cb35ffd6e9b46d5e0f7231b109480982d67b8076bb2846dae6d572c584a0c360c0f264e8b1e9980ef3e270d412a73c9ee076e482c993c31a71b02161165521de89aa4c618e32e97cf6e500dad3181844b1810802e0e5045b84a3c59ba6975cf62cdbbe4c18e6bfbfc75f1cbe1a6bb7d49363a4644a4a031d9f21b", "0x030000285c000000e30000000000000000000000007e942605b5028e3b751dbb5ef8afc5cf85a5a7ed00000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4000000000000000000000000d7c6dab96fce04c20e25288231d552ca3ef7339e00000000000000000000000000000000000000000000000000000000082a7440"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x2d3c5bd8c23110a1b72ab5715e1e789445017a9413b13653f6a6f62f7391d432"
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
  code: "0xf0f07c7be1cf6ee577c9a71f042a4b59106b94cb"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x967e0b3bd10d9b7765a2d434f660511aa912b78d"
  is: "empty"
  says: "validator 2 has no code at the block"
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
  claims: "da94a24e6287df67b14635c5556d375ff9d9e1e7532b8c0c8d63835bf3deb1fd"
- who: "skylenet:T-01a2bed1-a3ef-76ec-9a5d-55e8a5555859, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 18 folder 11 on #6034 (comment 8167293496), for claims ad1e1ef7e5da; the census (CPerezz:census-01a28342) ran the node part. The reader: vt 2/threshold 2, path checks, timelock route switch (Safe 2/3, open executor role, 24 h delay), money check match."
  claims: "b3d2fe474197714077ee9d20496ed933d6279ca1adafc106fa0e4f27765e1a83"
---

## What happens

This Hyperlane module passes messages from Prom only when both its fixed validators sign. Two token routes rely on it alone. If one takes real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f#code) returns two validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x2d3c5bd8c23110a1b72ab5715e1e789445017a9413b13653f6a6f62f7391d432) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xba18df45758a09647f1902a06807844ea5dd47b4#code) accepts no message from Prom that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 227 for recipient 0xba18df45758a09647f1902a06807844ea5dd47b4. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-ba18df45-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module. 2 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 2 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,527.
- Routes at block 26,690,000: 0xba18df45758a09647f1902a06807844ea5dd47b4 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
