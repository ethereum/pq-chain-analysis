---
id: contract-890b98e6-signed-shortcut-lost
format: 2
title: NPC token permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x890b98e6a6b0e351cf8d017782acff68f0b457d6'
  code: bytecode
  code_url: https://etherscan.io/address/0x890b98e6a6b0e351cf8d017782acff68f0b457d6#code
  copies: 3
  family: e0d86f5d7deb30003918dc76674f4d3e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 122
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x890b98e6a6b0e351cf8d017782acff68f0b457d6'
  fn: name()(string)
  is: NPC
  says: the token's name on chain is NPC
  for:
  - what
- id: permit-typehash
  bytecode: '0x890b98e6a6b0e351cf8d017782acff68f0b457d6'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover-all-gas
  bytecode: '0x890b98e6a6b0e351cf8d017782acff68f0b457d6'
  has: 60015afa15
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - justification
  - what
- id: owner-match
  bytecode: '0x890b98e6a6b0e351cf8d017782acff68f0b457d6'
  has: 5b6001600160a01b03168481036107395750610455935061187f565b84906325c0072360e11b5f5260045260245260445ffd
  says: permit approves only when the recovered address equals the owner, else reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x890b98e6a6b0e351cf8d017782acff68f0b457d6'
  has: 602435903361187f56
  says: approve calls the same internal approve with the caller as owner, without a signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x890b98e6a6b0e351cf8d017782acff68f0b457d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x890b98e6a6b0e351cf8d017782acff68f0b457d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-890b98e6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NPC token: OZ-style EIP-2612 permit recovers only the holder, approve stays open; INFORMATIONAL
    PQ-19, candidate on bytecode. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode hashes the EIP-2612 typehash, calls ecrecover with all gas and reverts ERC2612InvalidSigner unless signer == owner; approve needs no signature; no ERC-1271 selectors"
  claims: "331532ebec19667d514789d3e925457a35e1822ddad0401821a1cf23424f2b0b"
related: []
---

## What happens

The NPC token's permit sets an allowance when an ECDSA signature recovers to the holder named in the call. A holder whose account takes real code can no longer sign permits; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- The [contract's code](https://etherscan.io/address/0x890b98e6a6b0e351cf8d017782acff68f0b457d6#code) reverts a permit unless the recovered address equals the owner, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. permit (selector 0xd505accf, offset 0x620) checks the deadline against the timestamp (0x657), increments the owner's nonce (mapping slot 7), hashes the EIP-2612 Permit typehash with the domain separator (0x1901 prefix), and calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x196d). The recovered address is compared with the owner argument (0x71e); a mismatch reverts with ERC2612InvalidSigner (0x25c00723 << 1 = 0x4b800e46); a match calls the internal approve at 0x187f. approve (0x133f) calls the same internal approve with CALLER as owner, so a holder can set the same allowance without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the only call to the precompile forwards GAS, so nothing breaks under EIP-8151 with nobody migrating; the family has no replays.
- Ruled out: a lock: the contract holds no ETH and none of its own tokens at the block; permit only sets allowances.
- Ruled out: two more addresses run the same code (dossier); this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
