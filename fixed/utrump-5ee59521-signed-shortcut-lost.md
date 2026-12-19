---
id: utrump-5ee59521-signed-shortcut-lost
format: 2
title: UTrump token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ee59521e6e10ce011061c7c51f017e116c9a87e'
  name: UTrump
  code: verified
  code_url: https://etherscan.io/address/0x5ee59521e6e10ce011061c7c51f017e116c9a87e#code
  copies: 4
  family: 6de67f72eb3ad8812fda40c20e8aabf0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: before moving an account to real code, set allowances with approve, since signed permits stop
  counting.'
evidence_level: source
checks:
- id: permit-sel
  selector: '0x5ee59521e6e10ce011061c7c51f017e116c9a87e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit function
  for:
  - what
- id: permit-recover
  source: '0x5ee59521e6e10ce011061c7c51f017e116c9a87e'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 452
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x5ee59521e6e10ce011061c7c51f017e116c9a87e'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 458
  - 461
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5ee59521e6e10ce011061c7c51f017e116c9a87e'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 190
  - 213
  has: mstore(0x00, caller())
  says: approve sets an allowance over the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x5ee59521e6e10ce011061c7c51f017e116c9a87e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: owner-zero
  call: '0x5ee59521e6e10ce011061c7c51f017e116c9a87e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token's ownership is renounced at the block
  for:
  - what
- id: pool-zero
  call: '0x5ee59521e6e10ce011061c7c51f017e116c9a87e'
  fn: pool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pool is set, so trading has not started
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
- who: r-5ee59521, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: UTrump Solady permit ECDSA-only, approve open; owner renounced, pool unset. LOW
    -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: utrump-5ee59521-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "f1a2cad52d29012e2caacb67e42cafa875401242810bd872e47362eff092e0e6"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit, but approve still works; an EIP-7702 delegation keeps permit working. Its owner is renounced and no pool is set.

## Evidence

- [permit](https://etherscan.io/address/0x5ee59521e6e10ce011061c7c51f017e116c9a87e#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x5ee59521e6e10ce011061c7c51f017e116c9a87e#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (solady ERC20.sol, lines 393-472) reverts past the deadline (line 419), builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 452) and reverts with InvalidPermit unless the recovered address equals the owner argument (line 458); then it bumps the nonce and stores the allowance. UTrump does not override permit. approve (lines 190-213) stores an allowance for the caller with no signature. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; approve stays open. At the block owner() is zero (renounced in the constructor, UTrump.sol line 63) and pool() is zero, so trading has not started and the transfer hook returns early (UTrump.sol line 101); neither affects permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code holds no 0x1626ba7e selector, and permit has no code-size branch (lines 393-472).
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 452), so the higher recovery price breaks nothing by itself.
- Ruled out: a guard that disables permit: no pause, role or start flag sits on permit; the only guards are the deadline and the Permit2 rule that keeps Permit2's allowance at infinity (lines 402-410).
- Ruled out: signatures held by others and checked later: a permit sets the allowance when submitted and nothing checks it again later; the allowance it set stays after the holder migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
