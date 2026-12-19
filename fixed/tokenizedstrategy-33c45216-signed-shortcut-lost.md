---
id: tokenizedstrategy-33c45216-signed-shortcut-lost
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
  address: '0x33c45216e121e31f1a8cd24c7e9d0d0c9e29b732'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
value:
  usd: 2002
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x33c45216e121e31f1a8cd24c7e9d0d0c9e29b732'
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
- id: permit-ecrecover
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  line: 3311
  has: address recoveredAddress = ecrecover(
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: permit-approve
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  line: 3340
  has: _approve(_strategyStorage(), recoveredAddress, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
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
  - what
- id: no-1271-own
  bytecode: '0x33c45216e121e31f1a8cd24c7e9d0d0c9e29b732'
  has: 1626ba7e
  absent: true
  says: the strategy's own code has no ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x33c45216e121e31f1a8cd24c7e9d0d0c9e29b732'
  fn: totalSupply()(uint256)
  is: '1231988985'
  says: shares exist at the block
  for:
  - evidence-2
  - what
- id: supply-early
  call: '0x33c45216e121e31f1a8cd24c7e9d0d0c9e29b732'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '1231988985'
  says: the share supply is the same at block 26,000,000
  for:
  - evidence-2
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33c45216e121e31f1a8cd24c7e9d0d0c9e29b732'
  is: '2002194894'
  says: the strategy holds USDC at the block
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (TokenizedStrategy.sol:3335-3338), no ERC-1271 selector, and approve (3080-3081) stays open; supply and USDC are non-zero."
  claims: "2ae67bfd932744fe594f58151e4c6c250f00ea37b04497be326464201ff76d42"
related: []
---

## What happens

This Yearn strategy share token lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works. An EIP-7702 delegation keeps permit. It holds USDC and has shares outstanding.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0x33c45216e121e31f1a8cd24c7e9d0d0c9e29b732) has shares outstanding and holds USDC at the block, with the same share supply at an earlier block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of Yearn's TokenizedStrategy at 0xd377919f (its name() is 'Flex yvUSD/USDC Lender', symbol ysUSDC, asset USDC; the parent card's address is a different deployment with its own name and zero supply). permit (TokenizedStrategy.sol lines 3311-3340) calls ecrecover and requires a non-zero result equal to the owner named in the call, then sets the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 3080-3081) sets the caller's allowance with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover and the selector 0x1626ba7e is in neither the strategy's code nor the TokenizedStrategy code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: whose money the USDC is: not shown by a check, so left empty.
- Ruled out: calls in the last 90 days: not read (no log or transaction listing available); the share supply is unchanged between blocks 26,000,000 and 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
