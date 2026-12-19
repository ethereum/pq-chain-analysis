---
id: susd3-f6895551-signed-shortcut-lost
format: 2
title: sUSD3 share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf689555121e529ff0463e191f9bd9d1e496164a7'
  name: sUSD3
  code: verified
  code_url: https://etherscan.io/address/0x6093d95f6c102163d19f5681e7d84997060bbaed#code
  proxy_of: '0x6093d95f6c102163d19f5681e7d84997060bbaed'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
  upgradeable: 'yes'
  admin: '0xecda55c32966b00592ed3922e386063e1bc752c2'
value:
  usd: 30
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: fallback
  source: '0x6093d95f6c102163d19f5681e7d84997060bbaed'
  file: src/usd3/base/BaseStrategyUpgradeable.sol
  line: 82
  has: address public constant tokenizedStrategyAddress = 0xD377919FA87120584B21279a491F82D5265A139c;
  says: the token delegates its share functions to the TokenizedStrategy at 0xd377919f
  for:
  - what
- id: ts-address
  call: '0xf689555121e529ff0463e191f9bd9d1e496164a7'
  fn: tokenizedStrategyAddress()(address)
  is: '0xD377919FA87120584B21279a491F82D5265A139c'
  says: the live token names the same TokenizedStrategy code
  for:
  - notes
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
  bytecode: '0x6093d95f6c102163d19f5681e7d84997060bbaed'
  has: 1626ba7e
  absent: true
  says: the sUSD3 code has no ERC-1271 selector
  for:
  - what
- id: no-1271-ts
  bytecode: '0xd377919fa87120584b21279a491f82d5265a139c'
  has: 1626ba7e
  absent: true
  says: the TokenizedStrategy code has no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0xf689555121e529ff0463e191f9bd9d1e496164a7'
  fn: totalSupply()(uint256)
  is: '6509149158918'
  says: shares exist at the block
  for:
  - evidence-2
  - what
- id: supply-early
  call: '0xf689555121e529ff0463e191f9bd9d1e496164a7'
  fn: totalSupply()(uint256)
  at: 25500000
  is: '6520794194374'
  says: shares existed at an earlier block
  for:
  - what
- id: assets
  call: '0xf689555121e529ff0463e191f9bd9d1e496164a7'
  fn: totalAssets()(uint256)
  is: '7339067547525'
  says: the token accounts assets at the block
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (TokenizedStrategy.sol:3335-3338), no ERC-1271 in either code, and approve (3080) stays open: PQ-19 as written."
  claims: "caf0d540fa73be525d30df4b43c366a127cc5f08fa6f371be9953fa092faec55"
related: []
---

## What happens

This sUSD3 share token lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is live: shares and assets exist.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The token](https://etherscan.io/address/0xf689555121e529ff0463e191f9bd9d1e496164a7) has shares outstanding and accounts assets at the block.

## Reviewer notes

### Mechanism

The proxy runs sUSD3 (0x6093d95f). Its fallback delegatecalls the constant TokenizedStrategy 0xd377919f for every function the contract does not define; sUSD3 and its bases define no permit or approve (only deposit, transfer, transferFrom, availableDepositLimit are overridden), so both run in TokenizedStrategy. permit (lines 3297-3342) calls ecrecover and requires a non-zero result equal to the owner named in the call (3335-3338), then sets the allowance (3340). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (3080-3081) sets msg.sender's allowance with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover, and selector 0x1626ba7e is in neither the proxy, the sUSD3 code nor the TokenizedStrategy code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: not in use: the token has shares and assets at the block and at an earlier block; this card does not read its calls in the last 90 days.
- Ruled out: other addresses running TokenizedStrategy are their own rows; this card speaks only of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
