---
id: vpool-4dbe3f01-signed-shortcut-lost
format: 2
title: Pool share holders lose signed approvals once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for holders with real code; a direct approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4dbe3f01abe271d3e65432c74851625a8c30aa7b'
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
action: Approve pool shares with a direct approve call, not a signed permit, once your account runs real code.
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
  - evidence-1
  - justification
  - what
  - whose
- id: supply
  call: '0x4dbe3f01abe271d3e65432c74851625a8c30aa7b'
  fn: totalSupply()(uint256)
  is: '5388843494149458284918'
  says: the pool has shares outstanding at the block
  for:
  - what
  - whose
- id: unpaused
  call: '0x4dbe3f01abe271d3e65432c74851625a8c30aa7b'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4dbe3f01, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Vesper pool proxy running the implementation 0xd948ba1b (removed as never used alone): permit
    accepts only the owner''s ECDSA signature, no ERC-1271 path, while approve sets the caller''s allowance directly.
    A holder whose account takes real code loses only permit: a migration notice (PQ-19), INFORMATIONAL (a row added
    in review). In use: about 5,389 shares out, not paused. The tool''s value is bash because the pool itself holds
    1 wei of stETH; the deposits sit in its strategies (totalValue about 6,296 of the underlying), which the card
    does not count. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (PoolERC20Permit.sol:56-57) and approve sets msg.sender's allowance unsigned (PoolERC20.sol:101-102); supply and paused match the node"
  claims: "68de48de03b04211b8c7006e7878a10f271db0d12ec2541b67a58d67d8f483fb"
related: []
---

## What happens

This pool issues shares that holders can approve for others by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer sign a permit; direct approve keeps working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0xd948ba1b50c474199db204ef128ba413c49fd9b8#code) recovers the signer with ECDSA and requires it to be the owner; approve needs no signature.

## Reviewer notes

### Mechanism

The proxy delegates to VPool (0xd948ba1b). permit (PoolERC20Permit.sol, lines 41-60) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 56), requires it to equal owner (line 57) and sets the allowance. approve (PoolERC20.sol, lines 101-104) sets the same allowance for msg.sender with no signature. The pool is live at the block: totalSupply about 5,389 shares, not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code in permit: there is none (lines 41-60).
- Ruled out: depositWithPermit (VPool.sol, lines 105-115) calls the underlying token's permit, not this pool's; that is the token's issue, and deposit (line 84) is the direct path.
- Ruled out: the pool is not dormant: paused() is false and totalSupply is non-zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
