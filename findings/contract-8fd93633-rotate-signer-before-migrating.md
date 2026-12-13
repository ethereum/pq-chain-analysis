---
id: contract-8fd93633-rotate-signer-before-migrating
format: 2
title: Contract's co-signed calls stop if a stored signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the admin can replace either signer key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8fd93633233b7d1a7ee95b1db931960779337054"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8fd93633233b7d1a7ee95b1db931960779337054#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace a signer key (rotateEngine for the first, call 0x8a0dac4a for the second) before its account takes real code.
evidence_level: trace
checks:
- id: modules
  bytecode: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  has: 0133e97c97fa96dcae1cf24461bf440e4d1e9a45
  says: the contract's code names the module 0x0133e97c that its signed call delegates to
  for:
  - what
- id: signed-call
  tx: '0x6632b984975e56513d7e48716125139b610b934184feab0b323959f006df180d'
  to: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  ok: true
  says: a signed call 0xbddcbc1e succeeded; its call trace shows two ecrecover results, 0x108070a4 and 0xaec25aa2
  for:
  - what
  - evidence-1
  - notes
- id: signer-set
  logs: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  topic: '0x75a49e957f43d95592091951b766351cc4707650952d75eaeb9ea17c17867bb8'
  topics:
  - '0x000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c'
  from: 26515143
  to: 26515143
  count: 1
  says: the contract recorded 0x108070a4 as an enabled signer at setup
  for:
  - what
  - evidence-1
- id: signer-a-code
  code: '0x108070a4c32ac94f31205b23bc5c70239782461c'
  is: empty
  says: the first signer's account has no code today
  for:
  - justification
- id: signer-b-code
  code: '0xaec25aa2fc1159317ea7a75f28a731823e3a64fc'
  is: empty
  says: the second signer's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  has: 1626ba7e
  absent: true
  says: the contract never names isValidSignature in its plain form
  for:
  - what
- id: no-1271-module
  bytecode: '0x0133e97c97fa96dcae1cf24461bf440e4d1e9a45'
  has: 1626ba7e
  absent: true
  says: the signing module never names isValidSignature in its plain form
  for:
  - what
  - evidence-1
- id: admin-role
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: true
  says: 0xf7a915b7 holds the default admin role
  for:
  - action
  - evidence-2
- id: set-admin
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: 0x
  says: the admin can call 0x5e6d7110, which toggles an address in the signer set of the second co-signed call
  for:
  - notes
- id: set-other
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xe2517d3f'
  says: anyone without the role is refused
  for:
  - notes
- id: co-sign-log
  logs: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  topic: '0x97a030b82e42c147dc6a653e582559de2045218537577a6e4255e094463669ea'
  topics:
  - '0x000000000000000000000000dad0356a6a240acc7b490884598b5bac038af111'
  from: 26531782
  to: 26531782
  min: 1
  says: the co-signed call records a timestamped entry about its subject address; the traced call moved no value
  for:
  - notes
- id: pinned-slot
  storage: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  slot: '0x2dd208e12cf7497f9cd891edc67712ac58ad12a18d4d425a8397af83dd6a7005'
  is: '0x000000000000000000000001aec25aa2fc1159317ea7a75f28a731823e3a64fc'
  says: the second signer's slot holds 0xaec25aa2 with a flag byte above it
  for:
  - what
  - notes
- id: pinned-disable
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000aec25aa2fc1159317ea7a75f28a731823e3a64fc0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  reverts_with: '0x77576900'
  says: 0x5e6d7110 refuses the second signer's address with SameSigner
  for:
  - notes
- id: pinned-enable
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000aec25aa2fc1159317ea7a75f28a731823e3a64fc0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  reverts_with: '0x77576900'
  says: 0x5e6d7110 refuses it the other way too
  for:
  - notes
- id: swap-other
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: 0x
  says: the admin can drop 0x108070a4 from that signer set
  for:
  - notes
- id: config-call
  tx: '0x3c26d67819247ff8b283871a059598c45240cccf39676535b17efd38f57c6f55'
  to: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  ok: true
  says: the one-shot configuration ran at setup and its calldata names 0xaec25aa2 as its fourth address
  for:
  - notes
- id: config-spent
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x1a047d3f0000000000000000000000002f0f844c566df08b3042ba99e8b69449b11d2cbe000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba3000000000000000000000000e35141b2881c6a56c0e988a1e8b68abcc69fa5a5000000000000000000000000aec25aa2fc1159317ea7a75f28a731823e3a64fc0000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000c4e00000000000000000000000000000000000000000000000000000000000000258'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  reverts_with: '0x11b61b6a'
  says: replaying the original configuration at the block reverts AlreadyConfigured
  for:
  - notes
- id: no-1271-shift
  bytecode: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  has: 0b135d3f
  absent: true
  says: nor does the contract build the ERC-1271 selector by a shift
  for:
  - what
- id: no-1271-module-shift
  bytecode: '0x0133e97c97fa96dcae1cf24461bf440e4d1e9a45'
  has: 0b135d3f
  absent: true
  says: nor does the signing module, so its two recoveries are ECDSA only
  for:
  - what
  - evidence-1
- id: engine-slot
  storage: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  slot: '0x2dd208e12cf7497f9cd891edc67712ac58ad12a18d4d425a8397af83dd6a7003'
  is: '0x000001010000000000000047108070a4c32ac94f31205b23bc5c70239782461c'
  says: the first signer's slot holds 0x108070a4 with an epoch counter above it
  for:
  - what
  - notes
- id: rotate-admin
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x28252043000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: 0x
  says: the admin's rotateEngine call with a new address succeeds at the block
  for:
  - what
  - justification
  - action
  - evidence-2
- id: rotate-other
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x28252043000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xe2517d3f'
  says: rotateEngine from anyone without the admin role is refused
  for:
  - evidence-2
- id: second-admin
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x8a0dac4a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: 0x
  says: the admin's call 0x8a0dac4a with a new address succeeds at the block
  for:
  - what
  - justification
  - action
  - evidence-2
- id: second-other
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x8a0dac4a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xe2517d3f'
  says: 0x8a0dac4a from anyone without the admin role is refused
  for:
  - evidence-2
- id: second-write
  bytecode: '0x5e207ea095df941b6f256e730c20819e13859280'
  has: 61559c5f395f51905f5280546001600160a01b0319166001600160a01b03929092169182179055
  says: the module body of 0x8a0dac4a stores the new address into the second signer's slot
  for:
  - what
  - justification
  - action
  - notes
- id: role-holder
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x87b06b2de9d95f5176a73924c43c23f09636c30ba953fd8b3a868a60cb97fe6d'
  - '0xb5694816eefb0911cf60150282698b219b56b367'
  is: true
  says: the sender of the traced co-signed call holds role 0x87b06b2d, which gates the co-signed and the batch entries
  for:
  - what
  - notes
- id: not-paused
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: batch-other
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x0f0a343300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xe2517d3f'
  says: batch entry 0x0f0a3433 refuses a caller without role 0x87b06b2d
  for:
  - notes
- id: batch-holder
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x0f0a343300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb5694816eefb0911cf60150282698b219b56b367'
  reverts_with: '0x86bdc25c'
  says: a role holder passes that gate; its empty batch is refused further in, by the settlement module
  for:
  - notes
- id: batch-helper
  bytecode: '0x0133e97c97fa96dcae1cf24461bf440e4d1e9a45'
  has: 91610a72610a6c836109a289886116dd565b8861294e565b
  says: module entry 0x18cce055 passes each record to the helper at 0x294e
  for:
  - notes
- id: cosign-helper
  bytecode: '0x0133e97c97fa96dcae1cf24461bf440e4d1e9a45'
  has: ee816100e96127eb565b61294e56
  says: the co-signed entry 0xf744c22f jumps into the same helper at 0x294e
  for:
  - notes
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L6610
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25c2a-91a3-73fa-85c0-fa914438ea25 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a263b9-afa0-74db-b38b-7e89187341e5, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two recoveries against slots ...7003 and ...7005, no ERC-1271 form in contract or module; the admin's rotateEngine and 0x8a0dac4a calls succeed at the block; path live, not paused."
  claims: "28d70a4f8eab07d6d207629955664bfe3e42e35273d7ac80cb59878d82407c8e"
related: []
---

## What happens

This contract runs calls co-signed by two stored signer keys, each recovered with ECDSA and no ERC-1271 path. The path is live: both signer accounts hold no code. If a signer's account takes real code, those calls stop until the admin replaces that key; it can replace either.

## Evidence

- A [signed call](https://etherscan.io/tx/0x6632b984975e56513d7e48716125139b610b934184feab0b323959f006df180d) recovered signers 0x108070a4 and 0xaec25aa2, both accounts without code.
- Only the admin 0xf7a915b7 can replace the signers on the [contract](https://etherscan.io/address/0x8fd93633233b7d1a7ee95b1db931960779337054#code): its two replacing calls succeed and others are refused.

## Reviewer notes

### Mechanism

The contract delegates by function to fixed unverified modules. Call 0xbddcbc1e (755 calls in the 151,000 blocks before the block) takes a caller with role 0x87b06b2d, checks the pause flag and delegates to 0xf744c22f in module 0x0133e97c. Its helper at 0x294e checks that the subject is registered and the epoch equals the one in slot ...7003, recovers two signatures and compares them with the addresses in slot ...7003 (0x108070a4) and slot ...7005 (0xaec25aa2); it then records a timestamped entry and emits one event. The traced call moved no value. Call 0xdcf230c9 (70 calls, module 0x5e207ea0) recovered the same two keys.

Both keys can be replaced, by the default admin 0xf7a915b7. rotateEngine (0x28252043, module 0xd1ee1148) writes a new address and the next epoch into slot ...7003. Call 0x8a0dac4a (module 0x5e207ea0) writes its argument into slot ...7005 and refuses only the backup address stored in slot ...701e. Call 0xa851880a, for role 0x427da25f, moves that backup into slot ...7005. Setter 0x5e6d7110 only toggles the signer set of the second call and refuses 0xaec25aa2; configuration 0x1a047d3f is one-shot.

Batch entries 0x17e094a3 and 0x0f0a3433 take the same role, run the settlement modules and pass each listed record to 0x18cce055 in module 0x0133e97c, which calls the same helper: a record needs both signatures there too. Under EIP-8151 a signer whose account has real code is not recovered; an EIP-7702 delegation still recovers.

### Checks

- Not a proxy; owner() and admin() give no answer; not verified on Sourcify or Blockscout.
- Traces of 0x6632b984 and 0x4b8b70ef read by the first reader (not re-run): no balance change, one event, three storage writes.
- Runtime code of the contract and its six modules read at the block: neither form of the ERC-1271 selector is in any.
- Local EVM run with the slots as read: 0x18cce055 with the traced attestation as its record makes two ecrecover calls and loads slot ...7005; a changed byte in either signature reverts. 0x8a0dac4a from the admin stores the new address into slot ...7005.
- hasRole at the block: role 0x87b06b2d is held by 0xbce0e4fb, 0x2cccb6c7, 0xf6fcee9c and 0xb5694816, not by the admin or the deployer; role 0x427da25f by 0x69196bf0.
- The settlement modules also use ecrecover and slot ...7003; their value flows were not walked.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and two traced calls (task #558, rows 168, 194, 196 and 197).
- 2026-12-10: answered #1146's questions: pinned signer refused both ways, configuration one-shot, co-signed call moves no value.
- 2026-12-11: second reading for #1640: a second writer of the co-signed record found; stays a candidate.
- 2026-12-11: reading for #1733: the batch entries need the same role and both signatures; the admin's 0x8a0dac4a replaces the second signer. Justification and action corrected.
