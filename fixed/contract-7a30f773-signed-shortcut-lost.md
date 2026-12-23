---
id: contract-7a30f773-signed-shortcut-lost
format: 2
title: An oracle registry's relayed confirmations have a direct-call alternative
status: candidate
severity: INFORMATIONAL
justification: confirm recovers a relayed signature; an oracle can record the same confirmation itself by calling
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  code: decompiled
  code_url: code/0x6e9fdbc89fce0f8814743928d82f32237b6bb7cb8ca4f8f03237f0df1efe2cc7.sol
  copies: 2
  family: 86d647c02e9befc67125c8206bbfbc21
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Oracles whose account takes real code can call the direct confirm function instead of relaying a signature.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  has: 600192608080840193601f198301929081900390910190868661646e5a03f1
  says: confirm/confirmMany CALL the ecrecover precompile with the relayed signature
  for:
  - evidence-1
  - justification
  - what
- id: isoracle
  call: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  fn: isOracle(address)(bool)
  args:
  - '0xd4d3dc019054d1cae403f590f59b7529d56c78e5'
  is: 'true'
  says: this address is a registered oracle
  for:
  - evidence-1
  - what
- id: directcall
  bytecode: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  has: dc9fbea2
  says: the direct-confirm selector exists in the runtime code
  for:
  - evidence-2
  - justification
  - what
- id: directresult
  call: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  data: '0xdc9fbea2000000000000000000000000000000000000000000000000000000000000007b000000000000000000000000beefbeefbeefbeefbeefbeefbeefbeefbeefbeef'
  from: '0xd4d3dc019054d1cae403f590f59b7529d56c78e5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the registered oracle calling the direct-confirm selector succeeds, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directdenied
  call: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  data: '0xdc9fbea2000000000000000000000000000000000000000000000000000000000000007b000000000000000000000000beefbeefbeefbeefbeefbeefbeefbeefbeefbeef'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a non-oracle caller gets false from the same call
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  is: '0'
  says: the registry holds no ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a30f773-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified oracle registry: confirm/confirmMany recover a relayed signature, but a registered oracle
    records the same confirmation by a direct call (0xdc9fbea2, no ecrecover; the oracle check is a storage read),
    so a migrated oracle loses only the relayed path. Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL, after
    PR #108''s verifier showed the direct confirm (superseding the rotate-signer reading). A third refuter round
    agreed.'
related: []
---

## What happens

confirm and confirmMany record a confirmation after recovering a relayed signature with ecrecover. A separate function lets the oracle record the same confirmation directly, with no signature. The direct call keeps working once an oracle's account takes real code; the registry holds no funds.

## Evidence

- [confirm](https://etherscan.io/address/0x7a30f7736e48d6599356464ba4c150d8da0302ff#code) CALLs address 1 with the relayed (v,r,s) before checking the recovered address is a registered oracle.
- Calling [the direct-confirm selector](https://etherscan.io/address/0x7a30f7736e48d6599356464ba4c150d8da0302ff#code) from the same oracle succeeds with no signature at all.

## Reviewer notes

### Mechanism

Unverified code (decompiled). confirm (0x4a96712e) and confirmMany (0x3d6ea8b2) take (hash, subject, value, v, r, s), CALL the precompile at address 1 (bytes 600192608080840193601f198301929081900390910190868661646e5a03f1 at 0x8ee-0x90c, the pre-Byzantium CALL form of ecrecover) and, when the recovered address is a registered oracle, write storage_map_c[subject]=hash and emit Event_bece3b94(hash, subject, recoveredOracle, ...). A separate selector, 0xdc9fbea2 (decompiled lines 325-354), takes the same (hash, subject) pair, requires storage_map_a[msg.sender].field_0 (CALLER already a registered oracle, no ecrecover at all) and performs the identical write and emits the same Event_bece3b94(hash, subject, msg.sender, ...), keyed by the caller instead of a recovered signer. So an oracle can always record a confirmation by calling 0xdc9fbea2 itself; confirm/confirmMany only add the convenience of a relayed, pre-signed submission. Calling 0xdc9fbea2 from the registered oracle 0xd4d3dc019054d1cae403f590f59b7529d56c78e5 succeeds (returns true); from a random address it fails ('Signature by non-oracle'). Under EIP-8151 only the relayed path breaks once that oracle's account takes real code (its ECDSA signature no longer recovers); the direct call is CALLER-based and keeps working regardless. The registry holds no ETH or tokens at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Nothing lost at all: confirm/confirmMany stop verifying a migrated oracle's relayed signature; only the gasless/relay convenience is lost, which is why this is a PQ-19 notice and not a removal.
- Ruled out: A fixed or rotate-only oracle set: not needed for this finding; the direct-call shortcut alone already keeps every oracle's confirmations working after migration.
- Ruled out: Funds at risk: the registry holds $0 in ETH and priced tokens, and no dependent contract was found holding this address as a constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
