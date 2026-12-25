---
id: paraswapdeltaactionstrategy-398baf7b-entry-by-own-signature-only
format: 2
title: Delta action orders stop working for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the solver sends and loses the fill, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x398baf7b5aeafe24f1e21be872269b84f96c2101'
  name: ParaSwapDeltaActionStrategy
  code: verified
  code_url: https://etherscan.io/address/0x398baf7b5aeafe24f1e21be872269b84f96c2101#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d8320fd4c3603703fa72af4e2474781baf469cb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have open Delta action orders filled or cancelled before an account moves to real code; serve such users
  from a deployment asking ERC-1271.
evidence_level: source
checks:
- id: ecdsa
  source: '0x398baf7b5aeafe24f1e21be872269b84f96c2101'
  file: src/core/BaseIntentActionStrategy.sol
  line: 866
  has: 'address signer = ECDSA.recover({hash: hash, signature: intentData.signature});'
  says: the signed action list is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-user
  source: '0x398baf7b5aeafe24f1e21be872269b84f96c2101'
  file: src/core/BaseIntentActionStrategy.sol
  lines:
  - 867
  - 868
  has: if (signer != user) {
  says: the recovered address must equal the user named in the call, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: verify-call
  source: '0x398baf7b5aeafe24f1e21be872269b84f96c2101'
  file: src/core/BaseIntentActionStrategy.sol
  lines:
  - 346
  - 371
  has: '_verifySignature({user: user, intentData: intentData, tokenIn: tokenIn, tokenOut: tokenOut});'
  says: _executeSell verifies the signature before it runs the user's actions
  for:
  - what
- id: delta-gate
  source: '0x398baf7b5aeafe24f1e21be872269b84f96c2101'
  file: src/adapters/paraswap/BaseParaSwapDeltaAdapter.sol
  lines:
  - 96
  - 98
  has: if (msg.sender != DELTA) {
  says: only the Delta settlement contract can call execute
  for:
  - evidence-2
  - what
- id: delta-code
  code: '0x0000000000bbf5c5fd284e657f01bd000933c96d'
  is: contract
  says: the Delta settlement address holds contract code at the block
  for:
  - evidence-2
- id: repay-user
  source: '0x398baf7b5aeafe24f1e21be872269b84f96c2101'
  file: src/core/BaseIntentActionStrategy.sol
  lines:
  - 481
  - 486
  has: 'onBehalfOf: user'
  says: the actions operate the user's own Aave position
  for:
  - whose
- id: sweep-user
  source: '0x398baf7b5aeafe24f1e21be872269b84f96c2101'
  file: src/adapters/paraswap/BaseParaSwapDeltaAdapter.sol
  line: 247
  has: IERC20(token).safeTransfer(user, balance);
  says: tracked leftovers go back to the user
  for:
  - whose
- id: no-1271
  bytecode: '0x398baf7b5aeafe24f1e21be872269b84f96c2101'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - justification
  - what
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-398baf7b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the signature is checked when the agent fills the order, not when the user places it,
    so an order placed before migrating but filled after it reverts. The card should say to have orders filled (or
    cancelled) before moving the account.; action: this contract has no ERC-1271 path and cannot be upgraded (its
    owner can only rescue tokens), so accepting signers with code needs a new deployment that users move to. The
    card should say ''deploy a new strategy that also accepts ERC-1271''. (the card was edited after this answer)'
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ParaSwap Delta action strategy: execute is called only by the Delta settlement contract (lines 96-98)
    and needs the user''s EIP-712 ECDSA signature. The action was corrected after the refuter (fill or cancel orders
    before migrating; a deployment that asks ERC-1271). Stays a candidate with its Delta question. PQ-21, INFORMATIONAL,
    liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the
    signer loses, and another party sends the checking call, which the card''s check names; until the owner rules,
    such rows do not move to fixed/. Corrected by the reader after the refuter: unfixed added and What happens rewritten
    to say who sends.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute is Delta-only and _verifySignature requires ECDSA.recover == user (lines 864-867), no 1271; checks ok; candidate with its Delta ques; sender gate checked: PQ-21, unfixed no-vouch per lead ruli"
  claims: "3557e4948d9f4e5dd71f734fcd27c4158c29942c8ca8a385b15a76dbe3ebbc88"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the solver sends the call and loses the fill when the user's signature fails, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The solver sends the call and loses the fill if the user's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "608d68d1a0eb5e8c4e260103459b12cef9da308224256823194170142cd44fec"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delta-gate and match-user show the solver's settlement sends and its fill reverts when the user's signature fails, so its side loses: covered"
  claims: "608d68d1a0eb5e8c4e260103459b12cef9da308224256823194170142cd44fec"
related: []
---

## What happens

This contract runs a user's ECDSA-signed list of Aave actions when ParaSwap's Delta settlement calls it with a solver's fill of the user's order. The solver sends the call and loses the fill if that signature fails, so it can call the user's wallet first, which vouches.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x398baf7b5aeafe24f1e21be872269b84f96c2101#code) recovers the signer with ECDSA and reverts unless it equals `user`.
- [execute](https://etherscan.io/address/0x398baf7b5aeafe24f1e21be872269b84f96c2101#code) reverts unless the caller is the Delta settlement contract.

## Reviewer notes

### Mechanism

execute (BaseParaSwapDeltaAdapter.sol, lines 88-147) reverts unless msg.sender is the DELTA constant 0x0000000000bbF5c5Fd284e657F01Bd000933C96D, pulls the solver's tokenIn, and calls _executeSell. _executeSell (BaseIntentActionStrategy.sol, lines 335-372) decodes the ActionIntentData and calls _verifySignature (lines 841-870), which checks the deadline, hashes the action list and amounts with EIP-712, consumes the user's nonce, recovers the signer with OpenZeppelin ECDSA.recover and reverts with InvalidSignature unless it equals the user argument. It then runs the actions on the user's Aave position (repay, withdraw of the user's aTokens, borrow on the user's credit delegation, supply on behalf of the user, flash loans) and sweeps tracked leftovers to the user (line 247). No path asks the user's account through ERC-1271, and no function lets a user run an action list by a direct call without a signature. The solver sends the call and loses the fill when the user's signature fails, so it can call the user's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verifySignature has none (lines 841-870), and the runtime code holds no 0x1626ba7e selector.
- Ruled out: funds locked by migrating: the actions only operate the user's Aave position, which the user can still repay, withdraw or borrow from directly on the Aave pool; the contract keeps nothing for the user between transactions (leftovers are swept to the user at line 247).
- Ruled out: a proxy or upgrade: the scaffold read no proxy slots and no delegatecall; owner() is an account with no code at the block, and its powers are the Rescuable token rescue (whoCanRescue returns owner, line 57-58), not the signature check.
- Ruled out: a rated issue: the recovery goes through ECDSA.recover with all remaining gas, so no fixed gas amount is on the path.

### Questions

- Whether the Delta settlement contract also checks the user's own signature (and how, ECDSA or ERC-1271) before it calls execute is not shown here; its code was not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
