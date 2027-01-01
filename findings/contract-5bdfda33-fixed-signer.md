---
id: contract-5bdfda33-fixed-signer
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
  address: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  name: StaticMessageIdMultisigIsm
  code: verified
  code_url: https://etherscan.io/address/0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d#code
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
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/a1fcd51bcb1eaa72a80526e87ab157d94b43aac9/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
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
- id: actor-threshold
  call: '0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b'
  fn: getThreshold()(uint256)
  is: '1'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 1 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b'
  fn: getOwners()(address[])
  is: ["0x9c44e853894b16733e21745745b2c05df99afb78", "0x8a5a84a048f14fd8793c97b6005a2e9b54af5716", "0x91e659ab0e4eaec222be7c39f983214b92115771"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x7baa6eb519879fbfd69a54e66b364caa00ba114f"
  data: "0xde523cf3"
  is: "0x000000000000000000000000f5b0e5dbc75982a44025253612f98fbab146d161"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-2, what, justification]
- id: path-step-1
  call: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000021050101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007baa6eb519879fbfd69a54e66b364caa00ba114f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  at: 26700000
  says: "for a message from Base, 0xf5b0e5db lists 0xff641195 among its modules"
  for: [evidence-2, what, justification]
- id: path-step-2
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000021050101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007baa6eb519879fbfd69a54e66b364caa00ba114f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000e4e5b614046ea85ed04015756ef9cab876f4a0ef"
  at: 26700000
  says: "for a message from Base, 0xff641195 asks 0xe4e5b614"
  for: [evidence-2, what, justification]
- id: path-step-3
  call: "0xe4e5b614046ea85ed04015756ef9cab876f4a0ef"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000021050101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007baa6eb519879fbfd69a54e66b364caa00ba114f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d00000000000000000000000097c8e7f68a49960e0de50d4e6e808b95417a0715"
  at: 26700000
  says: "for a message from Base, 0xe4e5b614 lists 0x5bdfda33 among its modules"
  for: [evidence-2, what, justification]
- id: route-switch
  call: "0x7baa6eb519879fbfd69a54e66b364caa00ba114f"
  data: "0x0e72cc060000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-2, what, justification, action, notes]
- id: route-switch-other
  call: "0x7baa6eb519879fbfd69a54e66b364caa00ba114f"
  data: "0x0e72cc060000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-2, what, justification, action, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: vt
  call: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xb9453d675e0fa3c178a17b4ce1ad5b1a279b3af9'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: the clone's fixed set is 5 validators with a threshold of 3
  for:
  - justification
  - what
- id: clone
  bytecode: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for:
  - evidence-1
  - what
- id: noowner
  call: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  fn: owner()(address)
  reverts: true
  says: the clone has no owner function
  for:
  - what
- id: args
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 25
  has: return abi.decode(MetaProxy.metadata(), (address[], uint8));
  says: validators and threshold come from the clone's own code, so they cannot be changed
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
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
  - what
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
  - what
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
- id: old-default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  at: 25991000
  is: '0x7e1cdfb6a12284fa41a2ae8dab8e6379e4f0faf1'
  says: at block 25,991,000 the Mailbox used an earlier default ISM
  for:
  - notes
- id: old-agg
  call: '0xe4e5b614046ea85ed04015756ef9cab876f4a0ef'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  at: 25991000
  is:
  - - '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
    - '0x97c8e7f68a49960e0de50d4e6e808b95417a0715'
  - 1
  says: which accepted the origin's messages when either clone, this one included, verified
  for:
  - notes
- id: old-route
  call: '0x86ac485511d326d246876a68274cd934a76c8e4b'
  fn: module(uint32)(address)
  args:
  - '8453'
  at: 25991000
  is: '0xe4e5b614046ea85ed04015756ef9cab876f4a0ef'
  says: that tree's routing ISM sent this origin to an aggregation ISM
  for:
  - notes
- id: old-top
  call: '0x7e1cdfb6a12284fa41a2ae8dab8e6379e4f0faf1'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  at: 25991000
  is:
  - - '0x07088f42391a4129b01b39e0f55bc093fd9437e0'
    - '0x86ac485511d326d246876a68274cd934a76c8e4b'
  - 2
  says: the earlier default ISM required its routing ISM
  for:
  - notes
- id: now
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: the current default ISM's Base route uses two newer clones, not this one
  for:
  - what
- id: base-route
  call: '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
  fn: module(uint32)(address)
  args:
  - '8453'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: the routing ISM sends Base to this aggregation ISM
  for:
  - notes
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
  code: '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
  is: empty
  says: validator 0xb8cf...6e86 has no code
  for:
  - what
- id: v3
  code: '0xb9453d675e0fa3c178a17b4ce1ad5b1a279b3af9'
  is: empty
  says: validator 0xb945...3af9 has no code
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
- id: "route-ism"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  data: "0xde523cf3"
  is: "0x000000000000000000000000255e1b6eca490812331c1d836f37f21aa7be88c9"
  says: "the route names its own module"
  for:
  - what
  - notes
- id: "step-1"
  call: "0x255e1b6eca490812331c1d836f37f21aa7be88c9"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004fb30f7030876def7a0f57f816a5558a9e4ac4c6000000000000000000000000da27a1aa43333b1446d2d200ca31ce6b7ca442fe"
  says: "0x255e1b6e wants two of its two modules, 0xda27a1aa among them"
  for:
  - what
  - notes
- id: "step-2"
  call: "0xda27a1aa43333b1446d2d200ca31ce6b7ca442fe"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e4e5b614046ea85ed04015756ef9cab876f4a0ef"
  says: "for a message from Base, 0xda27a1aa hands the check to 0xe4e5b614"
  for:
  - what
  - notes
- id: "step-3"
  call: "0xe4e5b614046ea85ed04015756ef9cab876f4a0ef"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d00000000000000000000000097c8e7f68a49960e0de50d4e6e808b95417a0715"
  says: "0xe4e5b614 wants one of its two modules, 0x5bdfda33 among them"
  for:
  - what
  - notes
- id: "sw-ism"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "interchainSecurityModule()(address)"
  is: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  says: "the route 0x6e34d5f4 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000021050000000000000000000000002e30e4c9bdb5a45e99b9cd9c9acdf11da55f95f4000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e742480000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "for a message from Base to it, 0xf5b0e5db passes the check on to 0xff641195"
  for:
  - notes
- id: "sw-path-2"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  fn: "module(uint32)(address)"
  args: [8453]
  is: "0xe4e5b614046ea85ed04015756ef9cab876f4a0ef"
  says: "for Base, 0xff641195 hands the check to 0xe4e5b614, which this module can satisfy"
  for:
  - what
  - notes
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
    code. The default route no longer reaches it; if Base is routed back, it fails once 3 validators take real code
    (EIP-7702 delegations keep working). Before a validator''s account takes real code, route Base to a new ISM
    without that key via set(8453, …) INFORMATIONAL PQ-17 (confirmed), moved from the old unrated entry. Refuter
    agreed.'
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate (Etherscan shows a verified minimal proxy of 0x5371942d). The new route checks show two contracts still reach the module through their own modules, so 'no longer reaches it, but can again' was wrong; the notice and INFORMATIONAL stand."
  claims: "26cc8d8b190c459da7d71707fc31a02f011ab4935c6f459ed9fc0a0a2bdbebba"
- who: "skylenet:T-01a2be64-ca43-7321-ba2f-02cd1f35788a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 9b folder 18 on #6034 (comment 8164149126), for claims b7c7143a729f; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match: 3-of-5 validators, ECDSA-only verify, Base route reaches it, owner Safe can switch."
  claims: "066da7cd107ce34f06baddb651fd07f80eac464c2f2faf99103c8f90b5ed26a2"
---

## What happens

This Hyperlane module passes messages from Base only when three of its five fixed validators sign. Three token routes rely on it alone. If three take real code, tokens sent through them are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [A token route that relies on it](https://etherscan.io/address/0x7baa6eb519879fbfd69a54e66b364caa00ba114f#code) accepts no message from Base that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420; validatorsAndThreshold decodes the validators and threshold (3 of 5) from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. The Mailbox default ISM no longer reaches this clone for Base. Two contracts name modules of their own that still reach it. The owner of such a route can name another module. For the default route, the owner Safe (6 signatures) can route the origin back or to a new ISM with set on the routing ISM. No validator has code at the block. Amended text: recipients send the key's signature and lose their message when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 4 reach this module. 3 are token routes that can't pass a message once these validators are gone, counted by design, empty or not: 0x6e34d5f4, 0x7baa6eb5, 0xc4b4cb00. The owner of each can name another module in one call. 1 more rely on it alone: 1 can switch by its own setting. So most can be switched only by a live owner whom users can't make act: HIGH (the census on #6011 and #6118). The module holds no ETH and was never sent a token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Rotating a validator in place: the clone has no owner and no setter; only rerouting the origin replaces the set.
- Ruled out: An ERC-1271 path for a validator with code: verify only recovers with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-26: it was called dormant, but two contracts reach it through a module of their own (#5330). The rating stays.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
- 2026-12-28: checks show who acts for the owner that can switch the module (#5805, step 7).
