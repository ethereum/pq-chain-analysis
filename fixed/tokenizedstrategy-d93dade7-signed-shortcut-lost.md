---
id: tokenizedstrategy-d93dade7-signed-shortcut-lost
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
  address: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
value:
  usd: 173204
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the address runs the Yearn TokenizedStrategy code at 0xd377919f for its share token
  is: '0x000000000000000000000000d377919fa87120584b21279a491f82d5265a139c'
  for:
  - what
- id: ts-address
  call: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  fn: tokenizedStrategyAddress()(address)
  says: the strategy names the same TokenizedStrategy code
  is: '0xd377919fa87120584b21279a491f82d5265a139c'
  for:
  - notes
- id: permit-recover
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  says: permit requires the ecrecover result to equal the owner named in the call, with no ERC-1271 path
  lines:
  - 3335
  - 3338
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ecrecover
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  says: the recovery is the ecrecover precompile
  line: 3311
  has: address recoveredAddress = ecrecover(
  for:
  - evidence-1
- id: approve-direct
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  says: approve sets the caller's own allowance with no signature
  lines:
  - 3080
  - 3081
  has: _approve(_strategyStorage(), msg.sender, spender, amount);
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
  bytecode: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  has: 1626ba7e
  absent: true
  says: the strategy's own code has no ERC-1271 selector
  for:
  - what
- id: supply
  call: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  fn: totalSupply()(uint256)
  says: 600,872 ysUSDC shares exist at the block
  is: '600872373588'
  for:
  - evidence-2
  - what
- id: assets
  call: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  fn: totalAssets()(uint256)
  says: the strategy accounts 607,188 USDC of assets at the block
  is: '607188811292'
  for:
  - evidence-2
  - what
- id: asset
  call: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  fn: asset()(address)
  says: the strategy's asset is USDC
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  for:
  - notes
- id: name
  call: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  fn: name()(string)
  says: the strategy's name at the block
  is: Flex yvUSD/USDC Lender
  for:
  - notes
- id: shutdown
  call: '0xd93dade7ac8b5d1687da5d074835cb4404dee8ba'
  fn: isShutdown()(bool)
  says: the strategy is not shut down
  is: 'false'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires recoveredAddress == owner (TokenizedStrategy.sol:3335-3338), no ERC-1271 in either code, approve (3080) stays open; all checks ok at the block."
  claims: "cf7d922774cb4fa636f604cb308acfb54714b89a218b5f8e166a44fd893512ff"
related: []
---

## What happens

This Yearn strategy issues ysUSDC shares that a holder can approve by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is live: 600,872 shares over 607,188 USDC.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0xd93dade7ac8b5d1687da5d074835cb4404dee8ba) has 600,872 shares over 607,188 USDC at the block.

## Reviewer notes

### Mechanism

The address is Yearn's 'Flex yvUSD/USDC Lender' strategy and delegates its share token to TokenizedStrategy at 0xd377919f (EIP-1967 slot and tokenizedStrategyAddress). permit (TokenizedStrategy.sol, lines 3297-3342) calls ecrecover and requires a non-zero result equal to the owner named in the call (3335-3338), then sets the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (3080-3081) sets msg.sender's allowance with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit only calls ecrecover and selector 1626ba7e is in neither the strategy's code nor the TokenizedStrategy code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: not in use: it holds 607,188 USDC of assets and is not shut down.
- Ruled out: whose money: not read; who holds the shares is not shown by a check, so whose is left empty.
- Ruled out: other addresses running this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
