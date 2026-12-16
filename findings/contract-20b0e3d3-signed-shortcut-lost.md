---
id: contract-20b0e3d3-signed-shortcut-lost
format: 2
title: Dollars token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  code: bytecode
  code_url: https://etherscan.io/address/0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cacc6b92e0d30e165a446c06d85770db6f70cfa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell Dollars holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - evidence-2
  - what
- id: dispatch
  bytecode: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  has: 61038d610b6e36600461550e565b61339956
  says: permit's entry decodes its arguments and jumps to the permit routine at 0x3399
  for:
  - evidence-1
  - what
- id: expired
  bytecode: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  has: 5b834211156133da5760405162461bcd60e51b815260206004820152600e60248201526d14195c9b5a5d08195e1c1a5c99596092
  says: the permit routine reverts with 'Permit expired' once the deadline has passed
  for:
  - notes
- id: typehash
  bytecode: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the permit routine hashes the standard EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the permit routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  has: 6001600160a01b038116158015906135415750896001600160a01b0316816001600160a01b031614
  says: permit continues only if the recovered address is nonzero and equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  has: 60405162461bcd60e51b815260206004820152600e60248201526d125b9d985b1a59081c195c9b5a5d6092
  says: otherwise permit reverts with 'Invalid permit'
  for:
  - evidence-1
- id: permit-approve
  bytecode: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  has: 5b6135898a8a8a6144f256
  says: after the match permit calls the internal approve routine at 0x44f2 with owner, spender and value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  has: 5b5f33610e888185856144f256
  says: approve calls the same internal approve routine at 0x44f2 with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: name
  call: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  fn: name()(string)
  is: Dollars
  says: the token's name is Dollars
  for:
  - action
  - what
- id: supply
  call: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  fn: owner()(address)
  is: '0x3cacc6b92e0d30e165a446c06d85770db6f70cfa'
  says: the owner at the block
  for:
  - evidence-3
- id: paused
  call: '0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20b0e3d3, the row's refuter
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
    open. Unverified token read from bytecode (candidate); totalSupply is 0 at the block, stated with its check.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs the holder's ECDSA signature, approve direct; totalSupply is 0 at the block, as the card states"
  claims: "8f4b73c3345e03af5b772e908086d0e34cc2acbe240415e97c0f27c04fcbc7d2"
related: []
---

## What happens

The Dollars token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No tokens exist at the block; it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x20b0e3d3043ca11106f90f4d65eed16a894a5dc8#readContract) has a total supply of zero, and its owner is 0x3cacc6b92e0d30e165a446c06d85770db6f70cfa.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. The dispatcher sends permit (0xd505accf) to the routine at 0x3399. It reverts with 'Permit expired' when the deadline has passed, reads and increments the holder's nonce (mapping at slot 0x0c), hashes the EIP-2612 Permit typehash with owner, spender, value, nonce and deadline under the EIP-712 domain, and calls the ecrecover precompile (address 1) with all remaining gas (GAS before STATICCALL at 0x34fb). It reverts with 'Invalid permit' unless the recovered address is nonzero and equals the owner argument, then calls the internal approve routine at 0x44f2 with (owner, spender, value). approve (0x095ea7b3, routine at 0x0e7b) calls the same routine at 0x44f2 with CALLER as the owner and no signature, so a holder whose account takes real code sets the same allowance by a direct call. The internal routine (0x4c0b) only checks that owner and spender are nonzero, writes the allowance (mapping at slot 1) and emits Approval; neither path reads the pause flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), and permit has no branch on the holder's code.
- Ruled out: a failure with nobody migrating: the recovery forwards all remaining gas (GAS then STATICCALL at 0x34fb), no fixed gas amount.
- Ruled out: a second signed path: the only call with ecrecover's shape (target 1, 128-byte input) is in permit; the other static calls send a 4-byte selector (balanceOf, allowance, getReserves, getAmountsOut, decimals and others) or 32 bytes to other contracts, and there is no DELEGATECALL.
- Ruled out: implementation code unused on its own: no proxy points here and there are no copies; the constructor set name and symbol at this address and name() returns Dollars. Its supply is zero at the block, so the notice is dormant.
- Ruled out: a pause blocking approve: the approve routine at 0x0e7b writes the allowance with no pause check, and paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
