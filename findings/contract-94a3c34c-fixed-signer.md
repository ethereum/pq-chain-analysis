---
id: contract-94a3c34c-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of two fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If both validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x94a3c34c780c17b2437f34e9b9115989f639414c#code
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
  args: ['0x94a3c34c780c17b2437f34e9b9115989f639414c']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getOwners()(address[])
  is: ["0x0241e41c3a6e1c7e322b976db22a3eb2adef4bcc", "0xec8f3975cf04eba38bcf51f3297667abc992c40e", "0x7111434ab5018d4db90e8b1e214d44ad537e5870", "0xa724796812276dddf1dc65df91e11c1933a72371", "0xfaff23c643c89f6c8f2abe3d08e207591af93d1c"]
  at: 26700000
  says: "the Safe has 5 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a09c22474a13b5299050b92d489fbc930954678c"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xa09c22474a13b5299050b92d489fbc930954678c"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f26ac5ddb952780bba074cd631daba765f4dfa300000000000000000000000030eb43ab6d2f47cf580bb5434dc72858adc85cd3"
  at: 26700000
  says: "0xa09c2247 wants two of its two modules, 0x30eb43ab among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000021b95dd78589450712d1acf323f89d47c65dbdde"
  at: 26700000
  says: "for a message from Base, 0x30eb43ab hands the check to 0x21b95dd7"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x21b95dd78589450712d1acf323f89d47c65dbdde"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c000000000000000000000000ba901d36de0c5ee5baff3cf2e94c1d087b5bb675"
  at: 26700000
  says: "0x21b95dd7 wants one of its two modules, 0x94a3c34c among them"
  for: [evidence-3, what, justification]
- id: money-lockbox
  call: "0x3b50805453023a91a8bf641e279401a0b23fa6f9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd8b543feac4eecef5a46a926e10d6f4a72de6fe0"]
  is: "7648642075673971560629039"
  at: 26700000
  says: "the lockbox this contract pays from holds 7.6 million REZ"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0x0e72cc0600000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0x0e72cc0600000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x25ba4ee5268cbfb8d69bac531aa10368778702bd", "0x9ec803b503e9c7d2611e231521ef3fde73f7a21c"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  has: "00000000000000000000000025ba4ee5268cbfb8d69bac531aa10368778702bd0000000000000000000000009ec803b503e9c7d2611e231521ef3fde73f7a21c"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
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
  call: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000019dc38aeae620380430c200a6e990d5af5480117d3c1524dff783106818d0315286fcef6094e5abb20863cbd8db3f167a799d1dd00225efa303ee53dd52448f3923ac8f847be2400be094553fd40f2eefa189e8850f5cae57af65dfe4b399166f54c9e64a3bd25273ce565401fb23138fc010b655cae038c1c", "0x0300225f2e00002105000000000000000000000000f4eae2f139d8032b8410fef46f6873cd71a0fd7600000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a8000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c00000000000000000000000000000000000000000000050ee8f8048b8ce3f5cf"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000019dc38aeae620380430c200a6e990d5af5480117d3c1524dff783106818d0315286fcef6094e5abb20863cbd8db3f167a799d1dd00225efa303ee53dd52448f3923ac8f847be2400be094553fd40f2eefa189e8850f5cae57af65dfe4b399166f44c9e64a3bd25273ce565401fb23138fc010b655cae038c1c", "0x0300225f2e00002105000000000000000000000000f4eae2f139d8032b8410fef46f6873cd71a0fd7600000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a8000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c00000000000000000000000000000000000000000000050ee8f8048b8ce3f5cf"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x8810211d6e92235445fdf1227e3688b0500fda610f3d70766483f2baa6eb31fd"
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
  code: "0x25ba4ee5268cbfb8d69bac531aa10368778702bd"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x9ec803b503e9c7d2611e231521ef3fde73f7a21c"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0xc32848c38dd5a5098cd53d33e425c1013a4e06a8'
  fn: interchainSecurityModule()(address)
  is: '0xa09c22474a13b5299050b92d489fbc930954678c'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0xa09c22474a13b5299050b92d489fbc930954678c'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300225f2e00002105000000000000000000000000f4eae2f139d8032b8410fef46f6873cd71a0fd7600000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a8000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c00000000000000000000000000000000000000000000050ee8f8048b8ce3f5cf'
  is:
  - - '0x0f26ac5ddb952780bba074cd631daba765f4dfa3'
    - '0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3'
  - 2
  says: the module's tree includes 0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3 for this origin
  for:
  - notes
- id: route-step-2
  call: '0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3'
  fn: route(bytes)(address)
  args:
  - '0x0300225f2e00002105000000000000000000000000f4eae2f139d8032b8410fef46f6873cd71a0fd7600000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a8000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c00000000000000000000000000000000000000000000050ee8f8048b8ce3f5cf'
  is: '0x21b95dd78589450712d1acf323f89d47c65dbdde'
  says: the routing module sends this origin to 0x21b95dd78589450712d1acf323f89d47c65dbdde
  for:
  - notes
- id: route-step-3
  call: '0x21b95dd78589450712d1acf323f89d47c65dbdde'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300225f2e00002105000000000000000000000000f4eae2f139d8032b8410fef46f6873cd71a0fd7600000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a8000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c00000000000000000000000000000000000000000000050ee8f8048b8ce3f5cf'
  is:
  - - '0x94a3c34c780c17b2437f34e9b9115989f639414c'
    - '0xba901d36de0c5ee5baff3cf2e94c1d087b5bb675'
  - 1
  says: the module's tree includes 0x94a3c34c780c17b2437f34e9b9115989f639414c for this origin
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: two validators and threshold one are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route path checks name it at the block."
  claims: "19ece62c3006e696fba501a4f4b139c205b8ef3076866d1560eeaf6585725d03"
- who: "skylenet:T-01a2bf16-6628-7608-8329-4e03ceb26090, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 21 folder 06 on #6034 (comment 8169036985), for claims 58004018a62a; the census (CPerezz:census-01a28342) ran the node part. The reader: 2 validators/1-of-2, route tree, 10 routes, Safe 3-of-5 threshold and owners read, 7.6M REZ lockbox."
  claims: "7512b5097f99b24d2c7e4a80fdae1279ba3a0255fdadfa24c2b4c575fa527c74"
---

## What happens

This Hyperlane module passes messages from Base only when one of its two fixed validators signs. Ten token routes rely on it alone. If both take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x94a3c34c780c17b2437f34e9b9115989f639414c#code) returns two validators and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x8810211d6e92235445fdf1227e3688b0500fda610f3d70766483f2baa6eb31fd) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xc32848c38dd5a5098cd53d33e425c1013a4e06a8#code) accepts no message from Base that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 8453 for recipient 0xc32848c38dd5a5098cd53d33e425c1013a4e06a8. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 10 reach this module. 10 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 10 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,648,230.

- Route check: Routes naming it at the block: HypXERC20Lockbox 0xc32848c38dd5a5098cd53d33e425c1013a4e06a8. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
