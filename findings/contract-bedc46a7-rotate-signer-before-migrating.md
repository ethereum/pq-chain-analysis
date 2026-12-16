---
id: contract-bedc46a7-rotate-signer-before-migrating
format: 2
title: A detached Safe guard copy keeps its stored signer keys and can be re-armed
status: candidate
severity: INFORMATIONAL
justification: The guard is detached but re-armable by its live Safe owner; the stored signer keys still gate a
  working approval path.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  code: bytecode
  code_url: https://etherscan.io/address/0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039#code
  copies: 3
  family: d83533dfbd3c1c89411116f2698adf9e
  upgradeable: 'no'
  admin: '0xf10d87d91f5720eaecbb93a4e4272c38a4be2a9f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before re-pointing the guard slot at this copy, have its stored signer key holders rotate keys that will
  migrate, or reset the weights.
checks:
- id: this-code
  code: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  is: contract
  bytes: 4554
  says: the address holds the 4,554-byte guard contract the row is about
  for:
  - evidence-1
- id: hook-guarded
  call: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  fn: checkTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes,address)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - '0x0000000000000000000000000000000000000000'
  from: '0xc2d2c1e4f5773a8ad732810a51e9ba2a94acacc9'
  reverts_with: Guard only callable by target Safe
  says: the twin holds the guard slot, not this address; both copies run byte-identical code
  for:
  - notes
- id: built-in-safe
  call: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  fn: safeAddress()(address)
  is: '0xf10d87d91f5720eaecbb93a4e4272c38a4be2a9f'
  says: the Safe this copy is built for, a constant in its code
  for:
  - notes
- id: guard-slot
  storage: '0xf10d87d91f5720eaecbb93a4e4272c38a4be2a9f'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x000000000000000000000000e7df520b60af7085ab8196b21d6178e745dad659'
  says: the Safe owner is the Safe itself, which can re-point the guard slot at this copy
  for:
  - what
- id: copy-code
  code: '0xe7df520b60af7085ab8196b21d6178e745dad659'
  is: contract
  bytes: 4554
  says: the attached address runs a 4,554-byte contract, the same length as this copy's code
  for:
  - what
- id: copy-builtin
  bytecode: '0xe7df520b60af7085ab8196b21d6178e745dad659'
  has: '0x000000000000000000000000f10d87d91f5720eaecbb93a4e4272c38a4be2a9f'
  says: the attached address's code embeds the same built-in Safe address this copy's code carries
  for:
  - notes
- id: copy-hook
  selector: '0xe7df520b60af7085ab8196b21d6178e745dad659'
  fn: checkTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes,address)
  says: the attached address carries the same transaction-hook selector, the guard interface the Safe calls
  for:
  - notes
- id: copy-safe
  call: '0xe7df520b60af7085ab8196b21d6178e745dad659'
  fn: safeAddress()(address)
  is: '0xf10d87d91f5720eaecbb93a4e4272c38a4be2a9f'
  says: the attached copy serves the same Safe
  for:
  - notes
- id: hook-unapproved
  call: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  fn: checkTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes,address)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - '0x0000000000000000000000000000000000000000'
  from: '0xf10d87d91f5720eaecbb93a4e4272c38a4be2a9f'
  reverts_with: Weighted authorization missing or revoked
  says: called as the Safe would call it, the hook demands a recorded approval for the transaction hash and reverts
    when none is set
  for:
  - notes
- id: owner-is-safe
  call: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  fn: owner()(address)
  is: '0xf10d87d91f5720eaecbb93a4e4272c38a4be2a9f'
  says: the owner that alone can change this copy's signer weights or threshold is the Safe itself
  for:
  - action
  - justification
  - what
- id: this-weight-a
  call: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  fn: signerWeights(address)(uint256)
  args:
  - '0xc2d2c1e4f5773a8ad732810a51e9ba2a94acacc9'
  is: 6
  says: on this copy the Safe owner 0xc2d2c1e4f5773a8ad732810a51e9ba2a94acacc9 holds signer weight 6
  for:
  - action
  - what
- id: this-threshold
  call: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  fn: weightThreshold()(uint256)
  is: 6
  says: this copy's weight threshold is 6
  for:
  - notes
- id: copy-weight-c
  call: '0xe7df520b60af7085ab8196b21d6178e745dad659'
  fn: signerWeights(address)(uint256)
  args:
  - '0x3c0b400fd4ddc5d2221454c35c1f29d91483a859'
  is: 6
  says: the Safe can re-point the guard slot at this copy from a Safe owner transaction
  for:
  - notes
- id: copy-threshold
  call: '0xe7df520b60af7085ab8196b21d6178e745dad659'
  fn: weightThreshold()(uint256)
  is: 6
  says: the attached copy's weight threshold is also 6
  for:
  - notes
- id: setguard-open
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: e19a9dd9
  says: the Safe singleton carries setGuard and the guard-manager slot constant, so the Safe can re-point the guard
    slot
  for:
  - notes
- id: this-approve-open
  call: '0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039'
  fn: approveHash(bytes32)()
  args:
  - '0x2cf722a7756328050dcd91e3119f4fdae1366a443365824fb6315db646a447fe'
  from: '0xc2d2c1e4f5773a8ad732810a51e9ba2a94acacc9'
  is: 0x
  says: 'this copy weight-6 signer can record an approval right now: the path is armed, not dead'
  for:
  - justification
  - what
- id: signer-no-code
  code: '0xc2d2c1e4f5773a8ad732810a51e9ba2a94acacc9'
  is: empty
  says: the weight-6 signer account holds no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bedc46a7-3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: reopened: the copy is not retired in any way that ends the row - its owner (the Safe itself,
    owner-is-safe) can re-point the guard slot at it: the Safe is 1.4.1 with setGuard in its singleton writing that
    very slot (safe-setguard, safe-guard-slot-const), threshold 1 with three EOA owners (safe-threshold, owners-eoa-c2,
    owners-eoa-3c, owners-eoa-a2), the in-use twin''s hook passes for an approval its weight-6 signer can record
    today (twin-weight, twin-threshold, twin-approve-open), and the guard c (the card was edited after this answer)'
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Weighted-signature Safe guard copy, corrected from the author''s removal to a dormant PQ-17 notice
    while settling: the first refuter agreed with the removal, but the second and third refuters both refuted on
    the reopened ground — the copy''s owner is the Safe itself (a live 1.4.1 proxy, threshold 1, three codeless-EOA
    owners, nonce 5), whose singleton carries setGuard and the guard-manager slot constant, so one Safe transaction
    can re-point the guard slot (currently holding the byte-identical twin 0xe7df520b) back at this copy; and this
    copy''s stored weight-6 signer (0xc2d2c1e4, weights 6/3/3 over threshold 6 — different from the twin''s 3/3/6,
    so the attached twin cannot carry this copy''s stored-key configuration) can still record an approval today
    (executed approveHash success). By the registry rule a dormant contract a live owner could restart stays a notice
    stating the dormancy. The twin holds the fault as its own row (added); the family''s third copy is unnamed (question
    kept). The stored weight-6 signer key holder must rotate before that account takes real code. Reader corrections:
    verdict to finding (INFORMATIONAL, liveness), the refuters'' executed checks carried into the draft, the removal
    question resolved by the twin row. First refuter''s agreement kept as refute-before-edit.json.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: re-run checks ok at the block; my reads show the twin byte-identical, no ERC-1271 selector, an ecrecover EIP-191 path, weight setters, 3 Safe owners incl. the weight-6 signer."
  claims: "d26ebdc6d21ad0d5ecad6e0a004a5ac218ee44fd8fdf89f193c835a08006d171"
related: []
---

## What happens

This address is one of two identical copies of a weighted-signature Safe guard; the Safe detached it and attached the twin. The copy keeps its stored signer keys, and the Safe can re-point the guard slot. Whoever holds this copy weight-6 signer key must rotate it before that account takes real code.

## Evidence

- The [guard](https://etherscan.io/address/0xbedc46a73a713bc49d6a0a6dc3266cec6e0cb039#code) recovers an EIP-191 multi-signature approval with plain ecrecover and gates on stored weights; no ERC-1271 selector.

## Reviewer notes

### Mechanism

The guard verifies Safe transactions with a weighted multi-signature approval: approveHash(bytes32) records an approval when the caller stored weight meets the threshold (plain ecrecover against the stored signer set; no ERC-1271 selector), and checkTransaction consumes it. The Safe owns this copy, so only it can change weights or threshold or re-point the guard slot (keccak256 of the guard-manager string) at it. At the block the Safe guard slot holds the byte-identical twin 0xe7df520b (whose own stored weights differ: a different key holds its weight 6), so this copy is detached but armed: its weight-6 signer can still record an approval today (simulated success), and one Safe setGuard transaction re-points the slot. The Safe is a 1.4.1 proxy (masterCopy 0x41675c09) with threshold 1 and three codeless-EOA owners; its singleton carries setGuard and the guard-manager slot constant. Whoever holds this copy weight-6 signer key must rotate it before that account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A removal: the Safe can re-point the guard slot at this copy (setGuard succeeds in simulation from the Safe), and the copies stored signer weights differ, so the attached twin cannot carry this copy stored-key configuration.
- Ruled out: A fixed-gas recovery: the precompile call forwards all remaining gas.
- Ruled out: An ERC-1271 path: neither selector is in the 4,554-byte code.

### Questions

- The family third same-code copy is unnamed in the registry data, and the guard-slot and weight history (which Safe transaction attached the twin, whether this copy held the slot before) is only answerable from the Safe event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
