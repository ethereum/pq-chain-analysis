---
id: contract-fdeaf7d9-rotate-signer-before-migrating
format: 2
title: Bridge witnesses must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: All three witnesses must sign a release; the owner can replace a witness key before it moves to real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  code: bytecode
  code_url: https://etherscan.io/address/0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0#code
  proxy_of: '0xeda4c4067bdd708bb75ac620e1e2215a747a1f39'
  copies: 2
  family: 98135b0ceb4bb83d84d4a8096ff8bde3
  upgradeable: 'yes'
  admin: '0x4495f85d00f1711ed2d82abd8cad8d39593f6804'
value:
  usd: 33141
  whose: users
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Replace each witness key with addWitness and dropWitness before that witness moves its account to real code.
evidence_level: bytecode
checks:
- id: required
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  fn: requiredSigners()(uint8)
  is: 3
  says: a release needs three witness signatures
  for:
  - evidence-1
  - justification
  - what
- id: wa
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  fn: witnessAll(uint256)(address)
  args:
  - 0
  is: '0x37077587ca1789f676dc3a525acf421dae824783'
  says: first witness
  for:
  - justification
  - what
- id: wb
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  fn: witnessAll(uint256)(address)
  args:
  - 1
  is: '0xed682f839904f3837a6014f56acf906b6abaa515'
  says: second witness
  for:
  - justification
  - what
- id: wc
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  fn: witnessAll(uint256)(address)
  args:
  - 2
  is: '0x3b0abb646c314fd22f1aa816a077b6833832ced0'
  says: third witness
  for:
  - justification
  - what
- id: relbad
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  data: '0xa531494e0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000345544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: MultiSignCore/invalid-signer
  says: releaseAsset refuses signatures whose recovered address is not a witness
  for:
  - evidence-1
  - what
- id: noerc
  bytecode: '0xeda4c4067bdd708bb75ac620e1e2215a747a1f39'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: nolegacy
  bytecode: '0xeda4c4067bdd708bb75ac620e1e2215a747a1f39'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: addowner
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  data: '0x15ce2faf00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6f27d2f905cf3e02329de6dbccf661c60d519869'
  is: 0x
  says: the owner can add a witness
  for:
  - action
  - justification
- id: dropowner
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  data: '0x5b2a8b4b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000037077587ca1789f676dc3a525acf421dae824783'
  from: '0x6f27d2f905cf3e02329de6dbccf661c60d519869'
  is: 0x
  says: the owner can drop a witness
  for:
  - action
  - justification
- id: owner
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  fn: owner()(address)
  is: '0x6f27d2f905cf3e02329de6dbccf661c60d519869'
  says: the owner
  for:
  - action
- id: ownernonce
  nonce: '0x6f27d2f905cf3e02329de6dbccf661c60d519869'
  is: 22
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: nonce
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  fn: eventNonce()(uint256)
  is: 75
  says: lock events counted at the block
  for:
  - whose
- id: noncebefore
  call: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  fn: eventNonce()(uint256)
  is: 74
  at: 26000000
  says: one lock since block 26,000,000
  for:
  - whose
- id: locktx
  tx: '0xc44ea5092d7d7632472cfee39cb6e1513678877d2b5004e71f0132d564987fc7'
  to: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  ok: true
  says: a user's lockAsset deposit in the last 90 days
  for:
  - what
  - whose
- id: reltx
  tx: '0xb056db52c883b16625be8c3e88cece2823e47f8b5c0792ec5d5e14ccd785ec40'
  to: '0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0'
  ok: true
  says: a releaseAsset call that succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fdeaf7d9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be liveness, not funds-locked: the owner''s caller-gated addWitness/dropWitness
    still replaces a witness after it migrates, so releases only pause (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A bridge proxy (unverified, decompiled): releaseAsset pays out only when all three stored witnesses
    sign with ECDSA, and its owner, a live account, adds and drops witnesses by its own call (addWitness, dropWitness).
    A witness that takes real code stops releases: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL,
    a candidate on bytecode evidence. The refuter objected to impact funds-locked: the owner replaces a witness
    by a direct call, also after the witness migrated, so releases only pause; the reader agreed and set impact
    liveness. Release dormancy (releases seen only in 2022) and whether the owner or proxy admin can withdraw without
    signatures stay open questions.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requiredSigners 3 and the three witnesses read on the node; releaseAsset recovers (v,r,s) by ecrecover with no ERC-1271; owner (nonce 22) can add and drop witnesses"
  claims: "597b81ec968dbec472e7290fdee2a1a2b977f1fee998d78b242df9e800afc14d"
related: []
---

## What happens

This bridge takes users' deposits through lockAsset and pays out through releaseAsset only when all three stored witnesses sign. A witness whose account takes real code stops counting, and releases stop; an EIP-7702 delegation keeps working.

## Evidence

- [Proxy code](https://etherscan.io/address/0xfdeaf7d9ab542c6ad617666015e512fa1633b8a0#code): requiredSigners() is 3 and releaseAsset with signatures of non-witnesses reverts with MultiSignCore/invalid-signer.
- [A release](https://etherscan.io/tx/0xb056db52c883b16625be8c3e88cece2823e47f8b5c0792ec5d5e14ccd785ec40) paid out on the three witnesses' signatures.

## Reviewer notes

### Mechanism

Unverified implementation 0xeda4c4067bdd708bb75ac620e1e2215a747a1f39 behind an EIP-1967 proxy. releaseAsset(tuple,uint8[],bytes32[],bytes32[]) recovers each (v,r,s) with ecrecover and requires the recovered addresses to be witnesses; requiredSigners() is 3 and witnessAll lists exactly three EOAs (index 3 reverts). Signatures from non-witnesses revert with MultiSignCore/invalid-signer. addWitness and dropWitness are owner-only (Ownable/Not owner for others; succeed in eth_call from the owner 0x6f27d2f905cf3e02329de6dbccf661c60d519869, an EOA with nonce 22). lockAsset takes deposits; eventNonce rose from 74 at block 26,000,000 to 75 at the pinned block. No other payout selector is in the code besides releaseAsset; the proxy admin can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for witnesses with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a witness already with code: all three have empty code at the block.
- Ruled out: an owner bypass of the signature check is not established; only the selectors were read, and none names a withdrawal.

### Questions

- When did releaseAsset last pay out? The recovery table shows releases only between blocks 14,728,430 and 14,978,009 (2022); recent calls are lockAsset only. A log read of the release event would settle whether releases are dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
