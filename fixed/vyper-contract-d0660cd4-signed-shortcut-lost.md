---
id: vyper-contract-d0660cd4-signed-shortcut-lost
format: 2
title: WOOFY holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0660cd418a64a1d44e9214ad8e459324d8157f1'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0xd0660cd418a64a1d44e9214ad8e459324d8157f1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 442
impact: liveness
action: Call approve directly from any holder account that moves to real code, instead of signing a permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd0660cd418a64a1d44e9214ad8e459324d8157f1'
  file: Vyper_contract.vy
  line: 149
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts the allowance only when the ECDSA signature recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd0660cd418a64a1d44e9214ad8e459324d8157f1'
  file: Vyper_contract.vy
  lines:
  - 101
  - 105
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unwoof
  source: '0xd0660cd418a64a1d44e9214ad8e459324d8157f1'
  file: Vyper_contract.vy
  lines:
  - 116
  - 121
  has: assert ERC20(YFI).transfer(receiver, burn_amount)
  says: unwoof burns a holder's WOOFY and pays out the YFI it backs
  for:
  - what
  - whose
- id: yfi-held
  call: '0x0bc529c00c6401aef6d220be8c6ea1667f6ad93e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd0660cd418a64a1d44e9214ad8e459324d8157f1'
  is: '35432002836956505206'
  says: the contract holds about 35.4 YFI deposited by WOOFY holders
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d0660cd4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WOOFY (Vyper): permit accepts only an ECDSA signature recovering to the owner, recovery forwards
    all gas, no ERC-1271; approve stays open. Holds 35.43 YFI backing holders'' WOOFY, so whose is users; no owner
    or admin, action addressed to holders. INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,v,r,s)==owner with no ERC-1271 branch (Vyper_contract.vy:149) while approve (101-105) sets the caller's allowance directly; no other card for this address"
  claims: "6c904abda4e764ba9340d96605db733c9b00e2a0e2936e5f41e88cc52511ca2c"
related: []
---

## What happens

WOOFY wraps YFI deposited by its holders, and its permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0xd0660cd418a64a1d44e9214ad8e459324d8157f1#code) sets the allowance only if ecrecover returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

permit (Vyper_contract.vy, lines 124-153) builds the EIP-712 digest over owner, spender, amount, nonce and expiry, splits the signature into r, s, v and asserts ecrecover(digest, v, r, s) == owner (line 149), then sets allowance[owner][spender] and bumps the nonce. There is no ERC-1271 branch. approve (lines 101-105) sets allowance[msg.sender][spender] with no signature, so the same act stays open to a holder that calls it directly. The ecrecover call forwards all remaining gas (GAS before STATICCALL to address 1 in the runtime code), so no gas amount is fixed. The contract has no owner, no admin and no upgrade path; it holds YFI that woof pulls in and unwoof pays back to holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the bytecode pushes GAS right before the STATICCALL to precompile 1, so all gas is forwarded.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 124-153).
- Ruled out: a locked right: approve (lines 101-105) gives the same allowance by a direct call, and transfer and unwoof need no signature.
- Ruled out: a signature held by another party and checked later: permit is used at once and the holder can always overwrite the allowance with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
