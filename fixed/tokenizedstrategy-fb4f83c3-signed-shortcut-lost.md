---
id: tokenizedstrategy-fb4f83c3-signed-shortcut-lost
format: 2
title: Depositor share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb4f83c3923eab7b6254cd2399c206109970f95e'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
value:
  usd: 213108
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfb4f83c3923eab7b6254cd2399c206109970f95e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d377919fa87120584b21279a491f82d5265a139c'
  says: the address runs the Yearn TokenizedStrategy code at 0xd377919f for its share token
  for:
  - what
- id: permit-recover
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 3335
  - 3338
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: permit requires the ecrecover result to equal the owner named in the call, with no ERC-1271 path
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
  call: '0xfb4f83c3923eab7b6254cd2399c206109970f95e'
  fn: totalSupply()(uint256)
  is: '211044545612'
  says: shares exist at the block
  for:
  - evidence-2
  - what
- id: assets
  call: '0xfb4f83c3923eab7b6254cd2399c206109970f95e'
  fn: totalAssets()(uint256)
  is: '213107605170'
  says: the strategy accounts assets at the block
  for:
  - evidence-2
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (TokenizedStrategy.sol:3335-3338) with no ERC-1271 path; approve (3080-3081) is the direct twin; shares and assets exist at the block."
  claims: "b982fda433d7b9e6d61ca912d32826b8e7ff70f431871912388772f0b5fa866f"
related: []
---

## What happens

This Yearn strategy's share token lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is in use: shares exist and it holds assets.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0xfb4f83c3923eab7b6254cd2399c206109970f95e) has shares outstanding and accounts assets at the block.

## Reviewer notes

### Mechanism

The address delegates its share token to Yearn's TokenizedStrategy at 0xd377919f (EIP-1967 slot). permit calls ecrecover and requires a non-zero result equal to the owner named in the call (lines 3335-3338), then sets the allowance (line 3340). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 3080-3081) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (line 3311) and selector 0x1626ba7e is absent from the TokenizedStrategy code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: the parent card's address is a separate deployment (other name, supply and management); only the code is shared.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
