---
id: pendleaurabbawethswethsy-cb611d0b-signed-shortcut-lost
format: 2
title: Pendle SY holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed approval is lost: a holder whose account has real code can still call approve itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb611d0bd02a74c491b75d51d6ea5558f1887da3'
  name: PendleAuraBbAWethSwethSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xcb611d0bd02a74c491b75d51d6ea5558f1887da3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders to approve spenders by a direct approve call once their accounts take real code; permit stops
  counting.
evidence_level: source
checks:
- id: permit-recover
  source: '0xcb611d0bd02a74c491b75d51d6ea5558f1887da3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 53
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xcb611d0bd02a74c491b75d51d6ea5558f1887da3'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 135
  - 137
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xcb611d0bd02a74c491b75d51d6ea5558f1887da3'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 58
  has: _mint(receiver, amountSharesOut);
  says: shares are minted to the depositor's receiver, so balances belong to holders
  for:
  - whose
- id: supply
  call: '0xcb611d0bd02a74c491b75d51d6ea5558f1887da3'
  fn: totalSupply()(uint256)
  is: '1374454379012127357'
  says: holders own about 1.37 shares at the block
  for:
  - whose
- id: team
  source: '0xcb611d0bd02a74c491b75d51d6ea5558f1887da3'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/BalancerStable/PendleAuraBbAWethSwethSY.sol
  line: 8
  has: contract PendleAuraBbAWethSwethSY is PendleAuraBalancerStableLPSYV2
  says: the verified contract is Pendle's SY wrapper
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb611d0b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleAuraBbAWethSwethSY: permit (PendleERC20Permit.sol 53-54) accepts only the owner''s ECDSA
    signature with no ERC-1271 path; approve (PendleERC20.sol 135-137) sets the caller''s allowance directly and
    pausing does not block it. A holder whose account takes real code loses permit only. Re-rated LOW to INFORMATIONAL
    PQ-19. Not a proxy, not paused, about 1.37 SY held by users. Project pendle rests on the verified contract declaration
    line naming it. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit recovers with ECDSA and must match the owner, approve is direct; the project rests on the verified contract declaration naming Pendle. INFORMATIONAL PQ-19 fits."
  claims: "3a8c59a44de313fc3bb581d5bc876ace1f4660eb40746e1a5a50403b002343ea"
related: []
---

## What happens

This Pendle yield token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xcb611d0bd02a74c491b75d51d6ea5558f1887da3#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller as owner.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit, lines 36-57) builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover and requires signer == owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (PendleERC20, lines 135-139) calls _approve with msg.sender as owner and needs no signature. Neither path goes through the pause hook (_beforeTokenTransfer); the token is not paused at the block anyway. Shares are minted to depositors (SYBase deposit, line 58), so the balances that approvals cover are the holders'. The contract is not a proxy; its total supply at the block is about 1.37 SY.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-57).
- Ruled out: a gas amount fixed in code: OpenZeppelin ECDSA.recover calls the precompile through Solidity's ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: the address is not a proxy, it has supply at the block and nine calls in the 90 days before it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
