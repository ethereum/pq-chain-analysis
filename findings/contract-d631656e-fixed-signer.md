---
id: contract-d631656e-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  code: bytecode
  code_url: https://etherscan.io/address/0xd631656ee8aa6876d53de929b4522109662aa8f1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: bytecode
checks:
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xd91389a4f36e9476bf696b0aa5c8bbef550598b0'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9"
  data: "0xde523cf3"
  is: "0x00000000000000000000000005d53dd9ac8ca38487c06ecac818ae6f6bd73278"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x05d53dd9ac8ca38487c06ecac818ae6f6bd73278"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001ca901010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000054db829cb6ef7e996fd67ad5fdd2ac28add069b900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d631656ee8aa6876d53de929b4522109662aa8f1"
  at: 26700000
  says: "for a message from chain 7337, 0x05d53dd9 hands the check to 0xd631656e"
  for: [evidence-3, what, justification]
- id: money-holds-54db82-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9"]
  is: "174580000"
  at: 26700000
  says: "the route 0x54db829c holds 174.5800 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9"
  data: "0x0e72cc06000000000000000000000000d631656ee8aa6876d53de929b4522109662aa8f1"
  from: "0xd91389a4f36e9476bf696b0aa5c8bbef550598b0"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9"
  data: "0x0e72cc06000000000000000000000000d631656ee8aa6876d53de929b4522109662aa8f1"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: code-stub
  code: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  is: contract
  bytes: 278
  says: this address holds the clone code
  for:
  - evidence-1
  - justification
  - what
- id: code-impl
  code: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  is: contract
  bytes: 4494
  says: the implementation is a contract
  for:
  - evidence-2
- id: stub-impl
  bytecode: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  has: 736c636c05c19c4b74d445480d3086659e00925f40
  says: the clone code pushes the implementation address
  for:
  - evidence-1
  - what
- id: tail
  bytecode: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  has: 0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000002d7ad75654abed2cbdf7b887f72ad1277c54abc70000000000000000000000007f505c5e602d52b54bc45a71a443752d40b70329000000000000000000000000bb4b520688e978f4b74c080db2b9c87c41eb3ef200000000000000000000000000000000000000000000000000000000000000c0
  says: the clone tail encodes the validators and threshold
  for:
  - evidence-1
  - what
- id: vt
  call: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x2d7ad75654abed2cbdf7b887f72ad1277c54abc7'
    - '0x7f505c5e602d52b54bc45a71a443752d40b70329'
    - '0xbb4b520688e978f4b74c080db2b9c87c41eb3ef2'
  - 2
  says: validatorsAndThreshold returns the fixed validators and threshold
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  fn: moduleType()(uint8)
  is: 4
  says: the ISM reports its module type
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  has: 6020604051602081039080840390855afa15
  says: the implementation calls ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  bytecode: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
- id: noupgrade
  selector: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - upgradeable
- id: no1271
  selector: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: owner-call
  call: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - upgradeable
- id: verify-revert
  call: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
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
  - '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  is: '0'
  says: the ISM holds no ETH at the block
  for:
  - notes
- id: v1
  code: '0x2d7ad75654abed2cbdf7b887f72ad1277c54abc7'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
- id: v2
  code: '0x7f505c5e602d52b54bc45a71a443752d40b70329'
  is: empty
  says: validator 2 has no code at the block
  for:
  - notes
- id: v3
  code: '0xbb4b520688e978f4b74c080db2b9c87c41eb3ef2'
  is: empty
  says: validator 3 has no code at the block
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
- who: r-d631656e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Hyperlane merkle-root multisig ISM clone 0xd631656ee8aa6876d53de929b4522109662aa8f1: three
    validators with threshold 2 are fixed in the clone''s code tail and returned by validatorsAndThreshold; moduleType
    is 4. The implementation calls ecrecover and checks !threshold; it has no owner, setValidators, upgradeTo or
    ERC-1271 selector, and the clone answers no owner call. All validators have no code at the block; the ISM holds
    0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: relayers submit messages and cannot make
    validators whose accounts take real code vouch. Impact liveness: with 2 validators unable to sign, delivery
    stops. Refuter r-d631656e agreed with no objection; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm three validators with threshold 2 fixed in the clone, ECDSA-only verify, no setter/owner/upgrade/ERC-1271, and empty validator code; PQ-17 unfixed third-party fits."
  claims: "da4eb43fd38102aa7a1a7ffe8229f9454740c24751f7388aa19b8029cd40b18c"
- who: "skylenet:T-01a2bf16-75a5-750a-9101-17ab179dd4f3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks match: clone embeds impl 0x6c636c05 with 3 validators/2 threshold, 6 reach (5 token + 1 other), owner 0xd913 plain key."
  claims: "d5d0a8215dc70d8df31f2dfece4fa4033a068171626e4bc12ec238eb8de3d2b5"
---

## What happens

This Hyperlane module passes messages from other chains only when two of its three fixed validators sign. Five token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The clone](https://etherscan.io/address/0xd631656ee8aa6876d53de929b4522109662aa8f1#code) embeds implementation 0x6c636c05 and a tail that returns 3 validators with threshold 2.
- [The implementation](https://etherscan.io/address/0x6c636c05c19c4b74d445480d3086659e00925f40#code) calls ecrecover and checks !threshold; it has no owner, setter, upgrade or ERC-1271 selector.
- [A contract that relies on it](https://etherscan.io/address/0x54db829cb6ef7e996fd67ad5fdd2ac28add069b9#code) accepts no message from some chains that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The 278-byte code at 0xd631656ee8aa6876d53de929b4522109662aa8f1 is a Hyperlane MetaProxy: a 54-byte prefix pushes implementation 0x6c636c05c19c4b74d445480d3086659e00925f40 and delegatecalls it with the call's calldata and the code tail appended. The tail is abi.encode(address[] validators, uint8 threshold) plus its own length; validatorsAndThreshold returns 3 validators and threshold 2, and moduleType() is 4. The implementation (4494 bytes) carries verify(bytes,bytes) 0xf7e83aee, the ecrecover pattern, and the !threshold revert string; it has no owner, setValidators, upgradeTo or ERC-1271 selector. The validators have no code at the block; the clone holds 0 ETH.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 6 reach this module. 5 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 5 by a setting of the owner's. 1 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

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
