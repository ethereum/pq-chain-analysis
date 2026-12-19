---
id: contract-02c95a81-signed-shortcut-lost
format: 2
title: Permit token loses signed approvals for accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: Signed approval stops for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70'
  code: bytecode
  code_url: https://etherscan.io/address/0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70#code
  copies: 3
  family: a1cc06d78714836494b4879fd7c33b8a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70'
  is: contract
  says: the address has contract code
  for:
  - notes
- id: supply
  call: '0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pair tokens exist
  for:
  - what
- id: permit-ok
  call: '0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70'
  data: '0xd505accf000000000000000000000000bd47df1e50b3c1745594f573cae82481f714d1a5000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b10997b4252094d803e3b5b479d8f103734d80173ae0cd6257532445e3d534bac1842fe72f77b960f696f7e816a408bb644e0658aaf0b8e4e0d81d63cbb8f1d24'
  is: 0x
  says: permit accepts a valid signature of a throwaway key for that key as owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b10997b4252094d803e3b5b479d8f103734d80173ae0cd6257532445e3d534bac1842fe72f77b960f696f7e816a408bb644e0658aaf0b8e4e0d81d63cbb8f1d24'
  reverts_with: INVALID_SIGNATURE
  says: the same signature with another owner is refused
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  from: '0xbD47Df1E50B3C1745594F573CAe82481f714D1A5'
  is: 'true'
  says: an owner can approve directly
  for:
  - justification
  - what
- id: no-1271
  call: '0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70'
  data: '0xd505accf000000000000000000000000bd47df1e50b3c1745594f573cae82481f714d1a5000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c10997b4252094d803e3b5b479d8f103734d80173ae0cd6257532445e3d534bac1842fe72f77b960f696f7e816a408bb644e0658aaf0b8e4e0d81d63cbb8f1d24'
  override:
    '0xbd47df1e50b3c1745594f573cae82481f714d1a5':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: INVALID_SIGNATURE
  says: an owner with code that answers the ERC-1271 magic value does not make a bad signature pass
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02c95a81, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): an unverified token whose permit accepts only a valid
    owner signature (differential on a throwaway key; no ERC-1271 branch); a holder whose account takes real code
    loses signed approvals while approve works; total supply is 0 at the block, dormant; a candidate at bytecode
    level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-wrong show permit accepts only the stated owner's ecrecover signature (INVALID_SIGNATURE otherwise); approve works directly and no-1271 shows no contract path: PQ-19."
  claims: "1f9ed5e1caba483030efd1ab8c92295324cf358aee6cde904ac1121b9d8c2579"
related: []
---

## What happens

This token's permit accepts a signature only when it comes from the stated owner. A holder whose account takes real code loses signed approvals; calling approve directly still works. No pair tokens exist at the block, so nobody holds any.

## Evidence

- [Contract code](https://etherscan.io/address/0x02c95a81d45c1fec03c41eca58a7ca7e862a4c70#code) is not verified; a valid owner signature is accepted by permit and a signature from another owner is refused.

## Reviewer notes

### Mechanism

permit-ok: a signature by a throwaway key is accepted for that key as owner. permit-wrong: the same signature for another owner reverts with INVALID_SIGNATURE, so the recovered signer is compared with the owner. approve: the owner can approve directly. supply: total supply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No ERC-1271 path: with stub code answering the magic value at the owner, a bad signature is still refused (no-1271).
- Ruled out: Whether anyone can mint pair tokens is not read here; supply is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
