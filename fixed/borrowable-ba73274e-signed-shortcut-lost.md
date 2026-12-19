---
id: borrowable-ba73274e-signed-shortcut-lost
format: 2
title: Impermax lending pool loses permit for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals fail once a holder's account takes real code; approve and borrowApprove by direct
  call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba73274e749938d0442f106f3b4abb8f9fcc0ea5'
  name: Borrowable
  code: verified
  code_url: https://etherscan.io/address/0xba73274e749938d0442f106f3b4abb8f9fcc0ea5#code
  copies: 71
  family: 8c9e836d154791272b3028684a882adb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve by direct call, not by signature, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xba73274e749938d0442f106f3b4abb8f9fcc0ea5'
  file: ImpermaxERC20.sol
  lines:
  - 94
  - 95
  has: recoveredAddress == owner
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xba73274e749938d0442f106f3b4abb8f9fcc0ea5'
  file: ImpermaxERC20.sol
  lines:
  - 100
  - 102
  has: _checkSignature(owner, spender, value, deadline, v, r, s, PERMIT_TYPEHASH);
  says: permit sets an allowance on a checked signature
  for:
  - evidence-1
  - what
- id: bpermit
  source: '0xba73274e749938d0442f106f3b4abb8f9fcc0ea5'
  file: BAllowance.sol
  lines:
  - 30
  - 32
  has: _checkSignature(owner, spender, value, deadline, v, r, s, BORROW_PERMIT_TYPEHASH);
  says: borrowPermit sets a borrow allowance on a checked signature
  for:
  - evidence-1
  - what
- id: approve
  source: '0xba73274e749938d0442f106f3b4abb8f9fcc0ea5'
  file: ImpermaxERC20.sol
  lines:
  - 67
  - 68
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance by direct call
  for:
  - action
  - justification
  - what
- id: bapprove
  source: '0xba73274e749938d0442f106f3b4abb8f9fcc0ea5'
  file: BAllowance.sol
  lines:
  - 15
  - 16
  has: _borrowApprove(msg.sender, spender, value);
  says: borrowApprove sets the caller's borrow allowance by direct call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba73274e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An Impermax lending pool (Borrowable): permit and borrowPermit set an allowance or borrow allowance
    on an EIP-712 signature that _checkSignature recovers with ecrecover and requires to equal the named owner;
    approve and borrowApprove set the same allowances by the holder''s own call. A holder whose account takes real
    code loses only the signed route, so this is a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL.
    No ERC-1271 path, no fixed gas. The card covers this address only, not its 70 copies. The refuter agreed on
    every part. Read by the reader against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/borrowPermit require ecrecover(digest)==owner (ImpermaxERC20.sol:94-95, _checkSignature), while approve/borrowApprove set the same allowances by direct msg.sender call"
  claims: "36b4236720fafe7d36ff57566739e7d53c348abbfd18bdfabbbad5087a4c4f6f"
related: []
---

## What happens

This lending pool lets a holder approve a spender or a borrower by an ECDSA signature checked against the owner named in the call. A holder whose account takes real code can no longer sign these; an EIP-7702 delegation keeps working, and the holder can still approve by calling directly.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xba73274e749938d0442f106f3b4abb8f9fcc0ea5#code) recovers the signer with ecrecover and requires it to equal the owner; permit and borrowPermit use it.

## Reviewer notes

### Mechanism

permit and borrowPermit call _checkSignature (ImpermaxERC20.sol 85-96), which builds the EIP-712 digest, recovers with ecrecover and requires the result to be nonzero and equal to owner, then sets allowance or borrowAllowance. approve (ImpermaxERC20.sol 67) and borrowApprove (BAllowance.sol 15) set the same allowances for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 71 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _checkSignature has none (lines 85-96).
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all gas.
- Ruled out: 70 other addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
