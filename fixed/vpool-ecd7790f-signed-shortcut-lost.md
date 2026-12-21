---
id: vpool-ecd7790f-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose signed permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; they can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecd7790fd35e5f529a63cf3e058b555f2ff23234'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0xd948ba1b50c474199db204ef128ba413c49fd9b8#code
  proxy_of: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa1d7046fdda8ec7758b687b88b6803ef7a9aa3ee'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  file: vesper-pools/contracts/pool/PoolERC20Permit.sol
  lines:
  - 56
  - 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  file: vesper-pools/contracts/pool/PoolERC20.sol
  lines:
  - 101
  - 102
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: supply
  call: '0xecd7790fd35e5f529a63cf3e058b555f2ff23234'
  fn: totalSupply()(uint256)
  is: '140598164152246395024'
  says: the pool has shares outstanding, held by users
  for:
  - what
  - whose
- id: paused
  call: '0xecd7790fd35e5f529a63cf3e058b555f2ff23234'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ecd7790f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Vesper pool proxy (FRAX) running the implementation 0xd948ba1b (removed as never used alone):
    permit accepts only the owner''s ECDSA signature (plain ecrecover, no ERC-1271 or code-size branch), while approve
    sets the caller''s allowance directly. A holder whose account takes real code loses only permit: a migration
    notice (PQ-19), INFORMATIONAL (a row added in review). In use: about 140.6 shares out, not paused, not shut
    down; the proxy itself holds no priced value. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (PoolERC20Permit.sol:56-57) and approve sets msg.sender's allowance unsigned (PoolERC20.sol:101-102); supply and paused match the node"
  claims: "65653bae7fe096dbd067892175846cb747ff2fd8cf6b97bf965c562072fe6716"
related: []
---

## What happens

This pool lets a share holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and direct approve still works. The pool is not paused and has shares outstanding.

## Evidence

- [permit](https://etherscan.io/address/0xd948ba1b50c474199db204ef128ba413c49fd9b8#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

The proxy delegates to VPool. permit (PoolERC20Permit.sol, lines 41-61) builds the EIP-712 hash, recovers the signer with ECDSA.recover and requires signer == owner, then calls _approve. approve (PoolERC20.sol, lines 101-104) sets the allowance for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 41-61).
- Ruled out: a lost act: approve by a direct call does the same as permit, so nothing is locked.
- Ruled out: the implementation 0xd948ba1b holds no shares and was removed as not in use alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
