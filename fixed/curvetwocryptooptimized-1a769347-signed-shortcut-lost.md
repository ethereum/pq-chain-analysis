---
id: curvetwocryptooptimized-1a769347-signed-shortcut-lost
format: 2
title: Curve TwoCrypto LP token permit stops working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the EIP-2612 permit; approve sets the same allowance
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly for an allowance once your account takes real code; the permit signature stops working.
evidence_level: source
checks:
- id: lp-token
  source: '0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20'
  says: the pool contract is also its LP token
  for:
  - what
- id: permit-ecdsa
  source: '0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1409
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit checks the signature with ecrecover against the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allow
  source: '0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: permit writes the owner's allowance after the signature check
  for:
  - notes
- id: approve-direct
  source: '0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance directly without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is present in the deployed code
  for:
  - what
- id: approve-sel
  selector: '0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2'
  fn: approve(address,uint256)
  says: approve is present in the deployed code
  for:
  - what
- id: supply
  call: '0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2'
  fn: totalSupply()(uint256)
  is: 0
  says: the pool has no LP tokens outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1a769347, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve TwoCrypto pool LP token permit recovers the holder with ecrecover and requires equality
    with _owner (CurveTwocryptoOptimized.vy lines 1391-1409); approve sets the same allowance directly (lines 1352-1362).
    LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses only the permit, nothing
    is locked; totalSupply is 0 at the block. Action tells holders to call approve directly. The refuter agreed
    with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CurveTwocryptoOptimized.vy lines 1391-1409 recover with ecrecover and require equality with _owner, with no ERC-1271 branch; approve (lines 1352-1362) sets the caller's allowance directly; totalSupply is 0 at block 26,438,999; the PQ-19 migration notice holds."
  claims: "c2a21150e44750f9bd84d2618715d23017057ca2f118434950fec3c5d05ba1fb"
related: []
---

## What happens

This pool's LP token permit recovers the signer with ECDSA and requires it to equal the owner. An owner whose account takes real code then cannot use permit; an EIP-7702 delegation still works. The direct approve call sets the same allowance. The pool has no LP tokens outstanding at the block.

## Evidence

- The [verified source](https://etherscan.io/address/0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2#code) line 1406 requires `ecrecover(digest, _v, _r, _s) == _owner` in `permit`.
- Line 1361 of the [same source](https://etherscan.io/address/0x1a769347d0ea20661dde003e2f3ab0f7ccc10bd2#code) has `approve` call `_approve(msg.sender, _spender, _value)` directly.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy lines 1365-1410) builds the EIP-712 digest from the owner, spender, value, nonce and deadline, asserts `_owner != empty(address)` (line 1391) and `ecrecover(digest, _v, _r, _s) == _owner` (line 1406), bumps the nonce and calls `_approve` (line 1409). It never calls the owner to ask for ERC-1271. The deployed bytecode calls the ecrecover precompile (address 1) with `GAS` at offset 0x4f7, so no fixed gas limit is involved. approve (lines 1352-1362) calls `_approve(msg.sender, _spender, _value)` directly, so the same allowance stays open to a holder whose account takes real code. At block 26,438,999 totalSupply is 0: no LP tokens are outstanding.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the deployed bytecode pushes GAS before the STATICCALL to the ecrecover precompile at offset 0x4f7, so permit does not fail for every signer; only an owner whose account takes real code is refused.
- Ruled out: an ERC-1271 path for an owner with code: the permit function (lines 1365-1410) only compares ecrecover with _owner and never calls the owner.
- Ruled out: a lost exit: approve (lines 1352-1362) sets the same allowance by a direct call, so nothing is locked and this is a migration notice.
- Ruled out: the address is the pool itself, not an implementation behind proxies or a retired copy: it is not a proxy and the dossier lists no other address running this code.
- Ruled out: the pool is empty at the block: totalSupply is 0 and both coin balances are 0, so no LP token holder relies on permit at this block; the code fault is unchanged.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
