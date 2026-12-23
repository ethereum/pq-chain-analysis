---
id: beaconproxy-ade41b3b-fixed-signer
format: 2
title: A revived Astaria vault cannot open loans once its signer has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the vault is revived and its signer has real code; the owner can name another delegate
  by a direct call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  name: BeaconProxy
  project: astaria
  code: verified
  code_url: https://etherscan.io/address/0x1bee35414de2691454bd7090db64ececfb65581f#code
  proxy_of: '0x1bee35414de2691454bd7090db64ececfb65581f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name a delegate without real code through setDelegate before a signer's account takes real code, if the
  vault is ever revived.
evidence_level: source
checks:
- id: clone
  bytecode: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  has: 731bee35414de2691454bd7090db64ececfb65581f5af4
  says: the vault's code delegates every call to 0x1bee3541, the BeaconProxy
  for:
  - proxy_of
- id: beacon-impl
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: BEACON_PROXY_IMPLEMENTATION()(address)
  is: '0x1bee35414de2691454bd7090db64ececfb65581f'
  says: the router names 0x1bee3541 as its beacon proxy implementation
  for:
  - proxy_of
- id: name
  source: '0x1bee35414de2691454bd7090db64ececfb65581f'
  file: src/BeaconProxy.sol
  line: 19
  has: contract BeaconProxy is Clone {
  says: the code the vault runs is the verified BeaconProxy
  for:
  - name
- id: team
  source: '0x1bee35414de2691454bd7090db64ececfb65581f'
  file: src/BeaconProxy.sol
  line: 11
  has: Astaria Labs, Inc
  says: the verified source names Astaria Labs as the team
  for:
  - project
- id: proxy
  source: '0x1bee35414de2691454bd7090db64ececfb65581f'
  file: src/BeaconProxy.sol
  line: 62
  has: _delegate(_getBeacon().getImpl(_getArgUint8(20)));
  says: the vault runs whatever implementation its router returns for its type
  for:
  - upgradeable
  - what
- id: args
  bytecode: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  has: 197bb6cd6cc9e9abbfdabff23de7435c51d1b7be0186d3ee9ff0983bc33b93cc8983371a500f873446
  says: 'the vault''s fixed arguments: router 0x197bb6cd, type 1, strategist 0x86d3ee9f'
  for:
  - notes
- id: impl
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: getImpl(uint8)(address)
  args:
  - 1
  is: '0xbb3007e043fe00d5a106087084430919629a09e9'
  says: at the block the router's type 1 implementation is 0xbb3007e0
  for:
  - evidence-2
  - upgradeable
  - what
- id: stub-size
  code: '0xbb3007e043fe00d5a106087084430919629a09e9'
  is: contract
  bytes: 757
  says: that implementation is 757 bytes long
  for:
  - notes
- id: stub-fns
  bytecode: '0xbb3007e043fe00d5a106087084430919629a09e9'
  has: 80638da5cb5b14610046578063a454162a1461007d578063b20128cc14610092575b600080fd
  says: its dispatcher has only owner() and two token sweeps, and reverts on everything else
  for:
  - evidence-2
  - what
- id: owner-now
  call: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  fn: owner()(address)
  is: '0xdb14ae6c24d72aa31c2a306f630f2977728690c5'
  says: through the vault, owner() now answers the constant the sweeps pay, not the strategist
  for:
  - notes
- id: nonce-now
  call: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  fn: getStrategistNonce()(uint256)
  reverts: true
  says: the lending code's strategist functions no longer answer at the vault
  for:
  - notes
- id: swap
  tx: '0x1f579199e5d7c5064fc34c9f2e42d501677a50d8e2f918286b86e52d7136e3f1'
  to: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  ok: true
  says: the guardian Safe's transaction in block 17,522,515 that set type 1 to the sweep code
  for:
  - notes
- id: impl-before
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: getImpl(uint8)(address)
  args:
  - 1
  at: 17522514
  is: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  says: one block before, the router's type 1 implementation was the lending code 0xd1df3526
  for:
  - notes
- id: impl-after
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: getImpl(uint8)(address)
  args:
  - 1
  at: 17522515
  is: '0xbb3007e043fe00d5a106087084430919629a09e9'
  says: from block 17,522,515 it was the sweep code
  for:
  - notes
- id: impl-early
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: getImpl(uint8)(address)
  args:
  - 1
  at: 17200000
  is: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  says: at block 17,200,000 the router's type 1 implementation was the verified lending code 0xDEccDb1b
  for:
  - evidence-1
- id: recover
  source: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  file: src/VaultImplementation.sol
  line: 292
  has: address recovered = ecrecover(
  says: the lending code recovers the signer of the loan terms
  for:
  - evidence-1
  - what
- id: compare
  source: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  file: src/VaultImplementation.sol
  line: 305
  has: (recovered != owner() && recovered != s.delegate) ||
  says: it accepts only the vault's owner or the stored delegate
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  file: src/VaultImplementation.sol
  line: 306
  has: recovered == address(0)
  says: it also refuses a recovery that returns nothing
  for:
  - justification
  - what
- id: owner-arg
  source: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  file: src/AstariaVaultBase.sol
  line: 37
  has: return _getArgAddress(21); //ends at 44
  says: the owner is a fixed argument of the clone
  for:
  - what
- id: setdelegate
  source: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  file: src/VaultImplementation.sol
  lines:
  - 234
  - 237
  has: s.delegate = delegate_;
  says: setDelegate replaces the delegate
  for:
  - action
  - justification
  - what
- id: setdelegate-gate
  source: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  file: src/VaultImplementation.sol
  line: 235
  has: require(msg.sender == owner());
  says: only the vault's owner can call setDelegate, by a direct call
  for:
  - action
  - justification
  - what
- id: sender
  source: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  file: src/VaultImplementation.sol
  line: 264
  has: msg.sender != holder &&
  says: commitToLien refuses a sender that is not the collateral's holder or operator
  for:
  - notes
- id: buyout
  source: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  file: src/VaultImplementation.sol
  line: 372
  has: _validateSignature(incomingTerms);
  says: buyoutLien checks the same signature
  for:
  - notes
- id: paused
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: paused()(bool)
  is: true
  says: the router is paused at the block
  for:
  - what
- id: unpause
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xc65a7ecf'
  from: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  is: 0x
  says: simulated from the router's owner Safe, the unpause succeeds
  for:
  - evidence-2
  - what
- id: unpause-other
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xc65a7ecf'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: UNAUTHORIZED
  says: the same unpause from another address reverts
  for:
  - notes
- id: router-owner
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: owner()(address)
  is: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  says: the router's owner is 0x6a55a621
  for:
  - what
- id: router-safe
  call: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  fn: getThreshold()(uint256)
  is: 2
  says: the router's owner is a Safe that needs two signatures
  for:
  - notes
- id: guardian
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0xb5d37468eefb1c75507259f9212a7d55dca0c7d08d9ef7be1cda5c5103eaa894'
  is: '0x000000000000000000000000369d7114ab316cb37826c0871520bdb2c58d410e'
  says: the router's guardian is 0x369d7114
  for:
  - admin
  - what
- id: guardian-gate
  source: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  file: src/AstariaRouter.sol
  line: 342
  has: require(msg.sender == address(s.guardian));
  says: fileGuardian is for the router's guardian
  for:
  - admin
  - evidence-2
  - what
- id: guardian-sets
  source: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  file: src/AstariaRouter.sol
  line: 351
  has: s.implementations[implType] = addr;
  says: fileGuardian writes the implementation of a type
  for:
  - admin
  - evidence-2
  - upgradeable
  - what
- id: guardian-safe
  call: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  fn: getThreshold()(uint256)
  is: 2
  says: the guardian is a Safe that needs two signatures
  for:
  - notes
- id: restore
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xca17ba75000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  from: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  is: 0x
  says: simulated from the guardian, setting type 1 back to the lending code succeeds
  for:
  - evidence-2
  - upgradeable
  - what
- id: restore-other
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xca17ba75000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same call from another address reverts
  for:
  - notes
- id: file-owner
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xb05e52fd0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  from: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  reverts_with: '0x45f279ab'
  says: a call from the router's owner to file with the Implementation type reverts UnsupportedFile
  for:
  - notes
- id: router-impl
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  says: the router proxy runs 0x292feb19
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  is: 0
  says: the vault holds no WETH at the block
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - evidence-3
- id: liens
  call: '0x0b77c649a7ad34f1e4c6be68e523b35716a69fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  is: 0
  says: the vault holds no loan token at the block
  for:
  - notes
- id: reserve
  storage: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  slot: '0xc8b9e850684c861cb4124c86f9eebbd425d1f899eefe14aef183cd9cd8e16ef2'
  is: 0
  says: the vault's withdraw reserve is 0
  for:
  - notes
- id: delegate
  storage: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  slot: '0x8db05f23e24c991e45d8dd3599daf8e419ee5ab93565cf65b18905286a24ec14'
  is: '0x0000000000000000000000001750723695dbe141155aeb759d5bd9ccbea755c1'
  says: the delegate stored at the vault is 0x17507236
  for:
  - notes
- id: shares
  storage: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  slot: '0x6c9d8be213da072972500acecface6c6d1d5ffbaace52819bc37703107293591'
  is: 499999974266501145
  says: the vault's storage records 0.5 shares
  for:
  - notes
- id: strategist-shares
  storage: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  slot: '0xb857c77c41e400dfbcffc6fc38c8ea4f146199525b3e4537452b74a6e0ba785b'
  is: 179951394371056905
  says: the strategist holds 0.18 of the vault's shares
  for:
  - notes
- id: strategist-code
  code: '0x86d3ee9ff0983bc33b93cc8983371a500f873446'
  is: empty
  says: the strategist account has no code
  for:
  - evidence-3
- id: strategist-nonce
  nonce: '0x86d3ee9ff0983bc33b93cc8983371a500f873446'
  is: 1055
  says: the strategist has sent 1,055 transactions
  for:
  - notes
- id: delegate-code
  code: '0x1750723695dbe141155aeb759d5bd9ccbea755c1'
  is: empty
  says: the delegate account has no code
  for:
  - evidence-3
- id: delegate-nonce
  nonce: '0x1750723695dbe141155aeb759d5bd9ccbea755c1'
  is: 2
  says: the delegate has sent 2 transactions
  for:
  - notes
- id: restored-owner
  call: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  fn: owner()(address)
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  is: '0x86d3ee9ff0983bc33b93cc8983371a500f873446'
  says: with the lending code put back in a simulation, the vault's owner is the strategist 0x86d3ee9f
  for:
  - evidence-1
- id: restored-state
  call: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  fn: getState()(uint256,address,bool,bool,uint256)
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  is:
  - 0
  - '0x1750723695dbe141155aeb759d5bd9ccbea755c1'
  - false
  - false
  - 3
  says: with the lending code put back, the stored delegate is 0x17507236 and the vault is not shut down
  for:
  - notes
- id: restored-epoch
  call: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  fn: processEpoch()()
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  is: []
  says: 'with the lending code put back, the elapsed epoch closes: the reserve is zero'
  for:
  - notes
- id: restored-delegate
  call: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  fn: setDelegate(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x86d3ee9ff0983bc33b93cc8983371a500f873446'
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  is: []
  says: with the lending code put back, the strategist's direct call replaces the delegate
  for:
  - action
  - justification
  - what
- id: restored-delegate-other
  call: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  fn: setDelegate(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  reverts: true
  says: the same call from another address reverts
  for:
  - notes
- id: restored-nonce
  call: '0xade41b3bbbc017fe14e5296e52313d807d2a2958'
  fn: getStrategistNonce()(uint256)
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000deccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  is: 3
  says: with the lending code put back, the vault's strategist nonce is 3
  for:
  - notes
- id: no-1271
  bytecode: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  has: 1626ba7e
  absent: true
  says: the lending code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337'
  has: 20c13b0b
  absent: true
  says: the lending code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ade41b3b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Astaria PublicVault clone 0xade41b3b (214-byte clone with beacon 0x197bb6cd and type 1, running through
    the BeaconProxy 0x1bee3541): the verified lending code (0xDEccDb1b VaultImplementation) validates commitToLien
    signatures by ecrecover and accepts only the vault''s owner() or s.delegate. At block 26,438,999 the router''s
    implementations[1] is the 757-byte sweep code 0xbb3007e0 and the router is paused, so the vault is dormant,
    not retired: the router''s guardian Safe can call fileGuardian to restore a lending implementation and the router
    owner Safe can unpause. PQ-17, INFORMATIONAL, impact liveness, covered (no unfixed), whose left empty at value.usd
    0 (the vault holds no ETH, WETH or lien tokens): the owner can name another delegate without real code by a
    direct setDelegate call and its account can vouch, and the owner loses the lending. Refuter agreed with no objection;
    no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lending code checks ecrecover against owner()/delegate; the router serves sweep code now (dormant, revivable by its guardian), and setDelegate is a direct owner call, so covered; checks pass."
  claims: "44332f0522d73ac5f3cb3e12b3b4d11e129f42deb6be49a4fe26665c40923417"
related: []
---

## What happens

This Astaria vault lent on terms its owner or delegate signed. It is dormant, not retired: the router's guardian Safe can restore its lending code and its owner Safe can lift the pause. Then a signer with real code cannot approve loans; the owner loses the lending until it names another or vouches.

## Evidence

- [The lending code](https://etherscan.io/address/0xdeccdb1b0fd7e8b45190c3a63ce4fc3826f5d337#code) recovers the signer of the loan terms and accepts only the vault's owner or delegate.
- [Astaria's router](https://etherscan.io/address/0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be#readProxyContract) now gives the vault a sweep code without a signature check; its guardian can change that.
- [The vault](https://etherscan.io/address/0xade41b3bbbc017fe14e5296e52313d807d2a2958) holds no ETH or WETH at the block; the strategist and delegate the lending code names have no code.

## Reviewer notes

### Mechanism

The vault is a clone of the verified BeaconProxy 0x1bee3541 and runs what Astaria's router (0x197bb6cd, a proxy to 0x292feb19) returns from getImpl for its type, 1 (PublicVault): at block 26,438,999 a 757-byte sweep code 0xbb3007e0 with only owner() and two token sweeps, no recovery. The verified lending code 0xDEccDb1b was type 1 at block 17,200,000: commitToLien (sent by the borrower or its operator, VaultImplementation.sol line 264) and buyoutLien (line 372) call _validateSignature, where ecrecover (line 292) must give owner(), a fixed argument of the clone (AstariaVaultBase.sol line 37; 0x86d3ee9f), or the stored delegate 0x17507236 (line 305); a zero recovery is refused (line 306). setDelegate (lines 234-237) replaces the delegate by a direct call gated only by msg.sender == owner() (line 235). The signer is the owner or delegate; the owner is the strategist whose vault it is and loses the lending if the signature is refused; under the amended EIP-8151 the signer's account can vouch in the same transaction: covered.

State: dormant, not retired. The guardian Safe (0x369d7114, 2 of 2) can call fileGuardian (AstariaRouter.sol lines 340-351) to set implementations[1] back to a lending code (simulated: succeeds from it); the owner Safe (0x6a55a621, 2 of 3) can lift the pause (line 253; paused is true; simulated: succeeds). The vault holds no ETH, WETH or loan tokens; its reserve is 0 and processEpoch succeeds in a simulation; strategist and delegate have no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: retired: the router's guardian can set type 1 back to the lending code, simulated at the block.
- Ruled out: closed for good: the router's guardian and owner Safes are live, and both calls succeed from them in simulations.
- Ruled out: an ERC-1271 path in the lending code: neither isValidSignature selector is in its code, the recovered address is compared, and a zero recovery is refused.
- Ruled out: a replacement that needs the old signer: setDelegate reads the caller, not a signature.
- Ruled out: a signature checked again later: the terms are checked in the call that opens or buys the loan.
- Ruled out: the router owner setting the implementation through file: a simulated call with the Implementation type reverts UnsupportedFile; only fileGuardian writes implementations.
- Ruled out: a caller gate on buyoutLien: it checks the signature and no caller; commitToLien needs the collateral's holder or operator.
- Ruled out: a fixed gas amount: the recovery gets all remaining gas.
- Ruled out: other tokens the vault may hold: not listed, so the card makes no claim on its holdings.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
