---
id: tokenizedstrategy-7130570b-signed-shortcut-lost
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
  address: '0x7130570bcefcedbe9d15b5b11a33006156460f8f'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
value:
  usd: 1849900
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x7130570bcefcedbe9d15b5b11a33006156460f8f'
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
  - evidence-2
  - whose
- id: supply
  call: '0x7130570bcefcedbe9d15b5b11a33006156460f8f'
  fn: totalSupply()(uint256)
  is: '1813235233815'
  says: shares exist at the block
  for:
  - evidence-2
  - what
  - whose
- id: assets
  call: '0x7130570bcefcedbe9d15b5b11a33006156460f8f'
  fn: totalAssets()(uint256)
  is: '1849833330430'
  says: the strategy accounts assets at the block
  for:
  - evidence-2
  - what
- id: no-1271-impl
  bytecode: '0xd377919fa87120584b21279a491f82d5265a139c'
  has: 1626ba7e
  absent: true
  says: the TokenizedStrategy code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-own
  bytecode: '0x7130570bcefcedbe9d15b5b11a33006156460f8f'
  has: 1626ba7e
  absent: true
  says: the strategy's own code has no ERC-1271 selector
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires recoveredAddress == owner (TokenizedStrategy.sol:3335-3338) with no ERC-1271; approve (3080-3081) stays open, matching PQ-19; shares exist at the block."
  claims: "05787c8998d24927cd7ae623b70336da76ee6c837f18b15d31bc851a93648c57"
related: []
---

## What happens

This Yearn strategy's share token accepts an approval by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is live: shares and assets exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0x7130570bcefcedbe9d15b5b11a33006156460f8f) has shares and assets at the block; deposits mint shares to the receiver.

## Reviewer notes

### Mechanism

The address delegates its share token to Yearn's TokenizedStrategy at 0xd377919f (EIP-1967 slot and tokenizedStrategyAddress). permit (TokenizedStrategy.sol, lines 3297-3342) hashes the EIP-712 Permit struct, calls ecrecover and requires a non-zero result equal to the owner named in the call (lines 3335-3338), then sets the allowance (line 3340). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 3080-3081) sets the caller's allowance with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover, and selector 0x1626ba7e is in neither this code nor the TokenizedStrategy code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: this address differs from the parent card's copy: it has its own name, a live supply and assets, and a contract as management; the parent was dormant.
- Ruled out: other addresses running this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
