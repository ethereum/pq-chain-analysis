---
id: erc4626debttoken-630b0f28-signed-shortcut-lost
format: 2
title: Ammalgam debt token permit stops working for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost when an account takes real code; approveDebt still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  name: ERC4626DebtToken
  project: ammalgam
  code: verified
  code_url: https://etherscan.io/address/0x630b0f2891cddfa51cd66de09479e2a08468d54c#code
  copies: 20
  family: e4e5d735485bf0ab6ba4f6927d67dda4
  upgradeable: 'no'
  admin: '0x76c294c429a58c5864d324e215524ea8f7171088'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell users whose accounts take real code to set debt allowances with approveDebt instead of a signed permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  file: lib/core-v1/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  file: lib/core-v1/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: approve-debt
  source: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  file: lib/core-v1/contracts/tokens/ERC20DebtBase.sol
  lines:
  - 55
  - 59
  has: _approve(receiver, spender, amount);
  says: approveDebt sets the caller's allowance for a spender without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: spend-allowance
  source: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  file: lib/core-v1/contracts/tokens/ERC20DebtBase.sol
  lines:
  - 74
  - 75
  has: _spendAllowance(receiver, spender, amount);
  says: transferFrom spends the receiver's allowance before moving debt to the receiver
  for:
  - what
  - whose
- id: sel-permit
  selector: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - evidence-1
- id: sel-approve-debt
  selector: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  fn: approveDebt(address,uint256)
  says: approveDebt is in the deployed code
  for:
  - action
  - evidence-2
- id: name
  call: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  fn: name()(string)
  is: Ammalgam Borrowed ammVWETH
  says: the token names itself an Ammalgam borrow token
  for:
  - project
  - what
- id: supply
  call: '0x630b0f2891cddfa51cd66de09479e2a08468d54c'
  fn: totalSupply()(uint256)
  is: 0
  says: no debt shares of this token are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-630b0f28, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ammalgam debt token (Ammalgam Borrowed ammVWETH, owner its pair): permit uses plain ecrecover
    with no ERC-1271 path; approveDebt sets the same debt allowance by direct call (plain approve of a non-zero
    amount reverts). Re-rated LOW to INFORMATIONAL, PQ-19: only a holder whose account takes real code loses permit.
    Supply 0 and 0 ETH at the block. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol 61-66 recover, compare, approve; approveDebt (ERC20DebtBase 55-59) direct; name Ammalgam Borrowed ammVWETH, supply 0"
  claims: "5d3a93a8da60513e3fb75fff5248d488071d1c1cd2bd3b4925e0bdc2f4b4b488"
related: []
---

## What happens

This Ammalgam debt token lets a user allow a spender to move debt to the user, by signed permit or by calling approveDebt. A user whose account takes real code can no longer use permit; approveDebt still works, as does permit with an EIP-7702 delegation. No debt is outstanding in it at the block.

## Evidence

- [permit](https://etherscan.io/address/0x630b0f2891cddfa51cd66de09479e2a08468d54c#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [approveDebt](https://etherscan.io/address/0x630b0f2891cddfa51cd66de09479e2a08468d54c#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 44-67) hashes the EIP-712 message, recovers the signer with ECDSA.recover (line 61), reverts unless it equals owner (line 62), then calls _approve(owner, spender, value). ERC20DebtBase does not override permit. In this debt token the allowance belongs to the receiver of debt: transferFrom spends the receiver's allowance (ERC20DebtBase line 74) before moving debt to it. approveDebt (lines 55-59) sets the caller's allowance directly, any amount; approve reverts for non-zero amounts (lines 33-38). Under EIP-8151 a user whose account has real code recovers nothing, so permit reverts for it; approveDebt from the account still works. The token's owner and pair is 0x76c2...1088; totalSupply, read from the pair, is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: ERC-1271: permit uses ECDSA.recover only (ERC20Permit line 61), so no second path for signers with code exists, but approveDebt gives the direct path.
- Ruled out: a rated issue: nothing rechecks a held signature later, and no fixed gas amount is given to the precompile; the dossier lists no replays for this code family.
- Ruled out: other copies: the family has 20 addresses; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
