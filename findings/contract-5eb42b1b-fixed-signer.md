---
id: contract-5eb42b1b-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  name: StaticMerkleRootMultisigIsm
  code: verified
  code_url: https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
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
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5']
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
- id: routing-owner
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  fn: owner()(address)
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  at: 26700000
  says: "Hyperlane's Safe owns the default routing that the coins' messages pass through"
  for: [justification, notes]
- id: safe-switches
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000021050000000000000000000000005eb42b1b45c70b56a4d5f4d7cd874b5863933bd5"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  at: 26700000
  says: "that Safe can name the module for this chain in one call"
  for: [justification, notes]
- id: path-route-ism
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a09c22474a13b5299050b92d489fbc930954678c"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-2, what, justification]
- id: path-step-1
  call: "0xa09c22474a13b5299050b92d489fbc930954678c"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f26ac5ddb952780bba074cd631daba765f4dfa300000000000000000000000030eb43ab6d2f47cf580bb5434dc72858adc85cd3"
  at: 26700000
  says: "0xa09c2247 wants two of its two modules, 0x0f26ac5d among them"
  for: [evidence-2, what, justification]
- id: path-step-2
  call: "0x0f26ac5ddb952780bba074cd631daba765f4dfa3"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Base, 0x0f26ac5d hands the check to 0x9890de74"
  for: [evidence-2, what, justification]
- id: path-step-3
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-2, what, justification]
- id: path-step-4
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000053718f08187a75325fa5383cc1cef135510e48a0"
  at: 26700000
  says: "for a message from Base, 0x5777ee08 hands the check to 0x53718f08"
  for: [evidence-2, what, justification]
- id: path-step-5
  call: "0x53718f08187a75325fa5383cc1cef135510e48a0"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005eb42b1b45c70b56a4d5f4d7cd874b5863933bd5000000000000000000000000eb2a48ddc7d660ffb79a71b201cb6fd8daba850f"
  at: 26700000
  says: "0x53718f08 wants one of its two modules, 0x5eb42b1b among them"
  for: [evidence-2, what, justification]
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
  data: "0x0e72cc060000000000000000000000005eb42b1b45c70b56a4d5f4d7cd874b5863933bd5"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-2, what, justification, action, notes]
- id: route-switch-other
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0x0e72cc060000000000000000000000005eb42b1b45c70b56a4d5f4d7cd874b5863933bd5"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-2, what, justification, action, notes]
- id: vt
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: the clone's fixed set is 5 validators with a threshold of 3
  for:
  - justification
  - what
- id: clone
  bytecode: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for:
  - evidence-1
  - what
- id: noowner
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: owner()(address)
  reverts: true
  says: the clone has no owner function
  for:
  - what
- id: args
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 25
  has: return abi.decode(MetaProxy.metadata(), (address[], uint8));
  says: validators and threshold come from the clone's own code, so they cannot be changed
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines:
  - 86
  - 96
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: verify recovers threshold ECDSA signatures and matches them to validators in order
  for:
  - evidence-1
  - justification
  - what
- id: mb-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the Mailbox owner is a Safe
  for:
  - action
  - justification
- id: safe-thr
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner Safe needs 6 owner signatures
  for:
  - action
- id: default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb'
  says: the Mailbox default ISM at the block
  for:
  - notes
- id: top
  call: '0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
    - '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  - 2
  says: the default ISM requires both the routing ISM and the pausable ISM
  for:
  - notes
- id: route-owner
  call: '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing ISM is owned by the same Safe
  for:
  - action
  - justification
- id: route-set
  source: '0xbbadb49b1fd1a0574c8d2b0589cd9b8a79452e67'
  file: contracts/isms/routing/DomainRoutingIsm.sol
  lines:
  - 65
  - 69
  has: function set(uint32 _domain, IInterchainSecurityModule _module) external onlyOwner { _set(_domain, address(_module));
  says: the routing ISM owner points an origin at another ISM by a call
  for:
  - action
  - justification
- id: base-route
  call: '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
  fn: module(uint32)(address)
  args:
  - '8453'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: the routing ISM sends Base (domain 8453) to this aggregation ISM
  for:
  - what
- id: base-agg
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: Base messages pass when one of the two multisig clones verifies
  for:
  - what
- id: agg-src
  source: '0xc2ccfc65d2d5719e78a77ea5f6c10aa4cdec6719'
  file: contracts/isms/aggregation/AbstractAggregationIsm.sol
  lines:
  - 56
  - 70
  has: _threshold -= 1; } require(_threshold == 0, "!threshold");
  says: the aggregation counts each module that verifies until the threshold is met
  for:
  - what
- id: v0
  code: '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
  is: empty
  says: validator 0x34a1...457d has no code
  for:
  - what
- id: v1
  code: '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
  is: empty
  says: validator 0x5450...c2dc has no code
  for:
  - what
- id: v2
  code: '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  is: empty
  says: validator 0xa596...bf03 has no code
  for:
  - what
- id: v3
  code: '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
  is: empty
  says: validator 0xb8cf...6e86 has no code
  for:
  - what
- id: v4
  code: '0xe957310e17730f29862e896709cce62d24e4b773'
  is: empty
  says: validator 0xe957...b773 has no code
  for:
  - what
- id: "mailbox-open"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "process is external and payable, with no caller restriction"
  for:
  - what
  - justification
  - notes
- id: "mailbox-verify"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13149, 13159]
  has: "require( ism.verify(_metadata, _message), \"Mailbox: ISM verification failed\" );"
  says: "the Mailbox calls the recipient's ISM verify and reverts delivery if it fails"
  for:
  - what
  - justification
  - notes
- id: twin-vt
  call: '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: "the twin names the same five validators and a threshold of 3"
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: RefuterN1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Hyperlane Base ISM validators are fixed; reroute before they take real code. This Hyperlane ISM
    passes a Base message when 3 of its 5 validators sign; each is recovered by ECDSA, and the set is fixed in its
    code. Base messages on the default route stop once 3 of these validators take real code (EIP-7702 delegations
    keep working); its twin has the same set. Before a validator''s account takes real code, route Base to a new
    ISM without that key via set(8453, …) INFORMATIONAL PQ-17 (confirmed), moved from the old unrated entry. Refuter
    agreed.'
- who: "skylenet:T-01a2bf2f-ba7a-7623-b421-fb62aaa2f91f, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks back every claim: the meta-proxy fixes 3-of-5 validators in its code, verify recovers ECDSA in order, and the route's owner Safe or Hyperlane's Safe can switch its module."
  claims: "f6b4483ad6c3924fd3de6021a51a1f1f7f66f4dc6a440d9b5208c18b48024e40"
---

## What happens

This Hyperlane module passes messages from Base only when three of its five fixed validators sign. 134 token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [verify](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [A contract that relies on it](https://etherscan.io/address/0xc32848c38dd5a5098cd53d33e425c1013a4e06a8#code) accepts no message from Base that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of 0xd4dacca08737d2a910b4ad401f805f83d0c170f3; validatorsAndThreshold decodes the validators and threshold (3 of 5) from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. The default ISM sends Base to a 1-of-2 aggregation of this clone and its twin, which hold the same 5 validators. The owner Safe (6 signatures) can point Base elsewhere with set on the routing ISM. No validator has code at the block. Amended text: recipients send the key's signature and lose their message when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 242 reach this module. 134 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 120 by a setting of the owner's, 14 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 83 more rely on it alone and are other kinds of contract, 28 of them provers that pay solvers back: 31 by a setting of the owner's, 3 by an upgrade, 49 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 25 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Rotating a validator in place: the clone has no owner and no setter; only rerouting the origin replaces the set.
- Ruled out: An ERC-1271 path for a validator with code: verify only recovers with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: the twin's validators were read (#6034).
