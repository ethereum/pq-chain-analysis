---
id: continuousvestingmerkledistributor-038a3399-signed-shortcut-lost
format: 2
title: Vesting beneficiaries with real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation is lost for accounts that take real code; a direct delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x038a3399829c2a854be5821f32d34364207d0edf'
  name: ContinuousVestingMerkleDistributor
  code: verified
  code_url: https://etherscan.io/address/0x81ba49a32491669851431ea0cceda767b1005db6#code
  proxy_of: '0x81ba49a32491669851431ea0cceda767b1005db6'
  copies: 25
  family: 7b7d2a366a60d0dd3f2ca589614a1332
  upgradeable: 'no'
  admin: '0xf7f7b850c0e2ee8ec0f003c0de24e5e834be3f96'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes by calling delegate from the beneficiary's own account once it takes real code.
evidence_level: source
checks:
- id: bysig
  source: '0x81ba49a32491669851431ea0cceda767b1005db6'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 133
  - 150
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates the signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x81ba49a32491669851431ea0cceda767b1005db6'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 126
  - 128
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets the caller delegate directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: novote
  source: '0x81ba49a32491669851431ea0cceda767b1005db6'
  file: contracts/claim/factory/AdvancedDistributorInitializable.sol
  lines:
  - 31
  - 32
  has: internal ERC20Votes token that cannot be transferred
  says: voting power is tracked in an internal token that cannot be transferred
  for:
  - what
- id: noapprove
  source: '0x81ba49a32491669851431ea0cceda767b1005db6'
  file: contracts/claim/factory/AdvancedDistributorInitializable.sol
  lines:
  - 203
  - 205
  has: revert("disabled for voting power");
  says: approve, and so permit, always reverts
  for:
  - what
- id: supply
  call: '0x038a3399829c2a854be5821f32d34364207d0edf'
  fn: totalSupply()(uint256)
  is: '0'
  says: no voting power exists at the block
  for:
  - what
- id: token
  call: '0x038a3399829c2a854be5821f32d34364207d0edf'
  fn: token()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the distributed token is USDC
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x038a3399829c2a854be5821f32d34364207d0edf'
  is: '0'
  says: the distributor holds no USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-038a3399-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The clone runs ContinuousVestingMerkleDistributor, which inherits OpenZeppelin ERC20Votes as
    an internal vote tracker. delegateBySig (ERC20Votes.sol lines 133-150) recovers the signer with ECDSA.recover
    over an EIP-712 hash and calls _delegate(signer, delegatee). delegate (lines 126-128) calls _delegate(msg.sender,
    delegatee). permit also recovers a signature, but it ends in _approve, which always reverts (AdvancedDistributorInitializable.sol
    lines 203-205), so permit never succeeds today. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter
    agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer with ECDSA while delegate stays open by a direct call (checks bysig, direct), which is PQ-19: a migration notice rated INFORMATIONAL with liveness impact. Every fact checked passed on the node at the block."
  claims: "3240cbac3f6af9c32cba8ff2e6a31c4c2db1b176086b191b8c7adcd095227e78"
related: []
---

## What happens

This vesting distributor tracks beneficiaries' voting power in a token that cannot be moved. Anyone can submit a signed delegation, checked with ECDSA; a beneficiary whose account takes real code loses it and keeps direct delegate. At the block nobody holds votes here and it holds no USDC.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x81ba49a32491669851431ea0cceda767b1005db6#code) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The clone runs ContinuousVestingMerkleDistributor, which inherits OpenZeppelin ERC20Votes as an internal vote tracker. delegateBySig (ERC20Votes.sol lines 133-150) recovers the signer with ECDSA.recover over an EIP-712 hash and calls _delegate(signer, delegatee). delegate (lines 126-128) calls _delegate(msg.sender, delegatee). permit also recovers a signature, but it ends in _approve, which always reverts (AdvancedDistributorInitializable.sol lines 203-205), so permit never succeeds today.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path: delegateBySig has none (lines 133-150).
- Ruled out: permit as a lost path: it always reverts through _approve (lines 203-205), with or without EIP-8151.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas.
- Ruled out: an unused address: this clone has its own owner and token at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
