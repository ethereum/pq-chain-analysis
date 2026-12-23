---
id: pool-151638ce-signed-shortcut-lost
format: 2
title: WETH/WST pool LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-21
block: 26681991
contract:
  address: "0x151638ce642a43230bc3bd597737bca3e9652514"
  name: "Pool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x151638ce642a43230bc3bd597737bca3e9652514#code
  proxy_of: "0x8776be6cd50bb78414c655bc8bf9e86a0989722f"
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell LP holders whose accounts will take real code to call approve instead of signing a permit.
evidence_level: source
checks:
- id: recover
  source: "0x8776be6cd50bb78414c655bc8bf9e86a0989722f"
  file: "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol"
  line: 64
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: permit recovers its signer with ECDSA
  for: [what, evidence-1, justification]
- id: compare
  source: "0x8776be6cd50bb78414c655bc8bf9e86a0989722f"
  file: "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol"
  line: 65
  has: "require(signer == owner"
  says: the recovered address must be the owner, with no ERC-1271 path
  for: [what, evidence-1]
- id: direct
  source: "0x8776be6cd50bb78414c655bc8bf9e86a0989722f"
  file: "@openzeppelin/contracts/token/ERC20/ERC20.sol"
  line: 138
  has: "_approve(owner, spender, amount);"
  says: approve sets the same allowance for the caller, with no signature
  for: [what, evidence-2, justification, action]
- id: is-permit
  source: "0x8776be6cd50bb78414c655bc8bf9e86a0989722f"
  file: contracts/Pool.sol
  line: 19
  has: "contract Pool is IPool, ERC20Permit, ReentrancyGuard {"
  says: the pool token inherits permit
  for: [what]
- id: clone
  bytecode: "0x151638ce642a43230bc3bd597737bca3e9652514"
  has: "363d3d373d3d3d363d738776be6cd50bb78414c655bc8bf9e86a0989722f5af4"
  says: a minimal proxy that always runs this one implementation, so nobody can change it
  for: [admin]
- id: name
  call: "0x151638ce642a43230bc3bd597737bca3e9652514"
  fn: name()(string)
  is: "Volatile AMM - WETH/WST"
  says: the pool is set up as the WETH/WST pool
  for: [what]
- id: supply
  call: "0x151638ce642a43230bc3bd597737bca3e9652514"
  fn: totalSupply()(uint256)
  is: "124864214141683"
  says: LP tokens exist at the block
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This WETH/WST pool's LP token accepts permit only when an ECDSA signature recovers to the holder. A holder whose account takes real code can no longer approve by signature. approve still works by a direct call, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit](https://etherscan.io/address/0x8776be6cd50bb78414c655bc8bf9e86a0989722f#code) requires the address that ECDSA recovers to equal the owner and never asks the owner's account.
- [approve](https://etherscan.io/address/0x8776be6cd50bb78414c655bc8bf9e86a0989722f#code) sets the same allowance for the caller, with no signature.

## Reviewer notes

### Mechanism

The minimal proxy runs 0x8776be6c. OpenZeppelin's ERC20Permit.permit recovers the signer with ECDSA.recover (64), requires it to equal the owner (65) and sets the allowance (67). ERC20.approve (138) sets the allowance for msg.sender. Pool overrides neither.

### Checks

- eth_getCode at block 26,681,991: 45 bytes
- EIP-1167 clone of 0x8776be6cd50bb78414c655bc8bf9e86a0989722f (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,681,991: no answer
- Etherscan for 0x151638ce642a43230bc3bd597737bca3e9652514: verified, name Pool
- Sourcify for 0x8776be6cd50bb78414c655bc8bf9e86a0989722f: verified, name Pool
- value at block 26,681,991: 0.00 ETH + 1 priced token = $0
- The pool has no code at the study's block 26,438,999 and has code at 26,600,000; its implementation's row was removed as not used on its own.
- Covered by the amended EIP-8151: the holder approves directly or its wallet vouches.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26681991; found by #4340, a live contract running code that had been removed as not used on its own.
