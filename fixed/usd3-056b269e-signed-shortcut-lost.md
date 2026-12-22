---
id: usd3-056b269e-signed-shortcut-lost
format: 2
title: USD3 share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x056b269eb1f75477a8666ae8c7fe01b64dd55ecc'
  name: USD3
  code: verified
  code_url: https://etherscan.io/address/0xd1f1c3f485063712873285bf4ef25ab068f13893#code
  proxy_of: '0xd1f1c3f485063712873285bf4ef25ab068f13893'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
  upgradeable: 'yes'
  admin: '0x41c838664a9c64905537ff410333b9f5964cc596'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: fallback
  source: '0xd1f1c3f485063712873285bf4ef25ab068f13893'
  file: src/usd3/base/BaseStrategyUpgradeable.sol
  lines:
  - 463
  - 473
  has: delegatecall(gas(), _tokenizedStrategyAddress
  says: the fallback delegatecalls the TokenizedStrategy code with the exact calldata
  for:
  - evidence-2
  - what
- id: ts-const
  source: '0xd1f1c3f485063712873285bf4ef25ab068f13893'
  file: src/usd3/base/BaseStrategyUpgradeable.sol
  line: 82
  has: '0xD377919FA87120584B21279a491F82D5265A139c'
  says: the shared TokenizedStrategy address is a constant
  for:
  - evidence-2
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
  call: '0x056b269eb1f75477a8666ae8c7fe01b64dd55ecc'
  fn: totalSupply()(uint256)
  is: '109280972713309'
  says: shares exist at the block
  for:
  - what
  - whose
- id: assets
  call: '0x056b269eb1f75477a8666ae8c7fe01b64dd55ecc'
  fn: totalAssets()(uint256)
  is: '130079890084663'
  says: the strategy accounts assets at the block
  for:
  - what
- id: no-1271-ts
  bytecode: '0xd377919fa87120584b21279a491f82d5265a139c'
  has: 1626ba7e
  absent: true
  says: the TokenizedStrategy code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-impl
  bytecode: '0xd1f1c3f485063712873285bf4ef25ab068f13893'
  has: 1626ba7e
  absent: true
  says: the USD3 implementation has no ERC-1271 selector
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires recoveredAddress == owner (TokenizedStrategy.sol:3335-3338) while approve (3080-3081) stays open without a signature; no ERC-1271 selector; matches PQ-19."
  claims: "e74dee7ac51bc0af7d7000a6bcd61c669fdd0456b0c2caacdc4c3d97e4458e6b"
related: []
---

## What happens

USD3 is a share token that lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is live: shares and assets are nonzero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The fallback](https://etherscan.io/address/0xd1f1c3f485063712873285bf4ef25ab068f13893#code) sends share-token calls such as permit to that shared code.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of the USD3 strategy. USD3 has no permit or approve of its own; its fallback (BaseStrategyUpgradeable.sol 463-470) delegatecalls the Yearn TokenizedStrategy at 0xd377919f, a constant. Its permit (TokenizedStrategy.sol 3335-3338) requires a non-zero ecrecover result equal to the owner named in the call, then sets the allowance (3340). Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (3080-3081) sets the caller's allowance with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover, and selector 0x1626ba7e is in neither the TokenizedStrategy code nor the USD3 implementation.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: not in use: totalSupply and totalAssets are nonzero at the block, so it is not a retired copy.
- Ruled out: other addresses running this shared code are their own rows; this card speaks only of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
