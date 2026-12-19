---
id: contract-86853545-rotate-signer-before-migrating
format: 2
title: Multisig owners must be replaced before owners move to real code
status: candidate
severity: INFORMATIONAL
justification: An owner in real code counts only when it sends the call itself; owners' signatures can replace its
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86853545c99ac7491d1088c84740f284108c00dd'
  code: bytecode
  code_url: https://etherscan.io/address/0x86853545c99ac7491d1088c84740f284108c00dd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4209
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an owner key through the owners' signed add and remove functions before that owner moves its account
  to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x86853545c99ac7491d1088c84740f284108c00dd'
  has: 7369676e6572206e656564206d6f7265
  says: the code requires enough recovered signers ('signer need more')
  for:
  - what
- id: add
  says: the signed function that sets an address as owner is present
  bytecode: '0x86853545c99ac7491d1088c84740f284108c00dd'
  has: 63b8a33a2b
  for:
  - action
  - justification
- id: remove
  says: the signed function that clears an owner is present
  bytecode: '0x86853545c99ac7491d1088c84740f284108c00dd'
  has: 63afa6b81a
  for:
  - action
  - justification
- id: no1271
  absent: true
  says: no ERC-1271 selector in the code
  bytecode: '0x86853545c99ac7491d1088c84740f284108c00dd'
  has: 1626ba7e
  for:
  - what
- id: owner
  call: '0x86853545c99ac7491d1088c84740f284108c00dd'
  data: '0x2f54bf6e000000000000000000000000ddcca3d7ff6e1858d6df9828c19d3f8014b3e1d6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer recovered in past transfers is an owner
  for:
  - notes
- id: total
  call: '0x86853545c99ac7491d1088c84740f284108c00dd'
  fn: ownerTotal()(uint8)
  is: '4'
  says: the wallet counts 4 owners
  for:
  - what
- id: self
  bytecode: '0x86853545c99ac7491d1088c84740f284108c00dd'
  has: 5b3360009081526020819052604081205460ff161515600103611e545780611e50816125f056
  says: the sender adds one approval when isOwner[msg.sender] is set
  for:
  - evidence-1
  - justification
  - what
- id: other
  bytecode: '0x86853545c99ac7491d1088c84740f284108c00dd'
  has: 73ffffffffffffffffffffffffffffffffffffffff82163314155b1561
  says: a recovered owner adds an approval only when it is not the sender
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  bytecode: '0x86853545c99ac7491d1088c84740f284108c00dd'
  has: 6001841180156120705750808410155b
  says: the approval count must exceed one and reach the threshold
  for:
  - evidence-1
  - what
- id: slot2
  storage: '0x86853545c99ac7491d1088c84740f284108c00dd'
  slot: 2
  is: '0x040302'
  says: thresholds 2 and 3 and an owner count of 4 packed in slot 2
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-86853545-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 4-owner multisig: an owner that sends the call counts as one approval without signing,
    and every call needs at least two approvals (slot 2: thresholds 2 and 3, 4 owners), so another owner must always
    sign with ECDSA (no ERC-1271; recoveries get all gas); owners can be replaced through the signed owner functions.
    Re-rated from LOW to INFORMATIONAL PQ-17. Reworked after the card check found the caller handling missing; the
    second refuter confirmed it in the bytecode and agreed. Stays a candidate (bytecode only).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on bytecode, storage and call checks that pass at the block (sender counts once, recovered non-sender owners add, count >1 and threshold, 4 owners, no ERC-1271, signed add/remove). PQ-17 INFORMATIONAL migration-notice with liveness impact and a rotate-first action follows the rules; it stays a candidate with its open question."
  claims: "4371d4d2d6ac9176f00caf50ab7e4568f9db2f92bdc4eb6c304dd1316625a4e6"
related: []
---

## What happens

This unverified wallet moves ETH and changes its 4 owners on two or more approvals: an owner sending the call counts once, other owners sign with ECDSA. An owner in real code still counts as sender, but its signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x86853545c99ac7491d1088c84740f284108c00dd#code) counts the sender if an owner, adds each recovered owner other than the sender, and needs at least two.

## Reviewer notes

### Mechanism

From the disassembly and decompiled bytecode: each state-changing function checks a deadline and a one-time nonce, hashes the chain id, the sender (pc 7677) and the contract into the digest, then counts approvals: one if isOwner[msg.sender] (pc 7722-7759), plus one for each signature recovered with ecrecover (all gas forwarded) whose signer is an owner and is not the sender (pc 8188-8216), signers in ascending order. It then requires count > 1 and count >= a threshold read from slot 2 (byte 0 or byte 1 by an argument; slot 2 = 0x040302: thresholds 2 and 3, 4 owners) (pc 8261-8304). Owners are added (0xb8a33a2b) and removed (0xafa6b81a) by the same signed scheme. So an owner in real code still counts as the sender but cannot add its approval to another owner's call; at least one other owner must always sign with ECDSA, and if every owner moves to real code nothing can pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas for the recovery: GAS is pushed before the STATICCALL to the precompile.
- Ruled out: a direct path (PQ-19): no on-chain approval exists besides being the sender, which counts once and never meets count > 1 alone, so an owner in real code loses its co-signature.
- Ruled out: the fallback (pc 226-291) only accepts plain ETH, from owners unless a flag in slot 7 is set; it moves nothing out.
- Ruled out: the signer recovered in 31 calls (0xddcca3...e1d6) is an owner with no code at the block.

### Questions

- Who holds the other three owner keys, and whose is the ETH (needs the owner-added logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
