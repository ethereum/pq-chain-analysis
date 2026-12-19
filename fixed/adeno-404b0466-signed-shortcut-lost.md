---
id: adeno-404b0466-signed-shortcut-lost
format: 2
title: Adeno token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; approve by a direct call stays open, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x404b0466d70ee065b9c3004d2b0d0564862d8006'
  name: Adeno
  code: verified
  code_url: https://etherscan.io/address/0x404b0466d70ee065b9c3004d2b0d0564862d8006#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9bbe52c00327674ef766866c26172718038f47b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call before moving your account to real code; permit then stops working
  for you.
evidence_level: source
checks:
- id: recover
  source: '0x404b0466d70ee065b9c3004d2b0d0564862d8006'
  file: src/Adeno.sol
  line: 58
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mismatch
  source: '0x404b0466d70ee065b9c3004d2b0d0564862d8006'
  file: src/Adeno.sol
  lines:
  - 59
  - 61
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the holder named in the call
  for:
  - evidence-1
  - what
- id: approve
  source: '0x404b0466d70ee065b9c3004d2b0d0564862d8006'
  file: src/Adeno.sol
  lines:
  - 35
  - 39
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x404b0466d70ee065b9c3004d2b0d0564862d8006'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block, so permit and approve are open
  for:
  - notes
- id: supply
  call: '0x404b0466d70ee065b9c3004d2b0d0564862d8006'
  fn: totalSupply()(uint256)
  args: []
  is: '172525815010000000000000000'
  says: the token has about 172.5 million ADE in circulation at the block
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
- who: r-404b04661, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Adeno (ADE), about 172.5M supply: permit accepts only the holder''s ECDSA signature, approve and
    increaseAllowance stay open; not paused: PQ-19 INFORMATIONAL notice. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (src/Adeno.sol:58-61); approve (35-39) stays open; paused() false at the block, so the path is live"
  claims: "d813f1713d64703c81ff781360a295c5c237e7819f60bffaa095e4c8fb31d2fe"
related: []
---

## What happens

The Adeno (ADE) token lets a holder grant an allowance by an ECDSA-signed permit, which must recover to the holder's own address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x404b0466d70ee065b9c3004d2b0d0564862d8006#code) recovers the signer with ECDSA and reverts unless it equals the holder; approve sets the allowance directly.

## Reviewer notes

### Mechanism

permit (src/Adeno.sol lines 41-64) is guarded by whenNotPaused and a deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 58) and reverts with ERC2612InvalidSigner unless it equals the owner argument (lines 59-61), then calls _approve. There is no ERC-1271 branch. approve (lines 35-39) and increaseAllowance (lines 73-77) set the same allowance from msg.sender with no signature. At the block the token is not paused, its supply is about 172.5 million ADE, and the owner that can pause and unpause is a contract account (a Safe-style proxy). Pausing stops approve and permit alike, so it does not single out migrated holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (line 58) and compares with the owner argument (lines 59-61).
- Ruled out: a dormant or closed path: paused() is false at the block and the supply is not zero.
- Ruled out: a proxy or copies: the tool read no proxy slots and no DELEGATECALL; the copies table lists only this address.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, so nothing fails with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
