---
id: contract-36d28b5c-signed-shortcut-lost
format: 2
title: 'Safe on a modified singleton: owner Safes'' signers lose their ECDSA shortcut'
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut stops: each signer still approves through its owner Safe by direct calls
  (approveHash).'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36d28b5c6af2ef894b5612c0563f39a3d9289c43'
  code: bytecode
  code_url: https://etherscan.io/address/0x36d28b5c6af2ef894b5612c0563f39a3d9289c43#code
  proxy_of: '0x3f9b68b472cfd8872fc31c7854ab3a2d231d9279'
  copies: 107
  family: 29fe6f0117635132e4fe78137c7c3543
value:
  usd: 1805
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: A signer that moves to real code should approve through its owner Safe with a direct call and approveHash.
evidence_level: bytecode
checks:
- id: owners
  call: '0x36d28b5c6af2ef894b5612c0563f39a3d9289c43'
  fn: getOwners()(address[])
  is:
  - '0xa07249fbd75a3491ebe2216c505eacfb8e574065'
  - '0xfadfd540ab59f203b7012efaf6b42bfec0e8f2f9'
  - '0xec015a735f4196f5971ae23ed8a19e06aaec5f58'
  says: the Safe has three owners
  for:
  - what
- id: threshold
  call: '0x36d28b5c6af2ef894b5612c0563f39a3d9289c43'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owners must approve
  for:
  - what
- id: version
  call: '0x36d28b5c6af2ef894b5612c0563f39a3d9289c43'
  fn: VERSION()(string)
  is: 1.3.0
  says: the singleton reports Safe 1.3.0
  for:
  - notes
- id: o1
  code: '0xa07249fbd75a3491ebe2216c505eacfb8e574065'
  is: contract
  says: owner 1 holds real code
  for:
  - notes
- id: o2
  code: '0xfadfd540ab59f203b7012efaf6b42bfec0e8f2f9'
  is: contract
  says: owner 2 holds real code
  for:
  - notes
- id: o3
  code: '0xec015a735f4196f5971ae23ed8a19e06aaec5f58'
  is: contract
  says: owner 3 holds real code
  for:
  - notes
- id: o1impl
  storage: '0xa07249fbd75a3491ebe2216c505eacfb8e574065'
  slot: '0x0'
  is: '0x0000000000000000000000003f9b68b472cfd8872fc31c7854ab3a2d231d9279'
  says: owner 1 is a Safe proxy of the same singleton
  for:
  - what
- id: o2impl
  storage: '0xfadfd540ab59f203b7012efaf6b42bfec0e8f2f9'
  slot: '0x0'
  is: '0x0000000000000000000000003f9b68b472cfd8872fc31c7854ab3a2d231d9279'
  says: owner 2 is a Safe proxy of the same singleton
  for:
  - what
- id: o3impl
  storage: '0xec015a735f4196f5971ae23ed8a19e06aaec5f58'
  slot: '0x0'
  is: '0x0000000000000000000000003f9b68b472cfd8872fc31c7854ab3a2d231d9279'
  says: owner 3 is a Safe proxy of the same singleton
  for:
  - what
- id: approvehash
  selector: '0x3f9b68b472cfd8872fc31c7854ab3a2d231d9279'
  fn: approveHash(bytes32)
  says: the singleton has approveHash, an on-chain approval for owners
  for:
  - action
  - justification
  - what
- id: legacy1271
  bytecode: '0x3f9b68b472cfd8872fc31c7854ab3a2d231d9279'
  has: 6320c13b0b
  says: the singleton asks contract owners through the legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: nested-isowner
  bytecode: '0x3f9b68b472cfd8872fc31c7854ab3a2d231d9279'
  has: 16632f54bf6e8b6040
  says: checkNSignatures calls isOwner(recovered) on each owner (PUSH4 2f54bf6e with the recovered address)
  for:
  - evidence-1
  - justification
  - what
- id: canonical-lacks
  bytecode: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  has: 16632f54bf6e8b6040
  absent: true
  says: the canonical Safe 1.3.0 singleton has no such call
  for:
  - evidence-1
  - what
- id: l2-lacks
  bytecode: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  has: 16632f54bf6e8b6040
  absent: true
  says: the canonical Safe L2 1.3.0 singleton has no such call
  for:
  - evidence-1
  - what
- id: o1-has-b11e
  call: '0xa07249fbd75a3491ebe2216c505eacfb8e574065'
  fn: isOwner(address)(bool)
  args:
  - '0xb11e578c8d003de2d25361e1dad475a23da23f87'
  is: 'true'
  says: owner Safe 1 has the recovered EOA 0xb11e578c as owner
  for:
  - what
- id: o2-has-ec21
  call: '0xfadfd540ab59f203b7012efaf6b42bfec0e8f2f9'
  fn: isOwner(address)(bool)
  args:
  - '0xec21182571cd6c45275b88afc523d90806dd6ec6'
  is: 'true'
  says: owner Safe 2 has the recovered EOA 0xec211825 as owner
  for:
  - notes
- id: not-direct-owner
  call: '0x36d28b5c6af2ef894b5612c0563f39a3d9289c43'
  fn: isOwner(address)(bool)
  args:
  - '0xb11e578c8d003de2d25361e1dad475a23da23f87'
  is: 'false'
  says: the recovered EOA is not a direct owner of this Safe
  for:
  - what
- id: eoa-b11e
  code: '0xb11e578c8d003de2d25361e1dad475a23da23f87'
  is: empty
  says: the recovered signer is a plain EOA
  for:
  - what
- id: o1-owners
  call: '0xa07249fbd75a3491ebe2216c505eacfb8e574065'
  fn: getOwners()(address[])
  is:
  - '0xb11e578c8d003de2d25361e1dad475a23da23f87'
  - '0xb930258cb5107b9f54fb3ec8bd180ed8b361354e'
  says: owner 1 is a Safe of two EOA signers
  for:
  - notes
- id: o2-owners
  call: '0xfadfd540ab59f203b7012efaf6b42bfec0e8f2f9'
  fn: getOwners()(address[])
  is:
  - '0xdb64b23273924eb83964f72fdce766457ef167b5'
  - '0xec21182571cd6c45275b88afc523d90806dd6ec6'
  says: owner 2 is a Safe of two EOA signers
  for:
  - notes
- id: o3-owners
  call: '0xec015a735f4196f5971ae23ed8a19e06aaec5f58'
  fn: getOwners()(address[])
  is:
  - '0xb21b3b6a5c6c822d915b2180aad4677590209516'
  says: owner 3 is a Safe of one EOA signer
  for:
  - notes
- id: e2
  code: '0xb930258cb5107b9f54fb3ec8bd180ed8b361354e'
  is: empty
  says: nested signer is an EOA
  for:
  - what
- id: e3
  code: '0xdb64b23273924eb83964f72fdce766457ef167b5'
  is: empty
  says: nested signer is an EOA
  for:
  - what
- id: e4
  code: '0xec21182571cd6c45275b88afc523d90806dd6ec6'
  is: empty
  says: nested signer is an EOA
  for:
  - what
- id: e5
  code: '0xb21b3b6a5c6c822d915b2180aad4677590209516'
  is: empty
  says: nested signer is an EOA
  for:
  - what
- id: nomodules
  call: '0x36d28b5c6af2ef894b5612c0563f39a3d9289c43'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '10'
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module enabled
  for:
  - notes
- id: noguard
  storage: '0x36d28b5c6af2ef894b5612c0563f39a3d9289c43'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no guard set
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36d28b5c6af2ef894b5612c0563f39a3d9289c43'
  is: '1000000000000000000'
  says: the Safe holds 1 ETH
  for:
  - notes
- id: th1
  call: '0xa07249fbd75a3491ebe2216c505eacfb8e574065'
  fn: getThreshold()(uint256)
  is: '1'
  says: owner Safe 0xa07249fb… needs one signer
  for:
  - action
  - justification
  - what
- id: th2
  call: '0xfadfd540ab59f203b7012efaf6b42bfec0e8f2f9'
  fn: getThreshold()(uint256)
  is: '1'
  says: owner Safe 0xfadfd540… needs one signer
  for:
  - action
  - justification
  - what
- id: th3
  call: '0xec015a735f4196f5971ae23ed8a19e06aaec5f58'
  fn: getThreshold()(uint256)
  is: '1'
  says: owner Safe 0xec015a73… needs one signer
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
- who: r-36d28b5c-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the singleton 0x3f9b68b4 is a modified Safe 1.3.0 whose checkNSignatures accepts an
    ECDSA signature by any signer of an owner Safe (nested isOwner lookup), so this Safe recovers EOA keys (0xb11e578c,
    0xec211825, 0xb930258c; 26 recoveries seen) at its own address; it is affected and needs a card of its own (the
    card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe proxy (1.3.0) on an unverified, modified singleton 0x3f9b68b4: its checkNSignatures recovers
    ECDSA and, when the recovered signer is not an owner, asks each owner contract isOwner(recovered) (bytes 16632f54bf6e8b6040,
    absent from both canonical 1.3.0 singletons), so it accepts the code-less EOA signers of its three owner Safes
    (0xa07249fb, 0xfadfd540, 0xec015a73; 26 such recoveries here). Moved rotate-signer-before-migrating LOW -> signed-shortcut-lost
    INFORMATIONAL PQ-19: each owner Safe has threshold 1, so a signer with real code still has its owner Safe approve
    here by direct calls (execTransaction as sender, then approveHash), which the verifier ran by eth_call for 0xec015a73.
    Holds about $1,805; family 29fe6f01 is the singleton''s. History: the author proposed removal; the lead ruled
    removal on the fact that this Safe recovers no ECDSA key; the second refuter showed the modified check and the
    lead agreed to keep a card; the reader wrote it as PQ-17; the verifier showed the direct approveHash route,
    so PQ-19 (patterns.md step 3). The owner-Safe row 0xa07249fb was withdrawn before merge.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: nested-isowner (bytecode 16632f54bf6e, absent from canonical 1.3.0/L2) lets owner Safes' EOA signers sign; approveHash and owner-Safe thresholds of 1 keep the direct path"
  claims: "4543a190bdf6ea69c8da2e60b4384c3666ffa0a0f57f3c8b2575829a653d0ed8"
related: []
---

## What happens

This 2-of-3 Safe's owners are three other Safes. Its modified signature check also accepts an ECDSA signature from a signer of an owner Safe. If such a signer's account takes real code, its signature stops counting here; it can still have its owner Safe approve by direct calls.

## Evidence

- The singleton's [bytecode](https://etherscan.io/address/0x3f9b68b472cfd8872fc31c7854ab3a2d231d9279#code) asks each owner isOwner(recovered address), a call canonical Safe 1.3.0 lacks.

## Reviewer notes

### Mechanism

Safe proxy (version 1.3.0) on an unverified singleton 0x3f9b68b472cfd8872fc31c7854ab3a2d231d9279 whose checkNSignatures is modified (pc 0x22b9-0x244c): when an ECDSA-recovered signer is not an owner, it loops over getOwners() and, for each owner with code, staticcalls owner.isOwner(recovered) (selector 2f54bf6e, bytes 16632f54bf6e8b6040, absent from the canonical Safe 1.3.0 and Safe L2 1.3.0 singletons); on true the signature counts as that owner. The three owners are Safe proxies of the same singleton: 0xa07249fbd75a3491ebe2216c505eacfb8e574065 (signers 0xb11e578c, 0xb930258c), 0xfadfd540ab59f203b7012efaf6b42bfec0e8f2f9 (0xdb64b232, 0xec211825) and 0xec015a735f4196f5971ae23ed8a19e06aaec5f58 (0xb21b3b6a), all signers without code. The dossier lists 26 recoveries of such signers at this address up to block 22,365,698. Contract owners are also asked through the legacy isValidSignature(bytes,bytes) and can approveHash, so an owner Safe whose signers all move to code still approves by those paths; a single signer that moves loses only its direct ECDSA path here. No modules, no guard. Holds 1 ETH and priced tokens (about $1,805). Pattern (reader, after the verifier): PQ-19, not PQ-17: each owner Safe needs one signer (threshold 1), so each signer can call its owner Safe's execTransaction as msg.sender (no signature) to call approveHash here, the same approval by a direct path; the verifier ran that route for owner Safe 0xec015a73 with an eth_call at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 107 addresses run this code.
- Ruled out: Not affected as a Safe whose owners are all contracts: the modified check recovers ECDSA here and accepts owner Safes' signers (the second refuter's finding; the first removal draft is kept as draft-removal.json).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
