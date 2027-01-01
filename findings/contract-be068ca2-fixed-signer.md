---
id: contract-be068ca2-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbe068ca2bcb1245466af900bb18cd966d9122544#code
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
evidence_level: bytecode
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbe068ca2bcb1245466af900bb18cd966d9122544']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/a1fcd51bcb1eaa72a80526e87ab157d94b43aac9/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x776b950df1a85876b2f93b99b23c8ba1ea620c7a'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x776b950df1a85876b2f93b99b23c8ba1ea620c7a'
  fn: getOwners()(address[])
  is: ["0x6f17201f241231f183ce52212e4c47b009036421", "0x67ad58c203ceb0f39026270d920cc0f29eb4ee91", "0xde2552948aacb82dca7a04affbcb1b8e3c97d590"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x56eea450ab5393fc0fffe283f3846448778daeb3"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the contract names no module of its own, so the Mailbox's default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0x1af21f438a551bb56d6edeaf6a7932107788fb23"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000b4700630ae7f24882a8655b011f373844d744e41"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xb4700630ae7f24882a8655b011f373844d744e41"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000076201010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000056eea450ab5393fc0fffe283f3846448778daeb300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e6541deeaefc0f30fb6cf2d12ec9e7b872893d0b"
  at: 26700000
  says: "for a message from chain 1890, 0xb4700630 hands the check to 0xe6541dee"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0xe6541deeaefc0f30fb6cf2d12ec9e7b872893d0b"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000076201010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000056eea450ab5393fc0fffe283f3846448778daeb300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000be068ca2bcb1245466af900bb18cd966d9122544000000000000000000000000e4d0ab94779a5fb3c053e2d64f4e43bd05870e12"
  at: 26700000
  says: "0xe6541dee wants two of its two modules, 0xbe068ca2 among them"
  for: [evidence-3, what, justification]
- id: route-switch
  call: "0x56eea450ab5393fc0fffe283f3846448778daeb3"
  data: "0x0e72cc06000000000000000000000000be068ca2bcb1245466af900bb18cd966d9122544"
  from: "0x776b950df1a85876b2f93b99b23c8ba1ea620c7a"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x56eea450ab5393fc0fffe283f3846448778daeb3"
  data: "0x0e72cc06000000000000000000000000be068ca2bcb1245466af900bb18cd966d9122544"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: "vt"
  call: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x41b89bb1d918e2e508304d4a5629f0c603e2b917", "0x5b831964488915ac4fb6ccba10b61c3f131cf7ef", "0x85988f5c4d6f0caa656f3ceeb3e23d63a5ca5960"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  has: "734d05576a8c5b9b1a68ca945694b3fd04822e379c"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  has: "00000000000000000000000041b89bb1d918e2e508304d4a5629f0c603e2b9170000000000000000000000005b831964488915ac4fb6ccba10b61c3f131cf7ef00000000000000000000000085988f5c4d6f0caa656f3ceeb3e23d63a5ca5960"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "recover"
  bytecode: "0x4d05576a8c5b9b1a68ca945694b3fd04822e379c"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - what
  - justification
- id: "threshold"
  bytecode: "0x4d05576a8c5b9b1a68ca945694b3fd04822e379c"
  has: "217468726573686f6c64"
  says: "the implementation carries the \"!threshold\" refusal"
  for:
  - what
  - justification
- id: "no-1271"
  selector: "0x4d05576a8c5b9b1a68ca945694b3fd04822e379c"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the implementation never asks a validator through ERC-1271"
  for:
  - what
  - notes
- id: "no-setter"
  selector: "0x4d05576a8c5b9b1a68ca945694b3fd04822e379c"
  fn: "setValidatorsAndThreshold(address[],uint8)"
  absent: true
  says: "the implementation has no validator setter"
  for:
  - what
  - upgradeable
- id: "real"
  call: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c87ae8d6ca679fad0e22aa046b30004a4a1ddbf7737fbea1634c9f915d4017e6a18d8fb0a4a5a5e777f9b57d6813ae51e4d0d10d00000001c174b4df88c826a15f86dadbc43fd635d75d35ebc23c8be820a0dfa0a64aed3b4dece514cd5f163017ca4cf429d3c2a5a1e14c1224a15feb80c25a656179ffd41ccb10110d125ed031d434bf3f4a509ba3390811be779c8932065671c971303aa359b8340e4fae37e2c6d0ee0bd43a5659eb66f72fbf9b8d0b2c10f0502ff9342b1b", "0x0300000001000007620000000000000000000000002df2c5961fedb1251f4135d55fb4c0241b5e17a60000000100000000000000000000000056eea450ab5393fc0fffe283f3846448778daeb3000000000000000000000000231ba80a64af1a355763f02d4bbb56d6884de78500000000000000000000000000000000000000000000000000000000000f4240"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xbe068ca2bcb1245466af900bb18cd966d9122544"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c87ae8d6ca679fad0e22aa046b30004a4a1ddbf7737fbea1634c9f915d4017e6a18d8fb0a4a5a5e777f9b57d6813ae51e4d0d10d00000001c174b4df88c826a15f86dadbc43fd635d75d35ebc23c8be820a0dfa0a64aed3b4dece514cd5f163016ca4cf429d3c2a5a1e14c1224a15feb80c25a656179ffd41ccb10110d125ed031d434bf3f4a509ba3390811be779c8932065671c971303aa359b8340e4fae37e2c6d0ee0bd43a5659eb66f72fbf9b8d0b2c10f0502ff9342b1b", "0x0300000001000007620000000000000000000000002df2c5961fedb1251f4135d55fb4c0241b5e17a60000000100000000000000000000000056eea450ab5393fc0fffe283f3846448778daeb3000000000000000000000000231ba80a64af1a355763f02d4bbb56d6884de78500000000000000000000000000000000000000000000000000000000000f4240"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x481dee157afe1981fd97aa2f6bd62dd6e954eedbe7ecca6525652f95dcd0370a"
  to: "0x1af21f438a551bb56d6edeaf6a7932107788fb23"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "validator-1"
  code: "0x41b89bb1d918e2e508304d4a5629f0c603e2b917"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x5b831964488915ac4fb6ccba10b61c3f131cf7ef"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x85988f5c4d6f0caa656f3ceeb3e23d63a5ca5960"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0x6eaad0a1ca4f82f2b69d532ce0b2c441cc1a984e'
  fn: interchainSecurityModule()(address)
  is: '0xb4700630ae7f24882a8655b011f373844d744e41'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0xb4700630ae7f24882a8655b011f373844d744e41'
  fn: route(bytes)(address)
  args:
  - '0x0300000000000007620000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000006eaad0a1ca4f82f2b69d532ce0b2c441cc1a984e'
  is: '0xe6541deeaefc0f30fb6cf2d12ec9e7b872893d0b'
  says: the routing module sends this origin to 0xe6541deeaefc0f30fb6cf2d12ec9e7b872893d0b
  for:
  - notes
- id: route-step-2
  call: '0xe6541deeaefc0f30fb6cf2d12ec9e7b872893d0b'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000000000007620000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000006eaad0a1ca4f82f2b69d532ce0b2c441cc1a984e'
  is:
  - - '0xbe068ca2bcb1245466af900bb18cd966d9122544'
    - '0xe4d0ab94779a5fb3c053e2d64f4e43bd05870e12'
  - 2
  says: the module's tree includes 0xbe068ca2bcb1245466af900bb18cd966d9122544 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "f2aa60a234735ad5a46ff07de03785e43a684d3ebd682116d28a7dd09bbe618e"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 10 folder 20 on #6034 (comment 8165540534), for claims af91e6524775; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match 2/3 threshold, default route path, Safe owner and delivered message."
  claims: "0fa36d6e0093ea56c5064b0f4b73c6df92bf5954a93587ba8bfed74a40e3ae76"
---

## What happens

This Hyperlane module passes messages from chain 1890 only when two of its three fixed validators sign. Two token routes rely on it alone. If two take real code, tokens sent through them are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xbe068ca2bcb1245466af900bb18cd966d9122544#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x481dee157afe1981fd97aa2f6bd62dd6e954eedbe7ecca6525652f95dcd0370a) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A token route that relies on it](https://etherscan.io/address/0x56eea450ab5393fc0fffe283f3846448778daeb3#code) accepts no message from chain 1890 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x4d05576a8c5b9b1a68ca945694b3fd04822e379c (unverified; read from bytecode and calls) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and refuses with "!threshold" when one matches no listed validator. An empty answer from ecrecover is refused as an invalid signature. Who sends: verify is a view that any contract or account can call; a relayer delivers the messages; the recipient is who loses. The message re-run here came from domain 1890 for recipient 0x56eea450ab5393fc0fffe283f3846448778daeb3. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 3 reach this module. 2 are token routes that can't pass a message once these validators are gone, counted by design, empty or not: 0x56eea450, 0xfd667438. The owner of each can name another module in one call. 1 more rely on it alone: 1 can switch by its own setting. So most can be switched only by a live owner whom users can't make act: HIGH (the census on #6011 and #6118). The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xbe068ca2bcb1245466af900bb18cd966d9122544: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,133,521.

- Route check: Routes naming it at the block: TestRecipient 0x6eaad0a1ca4f82f2b69d532ce0b2c441cc1a984e. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
