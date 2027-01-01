---
id: contract-06606faf-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if this module's one validator takes real code"
status: confirmed
severity: HIGH
justification: "If its one validator takes real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06606faf4fbdc854603127a5047285228b71c493'
  code: bytecode
  code_url: https://etherscan.io/address/0x06606faf4fbdc854603127a5047285228b71c493#code
  copies: 5
  family: 8aac3ebd5e218622228e2495c91059eb
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before its validator moves to real code."
evidence_level: executed
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x06606faf4fbdc854603127a5047285228b71c493']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: path-route-ism
  call: "0xb54a497145a0521db3783b0f1c68af84bd42664f"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000006606faf4fbdc854603127a5047285228b71c493"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: money-holds-b54a49-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb54a497145a0521db3783b0f1c68af84bd42664f"]
  is: "125348418"
  at: 26700000
  says: "the route 0xb54a4971 holds 125.3484 USDC"
  for: [what, justification, notes]
- id: money-holds-b54a49-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb54a497145a0521db3783b0f1c68af84bd42664f"]
  is: "51779007"
  at: 26700000
  says: "the route 0xb54a4971 holds 51.7790 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xb54a497145a0521db3783b0f1c68af84bd42664f"
  data: "0x0e72cc0600000000000000000000000006606faf4fbdc854603127a5047285228b71c493"
  from: "0x0710c575643faf1789e5069d403ca1e7caa34206"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xb54a497145a0521db3783b0f1c68af84bd42664f"
  data: "0x0e72cc0600000000000000000000000006606faf4fbdc854603127a5047285228b71c493"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: vt
  call: '0x06606faf4fbdc854603127a5047285228b71c493'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  - 1
  says: the module names one validator and a threshold of one
  for:
  - evidence-1
  - justification
  - what
- id: in-code
  bytecode: '0x06606faf4fbdc854603127a5047285228b71c493'
  has: 000000000000000000000000c04d2e2e09e0e5abebb4555aff21b998ddee4f57
  says: the validator is written into the module's own 214-byte runtime, after the meta-proxy prefix
  for:
  - evidence-1
  - justification
  - what
- id: clone
  bytecode: '0x06606faf4fbdc854603127a5047285228b71c493'
  has: 73541de914f186ef9eb3c1a6679e4eaa22b8867dab5af4
  says: the runtime delegatecalls this one fixed implementation
  for:
  - what
- id: recover
  bytecode: '0x541de914f186ef9eb3c1a6679e4eaa22b8867dab'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: noowner
  call: '0x06606faf4fbdc854603127a5047285228b71c493'
  fn: owner()(address)
  reverts: true
  says: the module answers no owner call
  for:
  - what
- id: sim-ok
  call: '0x06606faf4fbdc854603127a5047285228b71c493'
  data: '0xf7e83aee000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000085aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000074480f3f37cd6ad6fe4fd7bee7e80db7373869c1a92a55c7a5f030b18321bc0d57ab9330ab6e5737689b19393f8ba92de3e9284c42250257cc6db3bc90b4a8b751b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f030000000100002105000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000001000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f68690000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x06606faf4fbdc854603127a5047285228b71c493':
      code: '0x363d3d373d3d3d3d60368038038091363936013d73541de914f186ef9eb3c1a6679e4eaa22b8867dab5af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000080'
  says: with a test key in place of the validator, verify accepts a message that key signed
  for:
  - evidence-1
  - justification
  - what
- id: sim-no
  call: '0x06606faf4fbdc854603127a5047285228b71c493'
  data: '0xf7e83aee000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000085aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000074480f3f37cd6ad6fe4fd7bee7e80db7373869c1a92a55c7a5f030b18321bc0d57ab9330ab6e5737689b19393f8ba92de3e9284c42250257cc6db3bc90b4a8b751b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f030000000100002105000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000001000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f68690000000000000000000000000000000000'
  reverts_with: '!threshold'
  says: the real module refuses the same signature, which does not recover its validator
  for:
  - evidence-1
  - what
- id: process-any
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  data: '0x7c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000085aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000074480f3f37cd6ad6fe4fd7bee7e80db7373869c1a92a55c7a5f030b18321bc0d57ab9330ab6e5737689b19393f8ba92de3e9284c42250257cc6db3bc90b4a8b751b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f030000000100002105000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000001000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f68690000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '!threshold'
  says: 'a delivery from an arbitrary account reaches the module''s check and fails only there: delivery needs no
    particular sender'
  for:
  - justification
  - what
- id: default
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  fn: defaultIsm()(address)
  is: '0x06606faf4fbdc854603127a5047285228b71c493'
  says: the Mailbox's default module is this module
  for:
  - evidence-2
  - what
- id: rism-r1
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  fn: recipientIsm(address)(address)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '0x06606faf4fbdc854603127a5047285228b71c493'
  says: the Mailbox checks the route's messages with this module
  for:
  - notes
  - what
- id: r1-none
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  fn: interchainSecurityModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the route names no module of its own, so the Mailbox default applies
  for:
  - notes
  - what
- id: r1-mb
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  data: '0x462a98f2'
  is: '0x0000000000000000000000009c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  says: a getter of the route returns this Mailbox
  for:
  - notes
- id: r1-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '125348418'
  says: the route holds 125.348418 USDC
  for:
  - notes
  - what
- id: r1-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '51779007'
  says: the route holds 51.779007 USDT
  for:
  - notes
  - what
- id: r1-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '10420418121804555'
  says: the route holds 0.0104 WETH
  for:
  - notes
- id: r1-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '600000000000000'
  says: the route holds 0.0006 ETH
  for:
  - notes
- id: mb-owner
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  fn: owner()(address)
  is: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  says: the Mailbox's owner is the validator's own account
  for:
  - action
  - evidence-2
- id: mb-set
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  data: '0xf794687a00000000000000000000000006606faf4fbdc854603127a5047285228b71c493'
  from: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  is: 0x
  says: the Mailbox's owner names a default module in one call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mb-set-other
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  data: '0xf794687a00000000000000000000000006606faf4fbdc854603127a5047285228b71c493'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot
  for:
  - evidence-2
- id: r1-owner
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  fn: owner()(address)
  is: '0x0710c575643faf1789e5069d403ca1e7caa34206'
  says: the route's owner is another account
  for:
  - notes
- id: r1-set
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  data: '0x0e72cc0600000000000000000000000006606faf4fbdc854603127a5047285228b71c493'
  from: '0x0710c575643faf1789e5069d403ca1e7caa34206'
  is: 0x
  says: the route's owner names a module for the route in one call
  for:
  - action
  - notes
  - justification
  - what
- id: r1-set-other
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  data: '0x0e72cc0600000000000000000000000006606faf4fbdc854603127a5047285228b71c493'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot
  for:
  - notes
- id: r1o-eoa
  code: '0x0710c575643faf1789e5069d403ca1e7caa34206'
  is: empty
  says: the route's owner has no code at the block
  for:
  - notes
- id: r1o-nonce
  nonce: '0x0710c575643faf1789e5069d403ca1e7caa34206'
  min: 169
  says: the route's owner has sent transactions
  for:
  - notes
- id: v-eoa
  code: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  is: empty
  says: the validator has no code at the block
  for:
  - notes
- id: v-nonce
  nonce: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  min: 361
  says: the validator's account has sent transactions
  for:
  - notes
- id: r2-ism
  call: '0xf5d6c2614ec2e98328f08ea989735057f0538f3e'
  fn: interchainSecurityModule()(address)
  is: '0x06606faf4fbdc854603127a5047285228b71c493'
  says: a second recipient names this module itself
  for:
  - notes
- id: r2-owner
  call: '0xf5d6c2614ec2e98328f08ea989735057f0538f3e'
  fn: owner()(address)
  is: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  says: its owner is the validator's account
  for:
  - action
- id: r2-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf5d6c2614ec2e98328f08ea989735057f0538f3e'
  is: '0'
  says: the second recipient holds no ETH
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'amended EIP-8151: no recovery for an account with real code unless its code vouches; an EIP-7702 delegation
    still recovers'
  for:
  - justification
  - what
- id: sweep
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  fn: recoverTokens(address,address,uint256)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x0710c575643fAf1789e5069D403Ca1E7CAA34206'
  - 1
  from: '0x0710c575643fAf1789e5069D403Ca1E7CAA34206'
  is: 0x
  says: the route's owner can move a token out without a message
  for:
  - notes
- id: sweep-other
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  fn: recoverTokens(address,address,uint256)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x0710c575643fAf1789e5069D403Ca1E7CAA34206'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the same call from another account is refused
  for:
  - notes
- id: route-takes-message
  call: "0xb54a497145a0521db3783b0f1c68af84bd42664f"
  data: "0x56d5d47500000000000000000000000000000000000000000000000000000000000046a2000000000000000000000000b0018541c06f5a4c8df422cbbe53ef394b9088f200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000030600000000000000000000000000000000000000000000000000000000000002fc0000000000000000000000000000000000000000000000000000000000eeb479000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000eb65fe000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000068cbeb290000000000000000000000000000000000000000000000000000000000000240000000000000000000000000d904eb27d8c37d5aa58a69fd40c009cbf44d9f950000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f000000000000000000000000d904eb27d8c37d5aa58a69fd40c009cbf44d9f950000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0"
  is: "0x"
  says: "the last message the route received still goes through when the Mailbox hands it over"
  for: [what, justification, notes]
- id: route-refuses-others
  call: "0xb54a497145a0521db3783b0f1c68af84bd42664f"
  data: "0x56d5d47500000000000000000000000000000000000000000000000000000000000046a2000000000000000000000000b0018541c06f5a4c8df422cbbe53ef394b9088f200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000030600000000000000000000000000000000000000000000000000000000000002fc0000000000000000000000000000000000000000000000000000000000eeb479000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000eb65fe000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000068cbeb290000000000000000000000000000000000000000000000000000000000000240000000000000000000000000d904eb27d8c37d5aa58a69fd40c009cbf44d9f950000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f000000000000000000000000d904eb27d8c37d5aa58a69fd40c009cbf44d9f950000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the route takes it from nobody else"
  for: [what, justification, notes]
- id: message-paid
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f", "0x0000000000000000000000004eff290c1a734411b39aaa96eabe1e25f0e223ae"]
  from: 22125259
  to: 22125259
  count: 1
  has: "000000000000000000000000000000000000000000000000000000000013c6b2"
  says: "in block 22,125,259 the route paid a user 1.29605 USDC"
  for: [what, justification, notes]
- id: message-paid-tx
  tx: "0x08fbc948d58943b791461707c59003454fe23b136a561e0fed69c9ca26ede345"
  to: "0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0"
  ok: true
  says: "that payment came in a transaction that delivered a message through the Mailbox"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
related: []
reviews:
- who: r-06606faf, the row's refuter
  date: 2026-12-25
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the module''s key is replaced by one owner-gated call (setDefaultIsm by the Mailbox
    owner, the validator itself; setInterchainSecurityModule by the route owner), so under PQ-17 and the 2026-12-23
    ruling the amended text covers it; the card should move to fixed/ instead of carrying unfixed: third-party'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: the row''s issue said signed-shortcut-lost, but the code shows a 214-byte MetaProxy clone
    embedding its one validator (0xc04d2e2e) and threshold in its own code, which is fixed-signer (PQ-17). INFORMATIONAL,
    impact funds-locked, unfixed third-party: a delivery transaction never runs the validator''s code, nothing replaces
    it, and the routes'' users'' deliveries stall; the route 0xb54a4971''s owner can still recover its tokens without
    a message (checked), so nobody''s funds lock for good — that rescue keeps the rating at INFORMATIONAL under
    the owner''s R3 of 2026-12-25, whose HIGH reading would need the rescue absent. The refuter read the routes''
    settings as the covered direct-call case; I kept third-party on the settled precedent for the same shape (contract-0f23d32c,
    re-checked 2026-12-24): the settings belong to other contracts and re-point away from the module rather than
    replacing its key.'
- who: "reader-60"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone embeds its one validator in its own code with no setter; deliveries fail for the route that names it alone; the route owner's rescue keeps the escrow reachable, so the notice stands"
  claims: "033c73b81a5bde696ccad9209ebfbeaabd878eece929f889b563a7d8c498ef22"
- who: "skylenet:T-01a2acae-43ea-7059-92f3-8db447154a84, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone embeds its one validator in its own code with no setter; deliveries fail for the route that names it alone; the route owner's rescue keeps the escrow reachable, so the notice stands"
  claims: "033c73b81a5bde696ccad9209ebfbeaabd878eece929f889b563a7d8c498ef22"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vt, in-code, sim-ok and sim-no settle the one fixed validator; path-default-ism, rism-r1, route-switch and the route balances settle who relies on it and who can switch."
  claims: "4ebdbf745188398bd49bb1f2ae8007ba6657ff2e4326318a934d7df9e5c62902"
---

## What happens

This Hyperlane module passes messages from six chains only when its one fixed validator signs. One contract holding or paying out users' tokens relies on it. If it takes real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x06606faf4fbdc854603127a5047285228b71c493#code) carries its one validator in its own bytecode and refuses a signature that does not recover it.
- [The Mailbox](https://etherscan.io/address/0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0) names it as default; its owner is the validator's own account.
- [A contract that relies on it](https://etherscan.io/address/0xb54a497145a0521db3783b0f1c68af84bd42664f#code) accepts no message from some chains that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address is a 214-byte EIP-3448 meta-proxy: it delegatecalls 0x541de914 (unverified) and appends abi.encode([0xc04d2e2e], 1) to its runtime, which validatorsAndThreshold returns. moduleType is 5 (message-id multisig). verify recovers each signature with the ecrecover precompile over the checkpoint digest (domain hash of origin and merkle hook, root, index, message id) and needs threshold matches; a simulation with a test key in place of the validator returns true, the real module reverts !threshold. The implementation's functions are all view or pure and the module answers no owner call, so nothing replaces the validator. Mailbox 0x9c8242c1 (proxy, admin 0xd4d6f2a6 owned by 0xc04d2e2e) uses it as defaultIsm; process from an arbitrary account reaches verify. Route 0xb54a4971 (proxy of 0x53bd28a7, owner EOA 0x0710c575) names no module, so recipientIsm gives this one; 0xf5d6c261 (a test recipient, owner 0xc04d2e2e, no ETH) names it itself. Under the amended text the validator would have to vouch from its own code inside the relayer's delivery; the relayer and the recipient cannot, so unfixed third-party. If the validator migrates unprepared, the Mailbox owner is that same account: it can still re-point the default only through its new real code, while the route's owner 0x0710c575 can re-point that route alone. Undelivered messages are not consumed by a failed verify, so they can pass once a new module is named.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 3 reach this module. One of them holds or pays out tokens and can't pass a message once these validators are gone. It can change its module (by a setting of the owner's). The other 2 hold no tokens. Rated HIGH by the one that holds tokens (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- What the route does with a message (its code is unverified): it takes one only from the Mailbox, and a delivered message paid a user USDC. Its owner's recoverTokens is no way out for users.
- Ruled out: a sender gate on delivery: process from 0x2222... fails at the module's !threshold, not earlier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-25: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-29: both questions answered: a delivered message pays users from the route, and the list of contracts that rely on the module is routes-list (#6034).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
