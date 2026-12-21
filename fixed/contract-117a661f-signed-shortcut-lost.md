---
id: contract-117a661f-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for holders with real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x117a661f9251675df763c52c5f19a41b33249d5f'
  code: bytecode
  code_url: https://etherscan.io/address/0x117a661f9251675df763c52c5f19a41b33249d5f#code
  copies: 2
  family: b5525754c3756508b05404f0f3257abe
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that they can still call approve
  directly.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x117a661f9251675df763c52c5f19a41b33249d5f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - what
- id: permit-typehash
  bytecode: '0x117a661f9251675df763c52c5f19a41b33249d5f'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit type
  for:
  - what
- id: recover-owner
  bytecode: '0x117a661f9251675df763c52c5f19a41b33249d5f'
  has: 8a9060809060015afa156103995788511686811591821561038e575b5050610381
  says: permit calls ecrecover (address 1) with all remaining gas and reverts unless the recovered address is non-zero
    and equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allowance
  bytecode: '0x117a661f9251675df763c52c5f19a41b33249d5f'
  has: 600385520181882055600283528087208688528352818188205551908152a3
  says: after the check, permit increments the owner's nonce (slot 3), writes the allowance in mapping slot 2 and
    emits Approval
  for:
  - what
- id: no-1271
  bytecode: '0x117a661f9251675df763c52c5f19a41b33249d5f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so a holder with code is never asked
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x117a661f9251675df763c52c5f19a41b33249d5f'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0x117a661f9251675df763c52c5f19a41b33249d5f'
  has: 5b91602435918291338152600287528181209460018060a01b03169485825287522055
  says: approve writes allowance[msg.sender][spender] in mapping slot 2, the same mapping permit writes, with no
    signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-117a661f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit recovers with ECDSA and must match the owner, with
    no ERC-1271 path, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice;
    a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and requires the owner (recover-owner, permit-allowance); no ERC-1271 (no-1271); approve writes the same allowance for the caller (approve-direct)"
  claims: "31a305a49639787c5f06898cef96431d41042e92e9a5e71243448408a34b2982"
related: []
---

## What happens

This token lets a holder approve a spender by calling approve or by signing a permit. Permit accepts only an ECDSA signature by the holder and never asks a contract account. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x117a661f9251675df763c52c5f19a41b33249d5f#code) recovers the signer with ecrecover, requires it to be the holder, and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x117a661f9251675df763c52c5f19a41b33249d5f#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code (solc 0.8.20), read from the bytecode. permit (0xd505accf, entry 0x01f9) checks owner != 0 and, when the deadline is non-zero, block.timestamp <= deadline; it reads the owner's nonce (mapping slot 3), hashes Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline) under EIP-712, calls the ecrecover precompile (address 1) with all remaining gas (0x032e), and reverts unless the recovered address is non-zero and equal to the owner (0x0334-0x0398). It then increments the nonce, writes allowance[owner][spender] (mapping slot 2) and emits Approval. approve (0x095ea7b3, entry 0x0f42) writes allowance[msg.sender][spender] in the same mapping with no guard other than non-payable and calldata size. No ERC-1271 selector, plain or shifted, appears in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 passes GAS (all remaining gas), not a constant.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor the shifted 0b135d3f form appears in the code.
- Ruled out: a lock: the direct approve sets the same allowance mapping as permit, so a holder with real code keeps the act.
- Ruled out: proxy or implementation use: the scaffold reads no proxy, and the dossier names no proxy that points here; the dossier records one call to this address in the 90 days to the block, so the row is reviewed rather than set aside.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
