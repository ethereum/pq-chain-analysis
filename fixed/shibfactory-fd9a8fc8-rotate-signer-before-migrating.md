---
id: shibfactory-fd9a8fc8-rotate-signer-before-migrating
format: 2
title: 'ShibFactory: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  name: ShibFactory
  code: verified
  code_url: https://etherscan.io/address/0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424#code
  copies: 2
  family: f525ad54cb5771f46ce5c623d23cd4e3
  upgradeable: 'no'
  admin: '0x038c66bda2e892559295599c32d2c5831a448385'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setPriceSigner before its account takes real code; the owner's setHook can reopen launches.
evidence_level: source
checks:
- id: recover
  source: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  file: src/ShibFactory.sol
  line: 375
  has: if (ECDSA.recover(digest, p.priceSignature) != priceSigner) revert BadPriceSignature();
  says: _verifyPrice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  file: src/ShibFactory.sol
  line: 152
  has: function setPriceSigner
  says: setPriceSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  fn: priceSigner()(address)
  is: '0x038c66bda2e892559295599c32d2c5831a448385'
  says: The signer it keeps in storage is 0x038c66bda2e892559295599c32d2c5831a448385 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x038c66bda2e892559295599c32d2c5831a448385'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sethook-owner
  source: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  file: src/ShibFactory.sol
  line: 124
  has: function setHook(ShibHook hook_) external onlyOwner {
  says: setHook is owner-only
  for:
  - what
  - action
  - notes
- id: sethook-guard
  source: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  file: src/ShibFactory.sol
  lines: [125, 127]
  has: if (address(hook_) == address(0)) revert ZeroAddress();
  says: setHook rejects only the zero address here; it has no one-time guard
  for:
  - what
  - action
  - notes
- id: sethook-no-revert
  bytecode: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  has: 635f7c8ab560e11b
  absent: true
  says: the code holds no HookAlreadySet revert (the other two factories carry it), so a hook can be replaced
  for:
  - what
  - action
  - notes
- id: owner
  call: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  fn: owner()(address)
  is: '0x038c66bda2e892559295599c32d2c5831a448385'
  says: the owner is 0x038c66bda2e892559295599c32d2c5831a448385 at the block
  for:
  - action
  - notes
- id: owner-code
  code: '0x038c66bda2e892559295599c32d2c5831a448385'
  is: empty
  says: 'the owner has no code: an ECDSA key controls it'
  for:
  - action
  - notes
- id: owner-nonce
  nonce: '0x038c66bda2e892559295599c32d2c5831a448385'
  min: 1
  says: the owner has sent transactions, so a live key can call setHook
  for:
  - action
  - notes
- id: hook
  call: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  fn: hook()(address)
  is: '0xf35b84201e7a5ee81649cbefe6736000be7fe8cc'
  says: the factory calls the hook at 0xf35b84201e7a5ee81649cbefe6736000be7fe8cc
  for:
  - what
  - notes
- id: hook-factory
  call: '0xf35b84201e7a5ee81649cbefe6736000be7fe8cc'
  fn: factory()(address)
  is: '0x569c3f80db5ff90f07e76faa2c49359fa87d8880'
  says: the hook's immutable factory is 0x569c3f80db5ff90f07e76faa2c49359fa87d8880, not this factory
  for:
  - what
  - notes
- id: hook-openlaunch
  source: '0xf35b84201e7a5ee81649cbefe6736000be7fe8cc'
  file: src/ShibHook.sol
  line: 115
  has: if (msg.sender != factory) revert NotFactory();
  says: openLaunch reverts unless the hook's factory calls it
  for:
  - what
  - notes
- id: hook-code
  code: '0xf35b84201e7a5ee81649cbefe6736000be7fe8cc'
  is: contract
  says: the hook has code
  for:
  - what
  - notes
- id: hook-not-proxy
  storage: '0xf35b84201e7a5ee81649cbefe6736000be7fe8cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the hook is not a proxy, so its immutable factory cannot change
  for:
  - what
  - notes
- id: paused
  call: '0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424'
  fn: paused()(bool)
  is: false
  says: launches are not paused at the block
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a260a4-0170-77c9-ac77-941cc36465e9, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setHook is onlyOwner with no one-time guard, the hook's immutable factory is another address, and the owner is a live EOA; the signed path is dormant, not closed."
  claims: "50901da48acfa5eb6e5f49a560ef6185f0651bcb1328281b4571eecdcf2c04be"
related: []
---

## What happens

ShibFactory checks an ECDSA signature in _verifyPrice and accepts only its stored signer. Launches are shut today: _create calls the hook's openLaunch, which rejects this factory. The owner's setHook has no one-time guard, so the path is dormant: if it reopens, a signer with real code breaks it.

## Evidence

- [_verifyPrice](https://etherscan.io/address/0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPriceSigner](https://etherscan.io/address/0xfd9a8fc8d3b8fb68ec599f335e3131e8ae242424#code) changes the signer; only the owner can call it.
- The signer at the block is [0x038c…8385](https://etherscan.io/address/0x038c66bda2e892559295599c32d2c5831a448385), an account without code.

## Reviewer notes

### Mechanism

_verifyPrice (src/ShibFactory.sol, line 370) recovers a signer on line 375 and tests it on line 375 against the signer it keeps in storage (priceSigner() returns 0x038c66bda2e892559295599c32d2c5831a448385). Neither isValidSignature selector is in the code, so that account is never asked. setPriceSigner (src/ShibFactory.sol, line 152) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. The launch path is shut at the block: _create (line 260) calls hook.openLaunch (line 284), and ShibHook.openLaunch reverts unless msg.sender is the hook's immutable factory (ShibHook.sol line 115); the hook's factory is 0x569c3f80db5ff90f07e76faa2c49359fa87d8880, not this address. setHook (line 124) has no one-time guard here, so the owner can replace the hook and reopen the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: `_create` calls the hook's `openLaunch`, which reverts `NotFactory` unless `msg.sender` is the hook's immutable `factory`; the hook at 0xf35b…e8cc names 0x569c…8880, not this factory, and the hook is not a proxy. `setHook` is `onlyOwner` and here rejects only the zero address, so the owner (0x038c…8385, an account without code that has sent transactions) can install a hook whose `factory` is this factory and reopen the path. It is not closed for good.
- Ruled out: Not read here: whether a signature recovery can still run. No signature recovery by this address is on record; 1 transaction called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: corrected as dormant for #1319: the hook's openLaunch shuts the signed path, and the owner's setHook can reopen it; migration notice and rating stand.
