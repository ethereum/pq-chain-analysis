---
id: tokenizedstrategy-c1f281a3-signed-shortcut-lost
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
  address: '0xc1f281a3643f219636f97f6e687a33704950ec84'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
value:
  usd: 30468
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xc1f281a3643f219636f97f6e687a33704950ec84'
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
  call: '0xc1f281a3643f219636f97f6e687a33704950ec84'
  fn: totalSupply()(uint256)
  is: '100107125162'
  says: shares exist at the block
  for:
  - evidence-2
  - what
  - whose
- id: assets
  call: '0xc1f281a3643f219636f97f6e687a33704950ec84'
  fn: totalAssets()(uint256)
  is: '100920718809'
  says: the strategy accounts assets at the block
  for:
  - evidence-2
- id: maxdep-plain
  call: '0xc1f281a3643f219636f97f6e687a33704950ec84'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000001234'
  is: '1899079281191'
  says: a plain address can deposit at the block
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner with no ERC-1271 path (TokenizedStrategy.sol:3335-3338) while approve (3080) stays open; shares and deposits are live at the block."
  claims: "20281fab24e01f2d8020f573e88df6eefc5e0613613666c150f30f9383a9adf1"
related: []
---

## What happens

This Yearn strategy token lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Shares exist and deposits are open.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0xc1f281a3643f219636f97f6e687a33704950ec84) has shares and assets at the block and accepts deposits from a plain address.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of Yearn's TokenizedStrategy at 0xd377919f (impl slot and tokenizedStrategyAddress). permit (TokenizedStrategy.sol lines 3297-3342) calls ecrecover and requires a non-zero result equal to the owner named in the call (3335-3338), then sets the allowance (3340). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (3080-3081) sets msg.sender's allowance with no signature, so the same act stays open by a direct call. Deposits mint shares to receivers (2296-2307).

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover; the ERC-1271 selector 0x1626ba7e is in neither the proxy's nor the implementation's code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a shutdown: isShutdown() is false at the block.
- Ruled out: other copies of this code (414 addresses): their own rows; this card speaks only of this address, whose name, supply and management differ from the parent card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
