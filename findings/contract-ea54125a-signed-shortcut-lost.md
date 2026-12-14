---
id: contract-ea54125a-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit on this token
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  code: bytecode
  code_url: https://etherscan.io/address/0xea54125a29a0d55d3c10fe6677a136e2ce664e8c#code
  copies: 1
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly, not permit, for any holder account that has moved to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  fn: name()(string)
  is: Tether USD
  says: the token names itself Tether USD on chain
  for:
  - what
- id: sel-permit
  selector: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: sel-approve
  selector: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - what
- id: recover
  bytecode: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  has: 855afa15
  says: the recovery is a staticcall that forwards all remaining gas
  for:
  - what
- id: invalid-signer
  bytecode: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  has: 6325c0072360e11b
  says: the code builds the ERC2612InvalidSigner error (0x4b800e46) when the recovered signer is not the owner
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000008f8aa84698162364c43ebb7d8f2d771df63feb370000000000000000000000001111111111111111111111111111111111111111'
  says: a permit whose signature recovers to another address than the owner reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can approve a spender by calling approve from its own address
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xea54125a29a0d55d3c10fe6677a136e2ce664e8c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea54125a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token that names itself Tether USD (not Tether''s USDT address): permit recovers the
    holder with ecrecover, forwarding all gas, with no ERC-1271 path; approve by a direct call stays open. A migration
    notice (PQ-19, INFORMATIONAL, was LOW); a candidate on bytecode evidence, no team named. Refuter agreed; no
    corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every card check that ran passes; only the source fetch for this unverified address could not run (Blockscout HTTP 500, Sourcify 404)."
  claims: "e7140df313075e91ef070318c319b06ceb6a380df1a6e2e1b930c084f64e970c"
related: []
---

## What happens

This unverified token, named Tether USD on chain, lets a holder approve a spender by a signed permit or by calling approve. Permit accepts only a signature that recovers to the holder, and never asks an account with code. A holder whose account takes real code loses permit; approve still works.

## Evidence

- The [bytecode](https://etherscan.io/address/0xea54125a29a0d55d3c10fe6677a136e2ce664e8c#code) reverts a permit whose signature does not recover to the owner, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. permit (0xd505accf) hashes the EIP-712 Permit struct with the holder's nonce, recovers the signer with an ECDSA library routine (high-s check, staticcall to the precompile with all remaining gas), and reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the owner argument. A permit call with a dummy signature at the block reverts with that error, naming the recovered address and the owner. approve (0x095ea7b3) called from a holder's own address returns true. The code has one recovery only, reached from permit. At the block the token is not paused and its total supply is 1,000,000 units (6 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: a second recovery elsewhere: the recovery routine has a single caller, inside permit.
- Ruled out: a pause blocking the direct path: paused() is false at the block.
- Ruled out: the address being Tether's own USDT: it is not 0xdac17f958d2ee523a2206206994597c13d831ec7; the chain names only the token, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
