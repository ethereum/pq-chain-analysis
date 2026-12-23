---
id: pool-151638ce-signed-shortcut-lost
format: 2
title: WETH/WST pool LP holders whose accounts take real code lose permit
status: confirmed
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
- id: sig-relayed
  call: "0x151638ce642a43230bc3bd597737bca3e9652514"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  - "0x70997970c51812dc3a010c7d01b50e0d17dc79c8"
  - 12345
  - 2000000000
  - 27
  - "0x1f5092c670281ede9a1211d71bd66d1dee169ce810f11fc3093d913499a990e5"
  - "0x4e8581d42ad803d85fbf9f84a930050cc6f5bdc6e5f63d6b56a5d64dc50a07a9"
  is: 0x
  from: "0x000000000000000000000000000000000000beef"
  says: a test holder's permit passes at the block when a relayer sends it
  for: [what, evidence-1, notes]
- id: sig-self-code
  call: "0x151638ce642a43230bc3bd597737bca3e9652514"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  - "0x70997970c51812dc3a010c7d01b50e0d17dc79c8"
  - 12345
  - 2000000000
  - 27
  - "0x1f5092c670281ede9a1211d71bd66d1dee169ce810f11fc3093d913499a990e5"
  - "0x4e8581d42ad803d85fbf9f84a930050cc6f5bdc6e5f63d6b56a5d64dc50a07a9"
  is: 0x
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266":
      code: "0x600160005260206000f3"
  says: the holder can send its own permit with code at its account, the path on which its wallet can vouch
  for: [what, justification, notes]
- id: direct-code
  call: "0x151638ce642a43230bc3bd597737bca3e9652514"
  fn: approve(address,uint256)(bool)
  args:
  - "0x70997970c51812dc3a010c7d01b50e0d17dc79c8"
  - 12345
  is: true
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266":
      code: "0x600160005260206000f3"
  says: the holder can approve by a direct call with code at its account
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  selector: "0x8776be6cd50bb78414c655bc8bf9e86a0989722f"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 path for an account with code
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a502-e690-749c-9d11-ee846133a647, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers ECDSA to the owner and a test holder's permit passes at the block; the holder can send it with code at its account or call approve directly, so the vouch and direct paths remain."
  claims: "1f58e2b977899e9747ceba7d86c516e7a2c2884c5e89207b175f468e493f2aa9"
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
- Test-key calls at the block: a permit with nonce 0 passes when a relayer sends it and when the holder sends it with code at its account; the direct approve call also passes with code at the holder. The holder can therefore vouch in its own transaction, and the direct path stays open.
- Ruled out: an ERC-1271 path for an account with code: the implementation has no isValidSignature selector.
- Covered by the amended EIP-8151: the holder approves directly or its wallet vouches.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26681991; found by #4340, a live contract running code that had been removed as not used on its own.
- 2026-12-23: confirmed with test-key calls at the block: the signed path works, the holder can send it itself or approve directly with code at its account.
