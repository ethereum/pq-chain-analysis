---
id: contract-a5987653-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if this module's one validator takes real code"
status: confirmed
severity: HIGH
justification: "If its one validator takes real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  code: bytecode
  code_url: https://etherscan.io/address/0xa598765309cb7b463b287f92aa6ee89e0e6781aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before its validator moves to real code."
evidence_level: bytecode
checks:
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0x124f5438467d5d685bf3c54ecf13b1a535062f72'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x681fed0bb621e9f4654623b0ed621ccb164e878e"
  data: "0xde523cf3"
  is: "0x00000000000000000000000076556325692034ac9a468d695bf30355e1092b96"
  at: 26700000
  says: "the route names a module itself, and it is the Mailbox's default one"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0xac866b5a8119324e2b2ee5464973874dd534efca"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000076556325692034ac9a468d695bf30355e1092b96"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x76556325692034ac9a468d695bf30355e1092b96"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000dad010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000681fed0bb621e9f4654623b0ed621ccb164e878e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b74114b7b270d9057ab7ff5e0ab94b5741028244"
  at: 26700000
  says: "for a message from chain 3501, 0x76556325 hands the check to 0xb74114b7"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0xb74114b7b270d9057ab7ff5e0ab94b5741028244"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000dad010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000681fed0bb621e9f4654623b0ed621ccb164e878e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a598765309cb7b463b287f92aa6ee89e0e6781aa000000000000000000000000f38274a3aac5059c1c2249b7cdf00730839b7c69"
  at: 26700000
  says: "0xb74114b7 wants one of its two modules, 0xa5987653 among them"
  for: [evidence-3, what, justification]
- id: money-holds-681fed-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x681fed0bb621e9f4654623b0ed621ccb164e878e"]
  is: "2509410100"
  at: 26700000
  says: "the route 0x681fed0b holds 2,509.4101 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x681fed0bb621e9f4654623b0ed621ccb164e878e"
  data: "0x0e72cc06000000000000000000000000a598765309cb7b463b287f92aa6ee89e0e6781aa"
  from: "0x124f5438467d5d685bf3c54ecf13b1a535062f72"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x681fed0bb621e9f4654623b0ed621ccb164e878e"
  data: "0x0e72cc06000000000000000000000000a598765309cb7b463b287f92aa6ee89e0e6781aa"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: code-stub
  code: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  is: contract
  bytes: 214
  says: this address holds the clone code
  for:
  - evidence-1
  - justification
  - what
- id: code-impl
  code: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  is: contract
  bytes: 3346
  says: the implementation is a contract
  for:
  - evidence-2
- id: stub-impl
  bytecode: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  has: 730563e85803c0fafee1e9890c058aeb903bfcc417
  says: the clone code pushes the implementation address
  for:
  - evidence-1
  - what
- id: tail
  bytecode: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  has: 00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000022813ac6784460ab632dc500aaf84764c298a8060000000000000000000000000000000000000000000000000000000000000080
  says: the clone tail encodes the validators and threshold
  for:
  - evidence-1
  - what
- id: vt
  call: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x22813ac6784460ab632dc500aaf84764c298a806'
  - 1
  says: validatorsAndThreshold returns the fixed validators and threshold
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  fn: moduleType()(uint8)
  is: 5
  says: the ISM reports its module type
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  has: 6020604051602081039080840390855afa15
  says: the implementation calls ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  bytecode: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
- id: noupgrade
  selector: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - upgradeable
- id: no1271
  selector: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: owner-call
  call: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - upgradeable
- id: verify-revert
  call: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  fn: verify(bytes,bytes)(bool)
  args:
  - 0x
  - 0x
  reverts: true
  says: verify rejects empty metadata and message
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  is: '0'
  says: the ISM holds no ETH at the block
  for:
  - notes
- id: v1
  code: '0x22813ac6784460ab632dc500aaf84764c298a806'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-a5987653, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Hyperlane message-id multisig ISM clone 0xa598765309cb7b463b287f92aa6ee89e0e6781aa: one
    validator 0x22813ac6 with threshold 1 are fixed in the clone''s code tail and returned by validatorsAndThreshold;
    moduleType is 5. The implementation calls ecrecover and checks !threshold; it has no owner, setValidators, upgradeTo
    or ERC-1271 selector, and the clone answers no owner call. All validators have no code at the block; the ISM
    holds 0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: relayers submit messages and cannot
    make validators whose accounts take real code vouch. Impact liveness: with 1 validators unable to sign, delivery
    stops. Refuter r-a5987653 agreed with no objection; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm one validator 0x22813ac6 with threshold 1 fixed in the clone, ECDSA-only verify, no setter/owner/upgrade/ERC-1271, and empty validator code; PQ-17 unfixed third-party fits."
  claims: "3e1c905cadae84bc8b583bd94d976e22387d92771927bd7b1e7940ddcf15fad0"
- who: "skylenet:T-01a2bf16-6628-7608-8329-4e03ceb26090, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 /home/user/workspace/.amp/in/orb-backup/reader.py {prompt} {folder}: Claims match checks: one validator threshold 1, MetaProxy tail, route tree 1-of-2, owner switch."
  claims: "9b530a92abb363a1ff0980f814d40a7f53cb25b11fa3a2a7f045887095f9b6de"
---

## What happens

This Hyperlane module passes messages from other chains only when its one fixed validator signs. Three token routes rely on it alone. If it takes real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The clone](https://etherscan.io/address/0xa598765309cb7b463b287f92aa6ee89e0e6781aa#code) embeds implementation 0x0563e858 and a tail that returns validator 0x22813ac6 with threshold 1.
- [The implementation](https://etherscan.io/address/0x0563e85803c0fafee1e9890c058aeb903bfcc417#code) calls ecrecover and checks !threshold; it has no owner, setter, upgrade or ERC-1271 selector.
- [A contract that relies on it](https://etherscan.io/address/0x681fed0bb621e9f4654623b0ed621ccb164e878e#code) accepts no message from some chains that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The 214-byte code at 0xa598765309cb7b463b287f92aa6ee89e0e6781aa is a Hyperlane MetaProxy: a 54-byte prefix pushes implementation 0x0563e85803c0fafee1e9890c058aeb903bfcc417 and delegatecalls it with the call's calldata and the code tail appended. The tail is abi.encode(address[] validators, uint8 threshold) plus its own length; validatorsAndThreshold returns 1 validators and threshold 1, and moduleType() is 5. The implementation (3346 bytes) carries verify(bytes,bytes) 0xf7e83aee, the ecrecover pattern, and the !threshold revert string; it has no owner, setValidators, upgradeTo or ERC-1271 selector. The validators have no code at the block; the clone holds 0 ETH.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 3 reach this module. 3 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 3 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and verify recovers with ecrecover.
- Ruled out: A validator setter or upgrade: no owner, setValidators or upgradeTo selector exists in the implementation, and the clone has no owner call.
- Ruled out: A set not fixed: validatorsAndThreshold decodes the clone tail, which is part of the code at this address.
- Ruled out: Locked funds: the ISM holds no ETH or priced tokens and only verifies messages.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: origin-chain count dropped: no check read it (#6034).
