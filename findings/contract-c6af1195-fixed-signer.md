---
id: contract-c6af1195-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if four of seven fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If four of seven validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  code: bytecode
  code_url: https://etherscan.io/address/0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20#code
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
- id: actor-threshold
  call: '0xde94dd1289dbde810b46b8ea46068178d52dc68a'
  fn: numConfirmationsRequired()(uint256)
  is: '5'
  at: 26700000
  says: "the owner is a multisig wallet that acts on 5 confirmations, given by direct calls"
  for: [justification, action, notes]
- id: actor-owners
  call: '0xde94dd1289dbde810b46b8ea46068178d52dc68a'
  fn: getOwners()(address[])
  is: ["0x4962a685ce08804281ada0cdaf2306e9423ad6d4", "0x6238818c8bb8dd3fb5d9f961f686fbd81de7938f", "0xc61ddb3ca3960f875d487bed39cc17c71e0df960", "0xcbc304a0eb13c570ed6b482477bde8e40837418a", "0xc96daf36133c3c2492f21aa2a92c287815a1aa9e", "0xef7f6e45b9e786196fda901bedae705191957d1b", "0x34cbbdaadd84ee9de39c009f32dddd556c4bae37", "0xdae98eeb1709b899e8cab4b118e71e1d8a95ed25"]
  at: 26700000
  says: "the multisig has 8 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0x45767896a25d8020b8f1a7191a4eef516ca885f4"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000041ae9c3a746101f38f1521fc9e77260f6448cf01"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x41ae9c3a746101f38f1521fc9e77260f6448cf01"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000012f174a087aca588acdc6a0786d00b0c328dc998000000000000000000000000172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  at: 26700000
  says: "0x41ae9c3a wants two of its two modules, 0x172c88d6 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000034c588eaf4cca882ebbc70de21ea84a7e7bc5cfd"
  at: 26700000
  says: "for a message from chain 14508, 0x172c88d6 hands the check to 0x34c588ea"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x34c588eaf4cca882ebbc70de21ea84a7e7bc5cfd"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a3c30a4979efdb489642a0a11d1bc527e01857d8000000000000000000000000c6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  at: 26700000
  says: "0x34c588ea wants one of its two modules, 0xc6af1195 among them"
  for: [evidence-3, what, justification]
- id: money-holds-3e911c
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"]
  is: "1000003"
  at: 26700000
  says: "the route 0x3e911cb1 holds 1 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"
  data: "0x0e72cc06000000000000000000000000c6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  from: "0xde94dd1289dbde810b46b8ea46068178d52dc68a"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"
  data: "0x0e72cc06000000000000000000000000c6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: code-stub
  code: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  is: contract
  bytes: 406
  says: this address holds the clone code
  for:
  - evidence-1
  - justification
  - what
- id: code-impl
  code: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  is: contract
  bytes: 3425
  says: the implementation is a contract
  for:
  - evidence-2
- id: stub-impl
  bytecode: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  has: 736580bd05a5eb816440020a42c97eff49cd54f982
  says: the clone code pushes the implementation address
  for:
  - evidence-1
  - what
- id: tail
  bytecode: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  has: 000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000007000000000000000000000000268c371c56d806cf9705dd806ba0f995d4e549990000000000000000000000002c5837df8bdd96acc01fa5d787996a2bec6f9a080000000000000000000000004c628300aff35103e094aac686db47fb1386135c0000000000000000000000008be84b0d7566e0fcc668925da3e516b75caff0e1000000000000000000000000acd8a29b5ac6a20816f1c3cbbbc08faec18b8512000000000000000000000000b1dcc7b7d9a3b9a51132f1b30bc8456e64019da1000000000000000000000000f79ea6dcc3ed7c213b35d140afd9bd91ac24100b0000000000000000000000000000000000000000000000000000000000000140
  says: the clone tail encodes the validators and threshold
  for:
  - evidence-1
  - what
- id: vt
  call: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x268c371c56d806cf9705dd806ba0f995d4e54999'
    - '0x2c5837df8bdd96acc01fa5d787996a2bec6f9a08'
    - '0x4c628300aff35103e094aac686db47fb1386135c'
    - '0x8be84b0d7566e0fcc668925da3e516b75caff0e1'
    - '0xacd8a29b5ac6a20816f1c3cbbbc08faec18b8512'
    - '0xb1dcc7b7d9a3b9a51132f1b30bc8456e64019da1'
    - '0xf79ea6dcc3ed7c213b35d140afd9bd91ac24100b'
  - 4
  says: validatorsAndThreshold returns the fixed validators and threshold
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  fn: moduleType()(uint8)
  is: 5
  says: the ISM reports its module type
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  has: 60015afa15
  says: the implementation calls ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  bytecode: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
- id: noupgrade
  selector: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - upgradeable
- id: no1271
  selector: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: owner-call
  call: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - upgradeable
- id: verify-revert
  call: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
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
  - '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  is: '0'
  says: the ISM holds no ETH at the block
  for:
  - notes
- id: v1
  code: '0x268c371c56d806cf9705dd806ba0f995d4e54999'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
- id: v2
  code: '0x2c5837df8bdd96acc01fa5d787996a2bec6f9a08'
  is: empty
  says: validator 2 has no code at the block
  for:
  - notes
- id: v3
  code: '0x4c628300aff35103e094aac686db47fb1386135c'
  is: empty
  says: validator 3 has no code at the block
  for:
  - notes
- id: v4
  code: '0x8be84b0d7566e0fcc668925da3e516b75caff0e1'
  is: empty
  says: validator 4 has no code at the block
  for:
  - notes
- id: v5
  code: '0xacd8a29b5ac6a20816f1c3cbbbc08faec18b8512'
  is: empty
  says: validator 5 has no code at the block
  for:
  - notes
- id: v6
  code: '0xb1dcc7b7d9a3b9a51132f1b30bc8456e64019da1'
  is: empty
  says: validator 6 has no code at the block
  for:
  - notes
- id: v7
  code: '0xf79ea6dcc3ed7c213b35d140afd9bd91ac24100b'
  is: empty
  says: validator 7 has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-c6af1195, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Hyperlane message-id multisig ISM clone 0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20: seven
    validators with threshold 4 are fixed in the clone''s code tail and returned by validatorsAndThreshold; moduleType
    is 5. The implementation calls ecrecover and checks !threshold; it has no owner, setValidators, upgradeTo or
    ERC-1271 selector, and the clone answers no owner call. All validators have no code at the block; the ISM holds
    0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: relayers submit messages and cannot make
    validators whose accounts take real code vouch. Impact liveness: with 4 validators unable to sign, delivery
    stops. Refuter r-c6af1195 agreed with no objection; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm seven validators with threshold 4 fixed in the clone, ECDSA-only verify, no setter/owner/upgrade/ERC-1271, and empty validator code; PQ-17 unfixed third-party fits."
  claims: "37ae358f29cfcec1e1882cefcd594534250feb92234c0e1f4a912d97de305a0e"
- who: "skylenet:T-01a2bed1-c898-7628-a788-198220f4ba92, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Seven fixed validators with threshold four guard messages from chain 14508; one token route holding 1 USDC relies on the module, the owner multisig can name another module in one call, and none of the seven validators has code at the block."
  claims: "fe6550a106edaed5221b6f154aeeab51843dd8c17e37e6af85a16596ab01dcb7"
---

## What happens

This Hyperlane module passes messages from chain 14508 only when four of its seven fixed validators sign. One token route relies on it alone. If four take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The clone](https://etherscan.io/address/0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20#code) embeds implementation 0x6580bd05 and a tail that returns 7 validators with threshold 4.
- [The implementation](https://etherscan.io/address/0x6580bd05a5eb816440020a42c97eff49cd54f982#code) calls ecrecover and checks !threshold; it has no owner, setter, upgrade or ERC-1271 selector.
- [A contract that relies on it](https://etherscan.io/address/0x3e911cb18a09e4bb81330c17271a13d3e9fa815e#code) accepts no message from chain 14508 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The 406-byte code at 0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20 is a Hyperlane MetaProxy: a 54-byte prefix pushes implementation 0x6580bd05a5eb816440020a42c97eff49cd54f982 and delegatecalls it with the call's calldata and the code tail appended. The tail is abi.encode(address[] validators, uint8 threshold) plus its own length; validatorsAndThreshold returns 7 validators and threshold 4, and moduleType() is 5. The implementation (3425 bytes) carries verify(bytes,bytes) 0xf7e83aee, the ecrecover pattern, and the !threshold revert string; it has no owner, setValidators, upgradeTo or ERC-1271 selector. The validators have no code at the block; the clone holds 0 ETH.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not. It can get another module: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and verify recovers with ecrecover.
- Ruled out: A validator setter or upgrade: no owner, setValidators or upgradeTo selector exists in the implementation, and the clone has no owner call.
- Ruled out: A set not fixed: validatorsAndThreshold decodes the clone tail, which is part of the code at this address.
- Ruled out: Locked funds: the ISM holds no ETH or priced tokens and only verifies messages.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
