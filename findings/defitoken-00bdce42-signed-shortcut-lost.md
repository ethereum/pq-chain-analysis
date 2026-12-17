---
id: defitoken-00bdce42-signed-shortcut-lost
format: 2
title: DEFI holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  name: DEFIToken
  code: verified
  code_url: https://etherscan.io/address/0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f#code
  copies: 2
  family: 22b97912f59b5767b2f631d633ba772f
  upgradeable: 'no'
  admin: '0x34da13def02ee7d9abbeef79d51264109236c39b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, once their accounts take
  real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the holder, then approves the spender
  for:
  - evidence-1
  - what
- id: delegatesig-recover
  source: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 153
  - 160
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-2
  - justification
  - what
- id: recover-reverts
  source: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 154
  - 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when the recovery fails, so an empty recovery stops the call
  for:
  - what
- id: approve
  source: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 134
  - 137
  has: address account = _msgSender();
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  fn: totalSupply()(uint256)
  args: []
  is: '10000000000000000000000000'
  says: 10,000,000 DEFI exist at the block
  for:
  - notes
- id: owner-balance
  call: '0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34da13def02ee7d9abbeef79d51264109236c39b'
  is: '8428000000000000000000000'
  says: the owner holds 8,428,000 DEFI
  for:
  - notes
- id: owner-eoa
  code: '0x34da13def02ee7d9abbeef79d51264109236c39b'
  is: empty
  says: the owner is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-00bdce42, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DEFIToken: permit and delegateBySig accept only ECDSA, with no ERC-1271 path, beside direct approve
    and delegate, which pause, blacklist and lockup do not block: PQ-19, INFORMATIONAL. Not paused at the block;
    the owner, an account without code, holds 8,428,000 of 10,000,000 DEFI. Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit:61-66) and delegateBySig (Votes:153-160) need ECDSA.recover, no ERC-1271; approve (ERC20:132-136) and delegate (Votes:134-137) stay; paused() false"
  claims: "a6f5c88cda7ed4e0973fa69b347fc8341a379419240d8c29a21009ce900286f7"
related: []
---

## What happens

This token accepts an ECDSA signature from a holder to approve a spender (permit) or to delegate its votes (delegateBySig). A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working. The holder can still call approve and delegate itself.

## Evidence

- [permit](https://etherscan.io/address/0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f#code) recovers the signer with ECDSA and requires it to equal the holder; approve needs no signature.
- [delegateBySig](https://etherscan.io/address/0x00bdce42ad006bd4fbf433fd3510a1d79e0cc35f#code) delegates the recovered signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) hashes the EIP-712 permit, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve. delegateBySig (Votes, lines 142-161) recovers the signer of a delegation, uses its nonce and delegates the signer's votes. ECDSA.recover reverts when ecrecover returns zero, which is what EIP-8151 returns for an account with real code, so both calls revert for such a holder. Neither path asks the holder through ERC-1271. approve (ERC20, lines 132-136) and delegate (Votes, lines 134-137) act for msg.sender with no signature, so the holder keeps both acts by a direct call. At block 26,438,999 the token is not paused, the total supply is 10,000,000 DEFI, and the owner, an account without code, holds 8,428,000 DEFI. The contract has no proxy and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call only ECDSA.recover (ERC20Permit line 61, Votes line 153).
- Ruled out: a failure with nobody migrating: the contract gives the precompile no fixed gas amount; it calls ecrecover through OpenZeppelin's ECDSA (line 142).
- Ruled out: a dormant path: paused() is false at the block, and pause blocks transfers, not approvals or delegation.
- Ruled out: the row names one more address running this code; the dossier lists no copies and none was reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
