---
id: contract-2d53c5a2-signed-shortcut-lost
format: 2
title: Gate Wrapped ETH stage holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d53c5a2ae958bd62beb77584942f45f52e4f4e3'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d53c5a2ae958bd62beb77584942f45f52e4f4e3#code
  proxy_of: '0x54b39719eba8c1337b1f6df9ae600ac537beea6d'
  copies: 5
  family: 012f12a31419d5b89ae924fe052557d3
  upgradeable: 'yes'
value:
  usd: 24927
  basis: held
activity:
  txs_90d: 90
impact: liveness
action: Tell holders who move their accounts to real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x2d53c5a2ae958bd62beb77584942f45f52e4f4e3'
  fn: name()(string)
  is: Gate Wrapped ETH stage
  says: the token's name read from the proxy
  for:
  - what
- id: permit-sel
  selector: '0x54b39719eba8c1337b1f6df9ae600ac537beea6d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - action
  - evidence-1
  - what
- id: typehash
  bytecode: '0x54b39719eba8c1337b1f6df9ae600ac537beea6d'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the EIP-2612 Permit type hash is in the code
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x54b39719eba8c1337b1f6df9ae600ac537beea6d'
  has: 60015afa
  says: the code staticcalls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x54b39719eba8c1337b1f6df9ae600ac537beea6d'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: approve
  call: '0x2d53c5a2ae958bd62beb77584942f45f52e4f4e3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve works by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: unpaused
  call: '0x2d53c5a2ae958bd62beb77584942f45f52e4f4e3'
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
- who: r-2d53c5a2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gate''s wrapped-ETH staging token gtETH_stage (upgradeable proxy to unverified code, not paused
    at the block): permit checks the holder''s ECDSA signature with no ERC-1271 path, and approve is the direct
    path. A holder whose account takes real code loses only permit: a migration notice (PQ-19), re-rated from the
    old LOW to INFORMATIONAL, a candidate on bytecode evidence. whose the 13.8 ETH held is stays an open question.
    The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation bytecode has permit, the EIP-2612 type hash, a full-gas ecrecover call and no 1271 selector; approve by direct call returns true and paused() is false at the block"
  claims: "920c9f85a870dafaf41028ca8c1709319b3de851a0c6286c37a51874b1fb3126"
related: []
---

## What happens

This upgradeable wrapped-ETH token (gtETH_stage) offers permit, which checks the holder's ECDSA signature with no ERC-1271 path. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x54b39719eba8c1337b1f6df9ae600ac537beea6d#code) holds the EIP-2612 permit selector and type hash and calls the ECDSA precompile.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code at 0x54b3...ea6d. That code has the permit selector 0xd505accf, nonces 0x7ecebe00, the EIP-2612 Permit type hash and the secp256k1 half-order constant (OpenZeppelin ECDSA), and one staticcall to precompile 1 that forwards all remaining gas (PUSH1 1, GAS, STATICCALL). It has no ERC-1271 selector. approve (0x095ea7b3) answers true to a direct call from an arbitrary account. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271 path: selector 0x1626ba7e is absent from the implementation.
- Ruled out: fixed gas: the recovery staticcall forwards GAS, not a constant.
- Ruled out: pause: paused() is false at the block.
- Ruled out: direct path: approve from any account returns true by eth_call.

### Questions

- Whose the 13.8 ETH the proxy holds is (backing of holders' tokens or the operator's) is not shown by a check; the implementation is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
