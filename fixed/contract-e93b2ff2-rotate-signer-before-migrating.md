---
id: contract-e93b2ff2-rotate-signer-before-migrating
format: 2
title: Entry signer to replace before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Fails only if the signer's account takes real code; the owner can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  code: bytecode
  code_url: https://etherscan.io/address/0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x846721b6048a1edf774dccd249465beef53d2d3b'
value:
  usd: 1043
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call grantRole for a new signer key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover-call
  bytecode: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  has: 60a0016020604051602081039080840390855afa15
  says: the code calls ecrecover (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: entry-selector
  bytecode: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  has: d33c3df1
  says: the signed entry function's selector is in the code
  for:
  - evidence-2
- id: bad-sig
  call: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  data: '0xd33c3df1000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: InvalidSignature
  says: a signature whose recovered address lacks the role is refused
  for:
  - evidence-1
  - what
- id: signer-role
  call: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0x8015718c41d873be52e705a3a14c7bb647fa8407'
  is: 'true'
  says: 0x8015...8407 holds the signer role
  for:
  - justification
  - what
- id: signer-code
  code: '0x8015718c41d873be52e705a3a14c7bb647fa8407'
  is: empty
  says: that signer has no code
  for:
  - justification
- id: owner
  call: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  fn: owner()(address)
  is: '0x846721b6048a1edf774dccd249465beef53d2d3b'
  says: the owner is 0x8467...2d3b
  for:
  - what
- id: grant-owner
  call: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  data: '0x2f2ff15daf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x846721b6048a1edf774dccd249465beef53d2d3b'
  is: 0x
  says: the owner can grant the signer role to a new address
  for:
  - action
  - justification
  - what
- id: grant-other
  call: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  data: '0x2f2ff15daf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only callable by owner
  says: nobody else can
  for:
  - action
  - what
- id: entry-tx
  tx: '0x8f807d400e388c6361010330d31bf6d6620f0405848d89649fb094e33109bfa5'
  to: '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  ok: true
  says: a call to the signed entry function succeeded
  for:
  - evidence-2
- id: idle-balance-18m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  at: 18000000
  is: '578000000000000000'
  says: the contract held 0.578 ETH at block 18,000,000
  for:
  - what
- id: idle-balance-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c'
  is: '578000000000000000'
  says: it holds the same 0.578 ETH at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e93b2ff2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 or a new sentence: the card must say the contract is idle: no signed entry since block
    17,849,358 (Aug 2023), the 0.578 ETH it holds the same at block 18,000,000 and at the pinned block (idle-balance-18m,
    idle-balance-now), though the owner and the signer are live accounts so the path can be restarted; direct-path:
    could not check whether the same act exists without a signature; if it does, the pattern may be PQ-19 (the card
    was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Entry signer to replace before its account takes real code. The contract''s signed entry function
    accepts a call when ECDSA recovers an address that holds a stored role. A holder whose account takes real code
    stops counting; a 7702 delegation keeps working. The owner can grant the role to a new key. Its ETH is unchanged
    since block 18M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter:
    disagree. Idleness sentence added from the refuter''s checks; the refuter could not check a direct path in the
    unverified code.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: ecrecover staticcall, no 1271 selector, role-holding signer is an EOA, owner-only grantRole confirmed by reverts and owner call"
  claims: "04f42dc33059e04c5d711bf12bdfd449b537550d6861b9202f087fc012f6b39f"
related: []
---

## What happens

The contract's signed entry function accepts a call when ECDSA recovers an address that holds a stored role. A holder whose account takes real code stops counting; a 7702 delegation keeps working. The owner can grant the role to a new key. Its ETH is unchanged since block 18M.

## Evidence

- [The contract's code](https://etherscan.io/address/0xe93b2ff263f57a614b9866fb3b12ceb01c8cf23c#code) recovers the signature with ECDSA and refuses an address without the role.
- [A call to the signed entry function](https://etherscan.io/tx/0x8f807d400e388c6361010330d31bf6d6620f0405848d89649fb094e33109bfa5) succeeded.

## Reviewer notes

### Mechanism

Unverified code read as bytecode (a decompiler's reading is the lead; the checks re-run the facts). The entry function d33c3df1(address,uint64,uint256,uint16,bytes) recovers the signer with OpenZeppelin 4.x style ECDSA (revert strings 'ECDSA: invalid signature ...'), staticcalls address 1 with all gas, then requires the recovered address to hold role 0xaf29...a02c in the AccessControl-style mapping (revert InvalidSignature otherwise). No ERC-1271 path (selector 1626ba7e absent). grantRole is owner-only. revokeRole needs the role admin (default admin role) which the owner does not hold at the block, so the old signer is replaced by adding a holder, not removed. State: 0 calls in the 90 days to the block, last recovery known at block 17,849,358 (dossier lead, not a check); the contract holds 0.578 ETH that role holders can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call twin of the signed entry (PQ-19): the signature authorises another user's entry; no function lets the signer do the same act itself.
- Ruled out: an ERC-1271 path: selector 1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for ecrecover: the call forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
