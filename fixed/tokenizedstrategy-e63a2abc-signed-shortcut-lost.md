---
id: tokenizedstrategy-e63a2abc-signed-shortcut-lost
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
  address: '0xe63a2abc24cd9538398d825a4bfe5778d25687df'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xe63a2abc24cd9538398d825a4bfe5778d25687df'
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
- id: no-1271-impl
  bytecode: '0xd377919fa87120584b21279a491f82d5265a139c'
  has: 1626ba7e
  absent: true
  says: the TokenizedStrategy code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-own
  bytecode: '0xe63a2abc24cd9538398d825a4bfe5778d25687df'
  has: 1626ba7e
  absent: true
  says: the proxy's own code has no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0xe63a2abc24cd9538398d825a4bfe5778d25687df'
  fn: totalSupply()(uint256)
  is: '5970754359366'
  says: 5,970,754 shares (6 decimals) exist at the block
  for:
  - evidence-2
  - what
- id: assets
  call: '0xe63a2abc24cd9538398d825a4bfe5778d25687df'
  fn: totalAssets()(uint256)
  is: '6072235470490'
  says: the strategy accounts 6,072,235 USDC of assets at the block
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner with no ERC-1271 (TokenizedStrategy.sol:3335-3338); approve (3080-3081) stays open; no duplicate at this address."
  claims: "62ed721b49bad88c3daec3edb1c86e267a76c33e68d9920bfb3cce23db25c976"
related: []
---

## What happens

This Yearn strategy token lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It has 5.97 million shares and 6.07 million USDC in assets.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0xe63a2abc24cd9538398d825a4bfe5778d25687df) has 5.97 million shares outstanding and 6.07 million USDC of assets at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to Yearn's TokenizedStrategy at 0xd377919f, which holds the share token. permit (lines 3297-3342) calls ecrecover and requires a non-zero result equal to the owner named in the call (lines 3335-3338), then sets the allowance (line 3340). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 3080-3081) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover and the selector 0x1626ba7e is in neither the proxy's code nor the implementation's.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: not in use: unlike the parent card's copy (dormant, 0 shares), this address has shares and assets at the block; supply and assets, name and management differ from the parent's.
- Ruled out: who the shareholders are, and whose money it is: not read, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
