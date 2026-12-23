---
id: beaconproxy-dfb9f179-rotate-signer-before-migrating
format: 2
title: A revived Astaria vault cannot open loans once its signer has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the vault is revived and its signer has real code; the owner can name another signer
  by a direct call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  name: BeaconProxy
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
action: Name a delegate without real code through setDelegate before the signer's account takes real code, if the
  vault is ever revived.
evidence_level: source
checks:
- id: clone
  bytecode: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  has: 731bee35414de2691454bd7090db64ececfb65581f5af4
  says: the vault's code delegates every call to 0x1bee3541, whose verified source is BeaconProxy
  for:
  - proxy_of
  - name
- id: proxy
  source: '0x1bee35414de2691454bd7090db64ececfb65581f'
  file: src/BeaconProxy.sol
  line: 62
  has: _delegate(_getBeacon().getImpl(_getArgUint8(20)));
  says: the vault runs whatever implementation its router returns for its type
  for:
  - name
  - what
  - upgradeable
- id: args
  bytecode: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  has: 197bb6cd6cc9e9abbfdabff23de7435c51d1b7be018f99b0b48b23908da9f727b5083052d5099e6aea
  says: 'the vault''s fixed arguments: router 0x197bb6cd, type 1, strategist 0x8f99b0b4'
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
  says: its dispatcher knows three functions, owner() and two token sweeps, and reverts on everything else
  for:
  - evidence-2
  - justification
  - what
- id: owner-now
  call: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  fn: owner()(address)
  is: '0xdb14ae6c24d72aa31c2a306f630f2977728690c5'
  says: through the vault, owner() now answers the constant the sweeps pay, not the strategist
  for:
  - notes
- id: nonce-now
  call: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  fn: getStrategistNonce()(uint256)
  reverts: true
  says: the lending code's strategist functions no longer answer at the vault
  for:
  - notes
- id: swap
  tx: '0x1f579199e5d7c5064fc34c9f2e42d501677a50d8e2f918286b86e52d7136e3f1'
  ok: true
  says: the transaction in block 17,522,515 that logged the new type 1 implementation
  for:
  - notes
- id: impl-before
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: getImpl(uint8)(address)
  args:
  - 1
  at: 17522514
  is: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  says: one block before the swap the router's type 1 implementation was the lending code 0xd1df3526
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
- id: recover
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  line: 292
  has: address recovered = ecrecover(
  says: the earlier lending code recovered the signer of the loan terms
  for:
  - evidence-1
  - what
- id: compare
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  line: 305
  has: (recovered != owner() && recovered != s.delegate) ||
  says: it accepted the vault's owner or the stored delegate
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-arg
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/AstariaVaultBase.sol
  line: 37
  has: return _getArgAddress(21);
  says: in the lending code the owner is a fixed argument of the clone
  for:
  - what
- id: setdelegate
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  lines:
  - 234
  - 237
  has: s.delegate = delegate_;
  says: in the lending code setDelegate replaces the delegate
  for:
  - action
  - justification
- id: setdelegate-gate
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  line: 235
  has: require(msg.sender == owner());
  says: only the vault's owner could call setDelegate, by a direct call
  for:
  - action
  - justification
- id: sender
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  line: 264
  has: msg.sender != holder &&
  says: commitToLien refused a sender that is not the collateral's holder or its operator
  for:
  - notes
- id: delegate
  storage: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  slot: '0x8db05f23e24c991e45d8dd3599daf8e419ee5ab93565cf65b18905286a24ec14'
  is: '0x1750723695dbe141155aeb759d5bd9ccbea755c1'
  says: the delegate still stored at the vault is 0x17507236
  for:
  - notes
- id: guardian-gate
  source: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  file: src/AstariaRouter.sol
  line: 342
  has: require(msg.sender == address(s.guardian));
  says: fileGuardian is for the router's guardian
  for:
  - admin
  - evidence-2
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
- id: router-impl
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x292feb19ef833978490351cd5e1b2ce9f1f98d8d'
  says: the router proxy runs 0x292feb19
  for:
  - notes
- id: guardian
  storage: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  slot: '0xb5d37468eefb1c75507259f9212a7d55dca0c7d08d9ef7be1cda5c5103eaa894'
  is: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  says: the router's guardian is 0x369d7114
  for:
  - admin
  - what
- id: guardian-safe
  call: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  fn: getThreshold()(uint256)
  is: 2
  says: the guardian is a Safe that needs two signatures
  for:
  - what
- id: restore
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xca17ba75000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1df352681d5ce1d0b1315521f66630d70cae83c'
  from: '0x369d7114ab316cb37826c0871520bdb2c58d410e'
  is: 0x
  says: simulated from the guardian, setting type 1 back to the lending code succeeds
  for:
  - admin
  - evidence-2
  - upgradeable
  - what
- id: restore-other
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  data: '0xca17ba75000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1df352681d5ce1d0b1315521f66630d70cae83c'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same call from another address reverts
  for:
  - notes
- id: restored-owner
  call: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  fn: owner()(address)
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000d1df352681d5ce1d0b1315521f66630d70cae83c'
  is: '0x8f99b0b48b23908da9f727b5083052d5099e6aea'
  says: with the lending code put back in a simulation, the vault's owner is the strategist 0x8f99b0b4 again
  for:
  - notes
- id: restored-delegate
  call: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  fn: setDelegate(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000d1df352681d5ce1d0b1315521f66630d70cae83c'
  from: '0x8f99b0b48b23908da9f727b5083052d5099e6aea'
  is: []
  says: with the lending code put back in a simulation, the strategist's direct call replaces the delegate
  for:
  - action
  - justification
  - what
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
  says: simulated from the router's owner, a Safe, the unpause succeeds
  for:
  - what
- id: router-owner
  call: '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be'
  fn: owner()(address)
  is: '0x6a55a621ff6ad85ded2f4d2568cdf4802ed9e14e'
  says: the router's owner is 0x6a55a621
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  is: 0
  says: the vault holds no WETH
  for:
  - what
- id: weth-before
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  at: 17522515
  is: 1483207652620479071
  says: it held 1.483 WETH when the implementation changed
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  is: 0
  says: the vault holds no ETH
  for:
  - notes
- id: liens
  call: '0x0b77c649a7ad34f1e4c6be68e523b35716a69fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  is: 0
  says: the vault holds no loan token (lien) at the block
  for:
  - notes
- id: liens-then
  call: '0x0b77c649a7ad34f1e4c6be68e523b35716a69fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  at: 17138333
  is: 8
  says: it held 8 lien tokens at block 17,138,333
  for:
  - notes
- id: shares
  storage: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  slot: '0x6c9d8be213da072972500acecface6c6d1d5ffbaace52819bc37703107293591'
  is: '0x19f2be84bf84c01f'
  says: the vault's storage still records 1.8698 shares, which the code it runs cannot redeem
  for:
  - notes
- id: reserve
  storage: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  slot: '0xc8b9e850684c861cb4124c86f9eebbd425d1f899eefe14aef183cd9cd8e16ef2'
  is: '0x1a47e282cca380'
  says: the vault's storage records an unpaid withdraw reserve of 0.0074 WETH
  for:
  - what
- id: before-commit
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/PublicVault.sol
  lines:
  - 439
  - 450
  has: processEpoch();
  says: commitToLien first pays the withdraw reserve, then closes the elapsed epoch
  for:
  - what
- id: reserve-guard
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/PublicVault.sol
  lines:
  - 299
  - 310
  has: revert InvalidState(InvalidStates.WITHDRAW_RESERVE_NOT_ZERO);
  says: the epoch cannot close while the reserve is unpaid
  for:
  - what
- id: restored-epoch-stuck
  call: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  fn: processEpoch()()
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000d1df352681d5ce1d0b1315521f66630d70cae83c'
  from: '0x8f99b0b48b23908da9f727b5083052d5099e6aea'
  reverts_with: '0xd07e89760000000000000000000000000000000000000000000000000000000000000003'
  says: with the lending code put back in a simulation, the epoch cannot close, because the reserve is not zero
  for:
  - notes
- id: restored-epoch-funded
  call: '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a'
  fn: processEpoch()()
  override:
    '0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be':
      stateDiff:
        '0x10e8c67e7be8d9498dd46da115144f522ba7b947043d7c973d4a42b821a78b64': '0x000000000000000000000000d1df352681d5ce1d0b1315521f66630d70cae83c'
    '0xdfb9f179da3573c359ade6c06a6cfeb67db8ab7a':
      stateDiff:
        '0xc8b9e850684c861cb4124c86f9eebbd425d1f899eefe14aef183cd9cd8e16ef2': '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8f99b0b48b23908da9f727b5083052d5099e6aea'
  is: []
  says: 'in the same simulation with the reserve cleared, the epoch closes: this guard can be lifted'
  for:
  - notes
- id: buyout
  source: '0xd1df352681d5ce1d0b1315521f66630d70cae83c'
  file: src/VaultImplementation.sol
  lines:
  - 353
  - 374
  has: _validateSignature(incomingTerms);
  says: buyoutLien checks the same signature
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r3-dfb9f179, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card never names the 0.0074 WETH withdraw reserve, which the lead ruled it must.
    With the lending code restored and the pause lifted, commitToLien still reverts until that reserve is paid.
    Suggested text (297 characters): This Astaria vault lent on terms signed by its owner or delegate. It is dormant:
    Astaria''s guardian Safe can restore its lending code, another Safe can lift the pause, and a 0.0074 WETH withdraw
    reserve must be paid. Then a signer with real code cannot approve loans (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Dormant under the lead''s ruling on #4299 (2026-12-22): moved to rotate-signer-before-migrating,
    PQ-17, covered. The refuter asked for the reserve in What happens and a clearer action; both corrected.'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Dormant under the lead's ruling on #4299 (2026-12-22): moved to rotate-signer-before-migrating, PQ-17, covered. The refuter asked for the reserve in Wh"
  claims: "1802c09a4544705493c17ef8013a7b5146bb6e72c70016937be6aa74cbb4e6d3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: a clone of BeaconProxy whose router now serves a sweep code; two Safes and a WETH reserve can reopen the lending path, and setDelegate replaces the signer by a direct call, so c"
  claims: "10687be4f5379d0077aedf33e4911ec700f29939c657c03eb2ec7b73da2ca75a"
related: []
---

## What happens

This Astaria vault lent on terms signed by its owner or delegate. It is dormant: Astaria's guardian Safe can restore its lending code, another Safe can lift the pause, and a 0.0074 WETH withdraw reserve must be paid. Then a signer with real code cannot approve loans until the owner names another.

## Evidence

- [The earlier lending code](https://etherscan.io/address/0xd1df352681d5ce1d0b1315521f66630d70cae83c#code) recovers the signer of the loan terms and accepts only the vault's owner or delegate.
- [Astaria's router](https://etherscan.io/address/0x197bb6cd6cc9e9abbfdabff23de7435c51d1b7be#readProxyContract) now gives the vault a sweep code without a signature check; its guardian can change that.

## Reviewer notes

### Mechanism

The vault is a clone that runs whatever code Astaria's router names for its type. Until block 17,522,515 (June 2023) that was the lending code 0xd1df3526. There commitToLien, sent by the borrower or its operator, and buyoutLien, which checks no caller in the vault, call _validateSignature: ecrecover (VaultImplementation.sol line 292) must give owner(), a fixed argument of the clone (0x8f99b0b4), or the stored delegate (0x17507236) (line 305). The owner replaces the delegate with setDelegate, a direct call (234-237), also after its own account takes real code: covered.

State: dormant. The vault now runs a 757-byte code with owner() and two token sweeps. Three things reopen it. The router's guardian, a 2-signature Safe (0x369d7114), can name the lending code again through fileGuardian; the call succeeds from it at the block. The router's owner, another Safe, can lift the pause. And the vault owes a withdraw reserve of 0.0074 WETH while it holds none; until that is paid, the restored commitToLien reverts before its signature check. With the reserve cleared in a simulation, that step passes.

The vault holds no ETH, WETH or loan tokens. Its storage still records 1.87 shares that the present code cannot redeem.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: retired: no other address replaced this vault; its own code can be put back (the lead's answer on #4299, 2026-12-22).
- Ruled out: closed for good: two live Safes can reopen it.
- Ruled out: an ERC-1271 path in the lending code: only the recovered address is compared.
- Ruled out: a replacement that needs the old signer: setDelegate reads the caller, not a signature.
- Ruled out: a signature checked again later: the terms are checked in the call that opens or buys the loan.
- Ruled out: other tokens the vault may hold: not listed, so the card makes no claim on its holdings.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
