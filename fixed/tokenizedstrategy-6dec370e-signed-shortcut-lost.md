---
id: tokenizedstrategy-6dec370e-signed-shortcut-lost
format: 2
title: Strategy share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dec370efa894d48d8c55012b0cd6f3c1c7c4616'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
value:
  usd: 1823
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x6dec370efa894d48d8c55012b0cd6f3c1c7c4616'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d377919fa87120584b21279a491f82d5265a139c'
  says: the address runs the Yearn TokenizedStrategy code at 0xd377919f
  for:
  - what
- id: name
  call: '0x6dec370efa894d48d8c55012b0cd6f3c1c7c4616'
  fn: name()(string)
  is: Asymmetry tBTC LB Strategy
  says: the strategy's name at the block
  for:
  - what
- id: permit-recover
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 3335
  - 3338
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: permit requires the ecrecover result to equal the owner, with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 3080
  - 3081
  has: _approve(_strategyStorage(), msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 2296
  - 2307
  has: _mint(S, receiver, shares);
  says: a deposit takes the depositor's asset and mints shares to the receiver
  for:
  - whose
- id: supply
  call: '0x6dec370efa894d48d8c55012b0cd6f3c1c7c4616'
  fn: totalSupply()(uint256)
  is: '53793046446878280'
  says: shares exist at the block
  for:
  - evidence-2
  - what
- id: assets
  call: '0x6dec370efa894d48d8c55012b0cd6f3c1c7c4616'
  fn: totalAssets()(uint256)
  is: '53658157443486333'
  says: the strategy accounts assets at the block
  for:
  - evidence-2
  - what
- id: shutdown
  call: '0x6dec370efa894d48d8c55012b0cd6f3c1c7c4616'
  fn: isShutdown()(bool)
  is: 'false'
  says: the strategy is not shut down
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner with no ERC-1271 path (TokenizedStrategy.sol:3335-3338) and approve (3080-3081) stays open; live strategy, not a duplicate of other addresses' cards."
  claims: "4c6800bd95cb0ed4a8bbb5cef5fd7b8dae4ab78259afdda2aaa3d566594703e8"
related: []
---

## What happens

This Yearn strategy token (Asymmetry tBTC LB Strategy) lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is live: shares and assets are held.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0x6dec370efa894d48d8c55012b0cd6f3c1c7c4616) has shares and assets at the block and is not shut down.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of Yearn's TokenizedStrategy at 0xd377919f, the same implementation as the filed card's strategy. permit (TokenizedStrategy.sol lines 3297-3342) calls ecrecover (line 3311) and requires a non-zero result equal to the owner (3335-3338), then sets the allowance (3340). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (3080-3081) sets msg.sender's allowance with no signature. Deposits (2296-2307) mint shares to the receiver.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover; selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: this is a different deployment from the parent card's: other name, asset, supply and management; the parent is dormant, this one is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
