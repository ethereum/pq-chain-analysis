---
id: contract-ca31b681-rotate-signer-before-migrating
format: 2
title: Astaria vault clone borrowers lose loans if the delegate key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only real code at the delegate key breaks it; the owner can rotate it with setDelegate; the vault
  is dormant.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  name: "BeaconProxy"
  code: verified
  code_url: https://etherscan.io/address/0xca31b68197589e6962a000ee4876fa8ac8b57566#code
  copies: 1
  admin: '0xdb14ae6c24d72aa31c2a306f630f2977728690c5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have the owner Safe call setDelegate to rotate the delegate key before its account takes real code, or restore
  the vault and rotate it.
evidence_level: source
checks:
- id: clone-delegate
  bytecode: '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  has: 731bee35414de2691454bd7090db64ececfb65581f5af4
  says: the clone's code delegates to the BeaconProxy implementation 0x1bee3541
  for:
  - what
- id: clone-args
  bytecode: '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  has: 197bb6cd6cc9e9abbfdabff23de7435c51d1b7be01
  says: the clone's immutable arguments name the router 0x197bb6cd and implementation type 1
  for:
  - what
- id: beacon-src
  source: '0x1bee35414de2691454bd7090db64ececfb65581f'
  file: src/BeaconProxy.sol
  line: 62
  has: _delegate(_getBeacon().getImpl(_getArgUint8(20)));
  says: the BeaconProxy reads the beacon from immutable arg 0 and the implementation type from byte 20
  for:
  - what
- id: impl
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: getImpl(uint8)(address)
  args:
  - 1
  is: '0xbb3007e043fe00d5a106087084430919629a09e9'
  says: the router returns 0xbb3007 as the type-1 implementation at the block
  for:
  - evidence-3
  - what
- id: impl-slot-now
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64'
  is: '0xbb3007e043fe00d5a106087084430919629a09e9'
  says: implementations[1] in the router's storage is 0xbb3007 at the block
  for:
  - what
- id: getimpl-src
  source: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  file: src/AstariaRouter.sol
  line: 377
  has: impl = _loadRouterSlot().implementations[implType];
  says: getImpl reads the implementation mapped for the type
  for:
  - what
- id: router-impl-slot
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  says: the router proxy runs the verified AstariaRouter implementation 0x292feb
  for:
  - notes
- id: implcode
  code: '0xbb3007e043fe00d5a106087084430919629a09e9'
  is: contract
  bytes: 757
  says: the type-1 implementation is a 757-byte contract
  for:
  - what
- id: impl-owner-const
  bytecode: '0xbb3007e043fe00d5a106087084430919629a09e9'
  has: 73db14ae6c24d72aa31c2a306f630f2977728690c5
  says: the implementation's code holds the address 0xdb14ae
  for:
  - notes
- id: impl-sel-owner
  bytecode: '0xbb3007e043fe00d5a106087084430919629a09e9'
  has: 638da5cb5b
  says: the implementation dispatches owner()
  for:
  - what
- id: impl-sel-a
  bytecode: '0xbb3007e043fe00d5a106087084430919629a09e9'
  has: 63a454162a
  says: the implementation dispatches a function with selector 0xa454162a
  for:
  - what
- id: impl-sel-b
  bytecode: '0xbb3007e043fe00d5a106087084430919629a09e9'
  has: 63b20128cc
  says: the implementation dispatches a function with selector 0xb20128cc
  for:
  - what
- id: clone-owner
  call: '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  fn: owner()(address)
  is: '0xdb14ae6c24d72aa31c2a306f630f2977728690c5'
  says: the clone's owner at the block is 0xdb14ae, the address the sweeper pays
  for:
  - notes
- id: clone-asset-reverts
  call: '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  fn: asset()(address)
  reverts: true
  says: 'the clone does not run the Astaria vault implementation: asset() reverts'
  for:
  - what
- id: clone-sweep
  call: '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  data: '0xb20128cc000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 0x
  says: the sweep function with selector 0xb20128cc runs through the clone (WETH balance 0, so nothing moves)
  for:
  - what
- id: router-paused
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: paused()(bool)
  is: true
  says: the router is paused at the block
  for:
  - evidence-3
  - what
- id: router-owner
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: owner()(address)
  is: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  says: the router's Auth owner is the Safe 0x6a55a621
  for:
  - what
- id: router-guardian
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0xb5d37468eefb1c75507259f9212a7d55dca0c7d08d9ef7be1cda5c5103eaa894'
  is: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  says: the router's guardian is 0x369d7114
  for:
  - what
- id: guardian-safe
  call: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  fn: getThreshold()(uint256)
  is: 2
  says: the guardian is a Safe with threshold 2
  for:
  - evidence-3
  - what
- id: guardian-nonce
  call: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  fn: nonce()(uint256)
  is: 20
  says: the guardian Safe has executed 20 transactions
  for:
  - what
- id: fileguardian-gate
  source: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  file: src/AstariaRouter.sol
  line: 342
  has: require(msg.sender == address(s.guardian));
  says: only the guardian can call fileGuardian
  for:
  - what
- id: fileguardian-write
  source: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  file: src/AstariaRouter.sol
  lines:
  - 348
  - 351
  has: s.implementations[implType] = addr;
  says: fileGuardian writes implementations[implType]
  for:
  - what
- id: fileguardian-ok
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xca17ba75000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1df352681d5ce1d0b1315521f66630d70cae83c'
  from: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  is: 0x
  says: the guardian can set implementations[1] to the PublicVault implementation 0xd1df3526 (simulated call)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: fileguardian-no
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xca17ba75000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1df352681d5ce1d0b1315521f66630d70cae83c'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another account cannot set implementations
  for:
  - notes
- id: unpause-src
  source: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  file: src/AstariaRouter.sol
  lines:
  - 253
  - 255
  has: function __emergencyUnpause() external requiresAuth whenPaused
  says: the router can be unpaused by an authorized account
  for:
  - what
- id: unpause-ok
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xc65a7ecf'
  from: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  is: 0x
  says: the router owner can unpause the router (simulated call)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: unpause-no
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xc65a7ecf'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another account cannot unpause
  for:
  - notes
- id: impl-before
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64'
  at: 17522514
  is: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  says: the type-1 implementation was the PublicVault 0xd1df3526 before the swap
  for:
  - what
- id: swap-log
  logs: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  topic: '0x4aa20127da97281124f6c5bf77f293274afb4745d8b41b9c40434f8e51ac7c81'
  from: 17522515
  to: 17522515
  count: 2
  has: bb3007e043fe00d5a106087084430919629a09e9
  says: the router set implementations to 0xbb3007 in block 17,522,515
  for:
  - what
- id: vault-sig
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  line: 292
  has: address recovered = ecrecover(
  says: the vault implementation recovers a signer with ecrecover
  for:
  - evidence-1
  - what
- id: vault-cmp
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  lines:
  - 304
  - 306
  has: (recovered != owner() && recovered != s.delegate) ||
  says: the recovered signer must be the owner or the stored delegate
  for:
  - evidence-1
  - justification
  - what
- id: vault-validate-call
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  line: 275
  has: _validateSignature(params);
  says: _validateRequest calls _validateSignature
  for:
  - evidence-1
  - what
- id: vault-owner-arg
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/AstariaVaultBase.sol
  line: 37
  has: return _getArgAddress(21);
  says: owner() is the clone's immutable argument
  for:
  - what
- id: setdelegate-gate
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  line: 235
  has: require(msg.sender == owner());
  says: setDelegate is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setdelegate-write
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  lines:
  - 234
  - 237
  has: s.delegate = delegate_;
  says: setDelegate replaces the stored delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-slot
  storage: '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  slot: '0x8db05f23e24c991e45d8dd3599daf8e419ee5ab93565cf65b18905286a24ec14'
  is: '0xec4fc8bcb14b5197e1641b2c83bb1f3a92de168b'
  says: the stored delegate at the block is 0xec4fc8bcb14b5197e1641b2c83bb1f3a92de168b
  for:
  - evidence-2
  - what
- id: delegate-code
  code: '0xec4fc8bcb14b5197e1641b2c83bb1f3a92de168b'
  is: empty
  says: the stored delegate has no code at the block
  for:
  - evidence-2
  - what
- id: owner-safe
  call: '0xdb14ae6c24d72aa31c2a306f630f2977728690c5'
  fn: getThreshold()(uint256)
  is: 2
  says: the clone's owner is a Safe with threshold 2
  for:
  - action
  - evidence-3
  - what
- id: clone-delegates
  bytecode: '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  has: 731bee35414de2691454bd7090db64ececfb65581f5af4
  says: the clone delegates through the BeaconProxy implementation 0x1bee3541
  for:
  - notes
- id: clone-impl
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: getImpl(uint8)(address)
  args:
  - 1
  is: '0xbb3007e043fe00d5a106087084430919629a09e9'
  says: the router returns the sweeper 0xbb3007 as the type-1 implementation at the block
  for:
  - notes
- id: impl-code
  code: '0xbb3007e043fe00d5a106087084430919629a09e9'
  is: contract
  bytes: 757
  says: the type-1 implementation is a 757-byte contract
  for:
  - notes
- id: impl-sweep
  bytecode: '0xbb3007e043fe00d5a106087084430919629a09e9'
  has: 63b20128cc
  says: the sweeper dispatches the sweep function 0xb20128cc
  for:
  - notes
- id: impl-sweep2
  bytecode: '0xbb3007e043fe00d5a106087084430919629a09e9'
  has: 63a454162a
  says: the sweeper dispatches the transferFrom function 0xa454162a
  for:
  - notes
- id: guardian
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0xb5d37468eefb1c75507259f9212a7d55dca0c7d08d9ef7be1cda5c5103eaa894'
  is: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  says: the router's guardian is the Safe 0x369d
  for:
  - notes
- id: guardian-threshold
  call: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  fn: getThreshold()(uint256)
  is: 2
  says: the guardian Safe needs 2 signatures
  for:
  - notes
- id: guardian-owners
  call: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  fn: getOwners()(address[])
  is:
  - '0x3FF777d0c554869Ce75D68562bb029f93f8CCa14'
  - '0x5F43Cd8B5Eead549de4444a644B4Cb425A4ea5b2'
  says: the guardian Safe's owners are 0x3FF7 and 0x5F43
  for:
  - what
- id: guardian-owner-a
  nonce: '0x3ff777d0c554869ce75d68562bb029f93f8cca14'
  min: 1
  says: the guardian owner 0x3FF7 has sent transactions
  for:
  - what
- id: guardian-owner-b
  nonce: '0x5f43cd8b5eead549de4444a644b4cb425a4ea5b2'
  min: 1
  says: the guardian owner 0x5F43 has sent transactions
  for:
  - what
- id: owner-nonce
  call: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  fn: nonce()(uint256)
  is: 9
  says: the router owner Safe has executed 9 transactions
  for:
  - what
- id: owner-owners
  call: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  fn: getOwners()(address[])
  is:
  - '0x7a1c2b2523A39f6A3C8Eaa46C0EbADbcbA3d17eA'
  - '0x5F43Cd8B5Eead549de4444a644B4Cb425A4ea5b2'
  - '0x3FF777d0c554869Ce75D68562bb029f93f8CCa14'
  says: the router owner Safe's owners are 0x7a1c, 0x5F43 and 0x3FF7
  for:
  - what
- id: fileguardian-src
  source: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  file: src/AstariaRouter.sol
  line: 342
  has: require(msg.sender == address(s.guardian));
  says: only the guardian can call fileGuardian
  for:
  - notes
- id: owner-code
  code: '0xdb14ae6c24d72aa31c2a306f630f2977728690c5'
  is: contract
  bytes: 171
  says: the clone's owner is a contract (Safe proxy)
  for:
  - what
- id: owner-safe-threshold
  call: '0xdb14ae6c24d72aa31c2a306f630f2977728690c5'
  fn: getThreshold()(uint256)
  is: 2
  says: the clone's owner is a Safe with threshold 2
  for:
  - what
- id: delegate-nonce
  nonce: '0xec4fc8bcb14b5197e1641b2c83bb1f3a92de168b'
  min: 1
  says: the stored delegate has sent a transaction
  for:
  - what
- id: vault-validate
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  line: 275
  has: _validateSignature(params);
  says: _validateRequest calls _validateSignature
  for:
  - notes
- id: owner-arg
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/AstariaVaultBase.sol
  line: 37
  has: return _getArgAddress(21);
  says: owner() is the clone's immutable argument
  for:
  - notes
- id: isvalidvault
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: isValidVault(address)(bool)
  args:
  - '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  is: true
  says: the clone is a registered vault in the router
  for:
  - notes
- id: clone-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  is: 0
  says: the clone holds 0 ETH at the block
  for:
  - notes
- id: clone-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca31b68197589e6962a000ee4876fa8ac8b57566'
  is: 0
  says: the clone holds 0 WETH at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the PublicVault implementation
  for:
  - evidence-1
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca31b681, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: question-1/question-2: the vault is not retired for good: the live guardian Safe can call fileGuardian
    to restore implementations[1] and the live owner Safe can call __emergencyUnpause (both simulated calls succeed),
    so the rules make it a dormant notice, not a question.; question-3: the row is about s.delegate 0xec4fc8bc (no
    code), replaceable by setDelegate (owner-only): rotate-signer-before-migrating, not fixed-signer; owner() is
    the Safe 0xdb14ae with code and its path is closed. (the card was edited after this answer)'
- who: reader-200, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Astaria vault clone 0xca31b681: borrowers who submit the strategist''s signed request through commitToLien
    or buyoutLien lose the loan if the stored delegate key 0xec4fc8bc takes real code, so it is a migration notice
    (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party: the delegate does not lose and borrowers cannot
    make it vouch; lead on #4368, PQ-17 rulings #3442 and #3437). The author left a question; the refuter showed
    the vault is dormant but not closed (guardian Safe 0x369d can restore the PublicVault at implementations[1]
    via fileGuardian, owner Safe 0x6a55 can call __emergencyUnpause), and that owner() Safe 0xdb14ae has code so
    it does not recover. The reader rebuilt the draft as rotate-signer-before-migrating: the live signer is s.delegate,
    replaced by owner-only setDelegate, so the team should rotate the delegate key before migrating. Fix: replace
    the delegate with a key that never signs on-chain, or upgrade the vault to a post-quantum check.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: ecrecover matches owner() or s.delegate, owner-only setDelegate replaces it, the router is paused with a sweeper and Safes can restore it; third-party loss shown"
  claims: "10c3269e79886953b0148142ba76f20f32a1b7abf626c40d3a9c3fb999d12c56"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Etherscan now shows source at the clone (BeaconProxy), so code and name follow it; the issue, rating and other claims hold as the checks show."
  claims: "d1b12a0a281c53ccbde05b9ae1e653926540b2428226ea21f8353d87cc1061e8"
related: []
---

## What happens

Astaria vault clone: the router is paused and runs a sweeper; the guardian and owner Safes can restore it. Requests pass on a signature recovering to the stored delegate, which setDelegate replaces. Real code at the delegate stops borrowers' loans and buyouts; the delegate does not lose.

## Evidence

- [The vault implementation](https://etherscan.io/address/0xd1df352681d5ce1d0b1315521f66630d70cae83c#code) recovers the request signer with ecrecover and accepts the clone owner or the stored delegate.
- [setDelegate](https://etherscan.io/address/0xd1df352681d5ce1d0b1315521f66630d70cae83c#code) is owner-only and replaces the stored delegate 0xec4f…168b, which has no code at the block.
- [The router](https://etherscan.io/address/0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be#code) is paused and returns a sweeper as the type-1 implementation; the guardian and owner Safes can restore the vault and unpause.

## Reviewer notes

### Mechanism

The clone 0xca31b681 is a 214-byte clone-with-immutable-args delegating to Astaria's BeaconProxy 0x1bee3541 (BeaconProxy.sol line 62: _getBeacon().getImpl(_getArgUint8(20))); its args name router 0x197bb6cd and type 1. At the block the router is paused and getImpl(1) returns the 757-byte sweeper 0xbb3007: owner() (constant 0xdb14ae), two token sweeps, no recovery; asset() reverts. The path is dormant, not closed: the guardian Safe 0x369d (threshold 2, nonce 20, live owners) can call fileGuardian to restore the verified PublicVault 0xd1df at implementations[1] (simulated call succeeds), and the owner Safe 0x6a55 (threshold 2, nonce 9) can call __emergencyUnpause (succeeds). VaultImplementation._validateRequest calls _validateSignature (line 275), recovering ecrecover (line 292) and requiring it to equal owner() or s.delegate (lines 304-306); no ERC-1271 selector exists. owner() is the clone's immutable arg (AstariaVaultBase.sol line 37), Safe 0xdb14ae, which has code at the block, so that branch does not recover today and nothing replaces it. s.delegate is 0xec4fc8bc (no code); setDelegate (lines 234-237, owner-only) replaces it. Borrowers (collateral holders or operators) submit the strategist's signed request and lose the loan or buyout if the delegate takes real code; the delegate does not lose, and borrowers cannot make it vouch: unfixed third-party (lead on #4368; PQ-17 rulings #3442, #3437).

### Checks

- Header facts at block 26,438,999. Etherscan shows source here now: BeaconProxy, the 0x1bee3541 the clone delegates to.
- Ruled out: an ERC-1271 path: the vault's _validateSignature is bare ecrecover and the PublicVault implementation has no isValidSignature selector.
- Ruled out: the clone running the vault at the block: type 1 is the 757-byte sweeper 0xbb3007, so asset() reverts and only owner() and sweeps run.
- Ruled out: a path closed for good: the guardian Safe 0x369d can call fileGuardian to restore the PublicVault 0xd1df and the owner Safe 0x6a55 can call __emergencyUnpause (both simulated calls succeed); both Safes are live.
- Ruled out: the owner() key as this row's signer: the clone's owner, Safe 0xdb14ae, has code at the block, so its signature does not recover; nothing replaces it.
- Ruled out: fixed-signer: the live signer is the stored delegate 0xec4fc8bc, which setDelegate (owner-only) replaces.
- Ruled out: an empty recovery taken as a match: the comparison is to a nonzero owner or delegate.
- Ruled out: a fixed gas amount: the builtin gets all gas.
- Ruled out: PQ-15: the signature is checked in the same call that uses it (commitToLien, buyoutLien).
- Ruled out: a direct path: borrowing through commitToLien needs the strategist's signature in _validateRequest.
- The clone holds 0 ETH and 0 WETH at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-27: name and `verified` as Etherscan shows now (#5760); nothing else changes.
