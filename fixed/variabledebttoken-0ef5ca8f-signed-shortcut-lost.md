---
id: variabledebttoken-0ef5ca8f-signed-shortcut-lost
format: 2
title: Signed borrow delegation stops for ParaSpace users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegations of users who move to real code stop; approveDelegation still works and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ef5ca8fea137863056dd6642d323c544c89d325'
  name: VariableDebtToken
  project: paraspace
  code: verified
  code_url: https://etherscan.io/address/0x986a94186c0f16ce8d7e14456a3833c6eb6df4be#code
  proxy_of: '0x986a94186c0f16ce8d7e14456a3833c6eb6df4be'
  copies: 28
  family: 83a3ee60b850d0134445e9c4c0008605
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call approveDelegation directly, not sign a delegation, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x986a94186c0f16ce8d7e14456a3833c6eb6df4be'
  file: contracts/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 76
  - 79
  has: delegator == ecrecover(digest, v, r, s)
  says: delegationWithSig accepts the signature only when ecrecover returns the delegator named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0x986a94186c0f16ce8d7e14456a3833c6eb6df4be'
  file: contracts/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 40
  - 45
  has: _approveDelegation(_msgSender(), delegatee, amount);
  says: approveDelegation sets the caller's borrow allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: use-allowance
  source: '0x986a94186c0f16ce8d7e14456a3833c6eb6df4be'
  file: contracts/protocol/tokenization/VariableDebtToken.sol
  lines:
  - 113
  - 115
  has: _decreaseBorrowAllowance(onBehalfOf, user, amount);
  says: the allowance lets another user take on debt in the delegator's name
  for:
  - whose
- id: impl
  storage: '0x0ef5ca8fea137863056dd6642d323c544c89d325'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000986a94186c0f16ce8d7e14456a3833c6eb6df4be'
  says: the address runs the code of 0x986a...f4be
  for:
  - evidence-1
- id: name
  call: '0x0ef5ca8fea137863056dd6642d323c544c89d325'
  fn: name()(string)
  is: ParaSpace Variable Debt Token PPG
  says: the token names ParaSpace on chain
  for:
  - project
  - what
- id: underlying
  call: '0x0ef5ca8fea137863056dd6642d323c544c89d325'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0xBd3531dA5CF5857e7CfAA92426877b022e612cf8'
  says: the reserve's asset is 0xbd35...2cf8
  for:
  - what
- id: underlying-name
  call: '0xbd3531da5cf5857e7cfaa92426877b022e612cf8'
  fn: name()(string)
  is: PudgyPenguins
  says: that asset is PudgyPenguins
  for:
  - what
- id: config
  call: '0x638a98bbb92a7582d07c52ff407d49664dc8b3ee'
  fn: getConfiguration(address)(uint256)
  args:
  - '0xbd3531da5cf5857e7cfaa92426877b022e612cf8'
  is: '374144419156711147060143317175368669251945616113665'
  says: the pool's configuration for the reserve has bit 57 (frozen) set and bit 58 (borrowing enabled) clear
  for:
  - what
- id: supply
  call: '0x0ef5ca8fea137863056dd6642d323c544c89d325'
  fn: scaledTotalSupply()(uint256)
  is: '0'
  says: nobody owes debt in this token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ef5ca8f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ParaSpace variable debt token (PudgyPenguins reserve), a proxy: delegationWithSig accepts a signature
    only when ecrecover returns the delegator, no ERC-1271; approveDelegation grants the same allowance directly:
    PQ-19, INFORMATIONAL. Dormant at the block: the reserve is frozen (bit 57), borrowing off (bit 58), scaledTotalSupply
    0; the pool''s admins could unfreeze it, as the card says. Project paraspace from name() on chain. Refuter agreed
    on every part. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegationWithSig requires ecrecover == delegator, approveDelegation is the direct twin; reserve frozen with borrowing off and no debt at the block, stated as dormant; name() names ParaSpace"
  claims: "50b66e0c810a61e9789ffc79bfd4e24363b71293f2216b15ed7878396421d4e9"
related: []
---

## What happens

This ParaSpace PudgyPenguins debt token lets a user grant borrowing power by ECDSA signature or by calling approveDelegation. A user whose account takes real code loses the signed path only; an EIP-7702 delegation keeps working. Today the reserve is frozen, borrowing is off and no debt is owed.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0x986a94186c0f16ce8d7e14456a3833c6eb6df4be#code) requires ecrecover to return the delegator; approveDelegation sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is 0x986a...f4be. delegationWithSig (DebtTokenBase, lines 48-82) builds the EIP-712 digest, requires ecrecover to return the delegator named in the call, bumps its nonce and sets the borrow allowance. Under EIP-8151 ecrecover returns nothing for a delegator whose account has real code, so the require fails. approveDelegation (lines 40-45) sets the same allowance for msg.sender with no signature. The pool spends the allowance when it mints debt on behalf of the delegator (VariableDebtToken, lines 113-115). At the block the pool's configuration for the PudgyPenguins reserve has the frozen bit (57) set and the borrowing bit (58) clear, and scaledTotalSupply is 0; the pool's admins could unfreeze it, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for delegators with code: delegationWithSig has none (lines 76-79).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and no other party holds a signature that is checked later; nothing breaks with nobody migrating.
- Ruled out: a closed path: the reserve is frozen with borrowing off, but this is a pool setting that its admins can change.
- Ruled out: holdings: the scaffold read no ETH or priced tokens; a debt token holds no assets by design and its transfer functions revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
