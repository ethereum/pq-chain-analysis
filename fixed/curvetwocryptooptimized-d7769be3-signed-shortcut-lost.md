---
id: curvetwocryptooptimized-d7769be3-signed-shortcut-lost
format: 2
title: Curve azSTBL/USDC LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code, and approve still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to set allowances with approve; permit stops working once their account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit verifies the holder only with ECDSA and requires the recovered address to be the owner named in the
    call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1408
  - 1409
  has: self._approve(_owner, _spender, _value)
  says: a permit that passes sets the named owner's allowance
  for:
  - evidence-1
  - what
- id: approve
  source: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature, so the same act stays open by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through the final ERC-1271 interface
  for:
  - what
- id: no-1271-legacy
  selector: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  fn: totalSupply()(uint256)
  is: '0'
  says: the pool has minted no LP tokens, so nobody holds the token permit applies to
  for:
  - evidence-3
  - what
- id: coin-0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  is: '0'
  says: the pool holds none of the USDC side of the pair
  for:
  - evidence-3
  - what
- id: coin-1
  call: '0x8b100132a3690d9f7c7012cdd0b474813bba3c42'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  is: '0'
  says: the pool holds none of the other coin of the pair
  for:
  - evidence-3
  - what
- id: project
  source: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
- id: admin
  source: '0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b'
  file: CurveTwocryptoOptimized.vy
  line: 1502
  has: return factory.admin()
  says: the admin in the header is the factory's admin, which the permit path never reads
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
- who: r-d7769be3-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CurveTwocryptoOptimized (Curve.Fi), the azSTBL/USDC pool that is its own LP token, dormant at the
    block: no LP tokens minted, neither coin held, 0 transactions in 90 days. Kept as PQ-19 INFORMATIONAL migration
    notice: permit (lines 1366-1410) requires ecrecover(digest,v,r,s) == _owner (line 1406) with neither ERC-1271
    selector in the runtime, so an LP holder whose account takes real code loses permit, while approve (lines 1352-1361)
    sets the caller''s own allowance with no signature — impact liveness, nothing locked, value.usd 0. The recovery
    passes all remaining gas (no fixed-gas PQ-14 concern). Fix: tell LP holders to set allowances with approve;
    permit stops once their account takes real code. No corrections: author and both refuters agreed on every field
    (strict bar met), and verify_card (another model, from --prepare) accepted; the study''s LOW rating is re-rated
    to INFORMATIONAL by the migration-notice rubric.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: permit recovers with ecrecover vs the named owner and no 1271 branch, approve is direct, the pool has minted nothing and holds neither coin, and the project rests on the @author Curve.Fi source line."
  claims: "7383fb29e4607cd2f73a7e301c47d68442fabaa633bcce9c4d5f6b83f2f5f5bb"
related: []
---

## What happens

The pool's token sets an allowance on approve, or on permit when ECDSA recovers the owner named in the call. A holder whose account takes real code loses permit; approve still works and an EIP-7702 delegation keeps working. At the block the pool has minted no LP tokens, so no holder is affected.

## Evidence

- [permit](https://etherscan.io/address/0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b#code) sets the allowance only when ECDSA recovers the owner named in the call.
- [approve](https://etherscan.io/address/0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b#code) sets the caller's own allowance with no signature.
- [The pool](https://etherscan.io/address/0xd7769be3de59de6f97c1ac1bd2b898b90ac6fe3b#readContract) has minted no LP tokens and holds none of its two coins.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) requires a non-zero _owner and block.timestamp <= _deadline, hashes the EIP-712 permit struct over the holder's next nonce and the cached domain separator, and requires ecrecover(digest, _v, _r, _s) == _owner (line 1406); on success it bumps the nonce and calls _approve(_owner, _spender, _value). This contract is the pool and its own LP token (line 13). approve (lines 1352-1362) calls _approve(msg.sender, _spender, _value) with no signature, so the same act stays open by a direct call. The source has one recovery, a call to the precompile at 0x01 with a 128-byte input that passes all remaining gas (GAS precedes the static call), and the runtime code holds neither ERC-1271 selector. Under the change ecrecover returns zero when the recovered account holds real code, an EIP-7702 delegation still recovers, so the assert fails and permit reverts for a holder whose account has taken code; approve is untouched and nothing is locked. The pool's state at the block: no LP tokens minted, neither coin held. admin() returns the factory's admin (line 1502), which the permit path never reads.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount in front of the recovery, which would fail for everyone: the one recovery call passes all remaining gas (GAS precedes the static call to the precompile at 0x01), so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 path for holders with real code: permit has none, and the runtime code holds neither ERC-1271 isValidSignature selector.
- Ruled out: an owner or admin path beside permit: the source has one recovery only; admin() returns the factory's admin (line 1502), which the permit path never reads, and permit has no gate or setter.
- Ruled out: a second signed path: every other state change (swap, add and remove liquidity, parameter setters) is a direct call with no recovery.
- Ruled out: implementation code unused on its own: the tool read no proxy slots at this address and the dossier lists no copies; the header facts are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
