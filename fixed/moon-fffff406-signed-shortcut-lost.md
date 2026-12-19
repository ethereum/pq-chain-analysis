---
id: moon-fffff406-signed-shortcut-lost
format: 2
title: MOON holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  name: Moon
  code: verified
  code_url: https://etherscan.io/address/0xfffff406d39a1690574b46793f9613fe6b7fffff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts run real code.
evidence_level: source
checks:
- id: recover
  source: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  file: contracts/Moon.sol
  line: 307
  has: signer = ecrecover(digest, v, r, s);
  says: the permit signer is recovered with plain ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  file: contracts/Moon.sol
  lines:
  - 275
  - 276
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  file: contracts/Moon.sol
  lines:
  - 250
  - 251
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's only guards before the signature are the signer-chosen deadline and a non-zero owner
  for:
  - what
- id: nonce
  source: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  file: contracts/Moon.sol
  lines:
  - 279
  - 284
  has: _approve(owner, spender, value);
  says: after the signature check permit bumps the owner's nonce and sets the allowance
  for:
  - what
- id: approve
  source: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  file: contracts/Moon.sol
  lines:
  - 335
  - 341
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance directly through the same _approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permitsel
  selector: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: no1271
  selector: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: nopause
  selector: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  fn: paused()
  absent: true
  says: the code has no pause flag getter
  for:
  - what
- id: noowner
  selector: '0xfffff406d39a1690574b46793f9613fe6b7fffff'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fffff406, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MOON token: permit accepts only an ECDSA signature traced to the holder, no ERC-1271, no owner or
    pause; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 (re-rated
    from LOW: a migration notice); live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with plain ecrecover and requires signer == owner (Moon.sol 275-276, 307), guarded only by deadline/non-zero owner (250-251); approve (335-341) sets the same allowance directly"
  claims: "44eefa02aba82364fca999f7860bbfd463419a12f9c1a95f925fc9d03e6d2e88"
related: []
---

## What happens

MOON's permit sets an allowance when an ECDSA signature recovers to the holder. It is live: it checks only the deadline and the holder's nonce, and has no pause or owner. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xfffff406d39a1690574b46793f9613fe6b7fffff#code) recovers the signer with ecrecover and requires it to equal the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xfffff406d39a1690574b46793f9613fe6b7fffff#code) lets the holder set the same allowance by calling the token directly.

## Reviewer notes

### Mechanism

permit (Moon.sol 241-285) checks the deadline and a non-zero owner (250-251), builds the EIP-712 digest with the owner's nonce, recovers the signer in _recoverPermitSigner (289-309: low-s, v 27/28, plain ecrecover forwarding all gas, non-zero result) and requires signer == owner (276). It then bumps the nonce and calls _approve (280-284). approve (335-341) calls the same _approve for msg.sender. There is no ERC-1271 branch, no pause, no owner and no proxy; kernel and sun are immutables. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the check at 276 fails for that owner; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code, and permit only compares the recovered address (276).
- Ruled out: a pause or admin gate on permit: no paused() or owner() selector in the code, and permit's only guards are the deadline, the non-zero owner and the signature (250-251, 276); nothing can close or reopen it.
- Ruled out: a rated issue: ecrecover is a plain Solidity call that forwards all gas; HOOK_GAS_CAP (1,200,000) is for the kernel hook, not the recovery. The family has no replays.
- Ruled out: funds at stake: permit only sets an allowance; nothing is locked, since the holder can call approve, transfer or transferFrom directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
