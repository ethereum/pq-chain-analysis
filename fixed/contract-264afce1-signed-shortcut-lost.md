---
id: contract-264afce1-signed-shortcut-lost
format: 2
title: Pool share permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed approval; it can still approve from
  its own account.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  code: bytecode
  code_url: https://etherscan.io/address/0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any future pool share holders to approve from their own account once it takes real code; an EIP-7702
  delegation keeps signing.
evidence_level: bytecode
checks:
- id: code
  code: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  is: contract
  bytes: 23119
  says: the address runs 23,119 bytes of its own code and is not a proxy
  for:
  - notes
- id: permit-sel
  selector: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pool share has a permit entry point
  for:
  - action
  - justification
  - what
- id: approve-sel
  selector: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  fn: approve(address,uint256)
  says: the pool share has a direct approve entry point
  for:
  - what
- id: typehash
  bytecode: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the standard EIP-2612 Permit type hash
  for:
  - what
- id: recover
  bytecode: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig-text
  bytecode: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with ''UniswapV2: INVALID_SIGNATURE'' when the recovered address is not the holder'
  for:
  - evidence-1
  - what
- id: no-1271-32
  selector: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check for a holder with real code
  for:
  - evidence-1
  - what
- id: no-1271-65
  selector: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check for a holder with real code
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: an account approves a spender by calling the pool itself, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool's whole share supply is the 1,000-unit minimum
  for:
  - evidence-3
  - what
- id: burned
  call: '0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole 1,000-unit minimum, so no other holder has shares
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-264afce1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the minimum supply, reserves read at the block"
  claims: "3784c160c08934f842615189e30d87857069a6f58067564b1faca21aa1a047d4"
related: []
---

## What happens

This pool's shares can be approved by signature (permit) or by a direct call. A permit counts only if it recovers to the holder, so a holder whose account takes real code loses it; EIP-7702 delegation still works. The pool is dormant: its only shares are the 1,000-unit minimum, at the zero address.

## Evidence

- Its [permit](https://etherscan.io/address/0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb#code) recovers the signer with ECDSA and has no ERC-1271 check.
- A holder can still [approve](https://etherscan.io/address/0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb#code) a spender by calling the pool from its own account.
- The [pool](https://etherscan.io/address/0x264afce1d4bb6ae67dbb17771e11c28fdcd65fcb#code) has the 1,000-unit minimum as its whole share supply, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code, 23,119 bytes, not a proxy. Dispatcher entry 0xd505accf (permit) jumps to 0x18a9: it requires deadline >= block.timestamp (revert 'UniswapV2: EXPIRED'), increments nonces[owner] (slot 4 mapping), builds keccak256(PERMIT_TYPEHASH 0x6e71edae..., owner, spender, value, nonce, deadline), hashes it with 0x1901 and DOMAIN_SEPARATOR (slot 3), and calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x1a70). It then requires recovered != 0 and recovered == owner (0x1a99-0x1ac7), else reverts 'UniswapV2: INVALID_SIGNATURE' (0x2d97), and calls the internal approve (0x3d71: writes allowance slot 2 mapping, emits Approval). approve (0x5c6) calls the same 0x3d71 with CALLER as owner and no other guard. This is the only ecrecover in the code. approve(address,uint256) (0x095ea7b3) sets the caller's allowance with no signature. At the block totalSupply is 1,000, all at the zero address (the minimum locked at first mint); reserves are 11,949,605 and 1, last updated 2025-12-15; factory() returns 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f, which was not cross-checked with that factory's getPair. The runtime also carries the creation code of a second ERC-20 (copied at 0x46e6, 0x1334 bytes) that initialize deploys and stores in slot 0x0c; that token's selector table (0x4c6b on) has no permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas budget for the recovery: the code gives the precompile all remaining gas (PUSH1 0x01 GAS STATICCALL), so the higher price alone breaks nothing.
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the runtime code.
- Ruled out: Lost rights: approve, transfer and transferFrom need no signature, so a holder that moves to real code keeps every right; only the signed approval goes.
- Ruled out: Another party's signature: permit checks only the holder's own signature for its own allowance; no voucher or stored key is involved.
- Ruled out: The companion ERC-20 that initialize deploys has no permit selector in its table, so it adds no signed path.
- Ruled out: Dust left in reserves: the only shares are the 1,000-unit minimum at the zero address, which nobody can burn or permit; new liquidity could revive the pool, so it is a dormant notice, not closed for good.
- Ruled out: Deployer-only paths: initialize is restricted to the stored factory and adds no signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
