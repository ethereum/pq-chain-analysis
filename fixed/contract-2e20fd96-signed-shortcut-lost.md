---
id: contract-2e20fd96-signed-shortcut-lost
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
  address: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a#code
  copies: 91
  family: 7acb7fbcff948264ea1d4bfdfb136d2a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly, not permit, for any holder account that has moved to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  fn: name()(string)
  is: Pump
  says: the token names itself Pump on chain
  for:
  - what
- id: sel-permit
  selector: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: sel-approve
  selector: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - what
- id: recover
  bytecode: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  has: 855afa15
  says: the recovery is a staticcall that forwards all remaining gas
  for:
  - what
- id: invalid-signer
  bytecode: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  has: 6325c0072360e11b
  says: the code builds the ERC2612InvalidSigner error (0x4b800e46) when the recovered signer is not the owner
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is absent too
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e4600000000000000000000000040a6eab415728e1017e6bcd2cfbf5862fe56b7640000000000000000000000001111111111111111111111111111111111111111'
  says: a permit whose signature recovers to another address than the owner reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a'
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e20fd96, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified permit token named Pump (pmp) on chain: permit forwards all gas to ecrecover and reverts
    unless it recovers the owner, no ERC-1271 in either selector form; approve works by direct call. PQ-19, INFORMATIONAL;
    a candidate on bytecode evidence. Supply 1,000, nothing held, no call in 90 days. Kept; the refuter agreed on
    every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit with a dummy signature reverts with ERC2612InvalidSigner at the block, approve from the holder returns true, and the code has no ERC-1271 selector"
  claims: "14d29b03bd83d6220ed06353583861731057c478768c7c5cf05b22f7de5bd03c"
related: []
---

## What happens

This unverified token, named Pump on chain, lets a holder approve a spender by a signed permit or by calling approve. Permit accepts only a signature that recovers to the holder, and never asks an account with code. A holder whose account takes real code loses permit; approve still works.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2e20fd963c2b2e5eb1498edf1ea69d2cf77f2e9a#code) reverts a permit whose signature does not recover to the owner, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. permit (0xd505accf) checks the deadline, hashes the EIP-712 Permit struct with the holder's nonce, recovers the signer with an ECDSA library routine (high-s and zero-address checks, staticcall to the precompile with all remaining gas), and reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the owner argument. A permit call with a dummy signature at the block reverts with that error, naming the recovered address and the owner. approve (0x095ea7b3) called from a holder's own address returns true. The code has one staticcall, the recovery, reached from permit. The code has no owner, pause or upgrade functions among its selectors. At the block its total supply is 1,000 tokens (18 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999; 91 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e, its shifted form 0x0b135d3f, nor 0x20c13b0b appears in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: a second recovery elsewhere: the bytecode holds a single STATICCALL.
- Ruled out: a pause or owner blocking the direct path: the dispatcher has only the ERC-20, permit, nonces, DOMAIN_SEPARATOR and eip712Domain selectors.
- Ruled out: a project: the code is unverified and the chain names only the token (Pump, pmp); the study's family name TalentCoin is not this address's name, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
