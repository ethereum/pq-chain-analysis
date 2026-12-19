---
id: tokenizedstrategy-074134a2-signed-shortcut-lost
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
  address: '0x074134a2784f4f66b6ced6f68849382990ff3215'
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
  storage: '0x074134a2784f4f66b6ced6f68849382990ff3215'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d377919fa87120584b21279a491f82d5265a139c'
  says: the address runs the Yearn TokenizedStrategy code at 0xd377919f for its share token
  for:
  - what
- id: symbol
  call: '0x074134a2784f4f66b6ced6f68849382990ff3215'
  fn: symbol()(string)
  is: ysUSDC
  says: the share token's symbol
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
- id: supply
  call: '0x074134a2784f4f66b6ced6f68849382990ff3215'
  fn: totalSupply()(uint256)
  is: '2121359483037'
  says: shares exist at the block
  for:
  - evidence-2
- id: assets
  call: '0x074134a2784f4f66b6ced6f68849382990ff3215'
  fn: totalAssets()(uint256)
  is: '2405622694479'
  says: the strategy accounts about 2.4 million USDC (6 decimals) at the block
  for:
  - evidence-2
  - what
- id: supply-earlier
  call: '0x074134a2784f4f66b6ced6f68849382990ff3215'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '2123635635316'
  says: shares existed at an earlier block too
  for:
  - notes
- id: no-1271-impl
  bytecode: '0xd377919fa87120584b21279a491f82d5265a139c'
  has: 1626ba7e
  absent: true
  says: the TokenizedStrategy code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-own
  bytecode: '0x074134a2784f4f66b6ced6f68849382990ff3215'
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires recoveredAddress == owner (TokenizedStrategy.sol:3335-3338) with no ERC-1271 path, and approve (3080-3081) stays open: exactly PQ-19; no duplicate at this address."
  claims: "27647b5dedd353d95c68367829dc190db2a1f587758a856c446dc159dff9540d"
related: []
---

## What happens

This Yearn strategy share token (ysUSDC) lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It accounts about 2.4 million USDC.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0x074134a2784f4f66b6ced6f68849382990ff3215) has shares outstanding and accounts about 2.4 million USDC at the block.

## Reviewer notes

### Mechanism

The address delegates its share token to Yearn's TokenizedStrategy at 0xd377919f (EIP-1967 slot, tokenizedStrategyAddress). permit (TokenizedStrategy.sol lines 3335-3340) calls ecrecover, requires a non-zero result equal to the owner named in the call, then sets the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 3080-3081) sets msg.sender's allowance with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover; the selector 0x1626ba7e is in neither this address's code nor the TokenizedStrategy code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: not in use: supply and assets are nonzero at the pinned block and at block 26,000,000.
- Ruled out: the parent card's state (name USD Hub QQQon, no shares, closed deposits) does not apply here: this address is Morpho Steakhouse USDC Compounder with shares outstanding; whose money it is is not shown, so left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
