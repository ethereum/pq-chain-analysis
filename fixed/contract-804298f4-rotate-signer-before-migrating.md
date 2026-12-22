---
id: contract-804298f4-rotate-signer-before-migrating
format: 2
title: KOD token's member keys must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a member key moves to real code; the owner can swap members first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x804298f4b87b011330fb853254ebe0cb84c77a63'
  code: bytecode
  code_url: https://etherscan.io/address/0x804298f4b87b011330fb853254ebe0cb84c77a63#code
  proxy_of: '0xabe5ef1bb97de86bfc6cd097573fa244bb252486'
  copies: 7
  family: 795fa4a42ecb0e4784f2c8c72d20701d
  upgradeable: 'yes'
  admin: '0xa5836689cb1d1fbfa027259bf19a58e01472b409'
value:
  usd: 2128
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace a member key with addMember and removeMember before that member's account takes real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0xabe5ef1bb97de86bfc6cd097573fa244bb252486'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 signature checks
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xabe5ef1bb97de86bfc6cd097573fa244bb252486'
  has: 5574696c733a2065637265636f7665722072657475726e65642030
  says: 'the code recovers a signature with ecrecover (''Utils: ecrecover returned 0'')'
  for:
  - evidence-1
  - justification
  - what
- id: add
  selector: '0xabe5ef1bb97de86bfc6cd097573fa244bb252486'
  fn: addMember(address)
  says: addMember exists in the code
  for:
  - action
  - evidence-1
  - justification
- id: remove
  selector: '0xabe5ef1bb97de86bfc6cd097573fa244bb252486'
  fn: removeMember(address)
  says: removeMember exists in the code
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x804298f4b87b011330fb853254ebe0cb84c77a63'
  fn: owner()(address)
  is: '0xb2EC7ED4d464bE88E004dDF45a71ddD888903Fc3'
  says: the owner who may add and remove members is set
  for:
  - action
  - justification
- id: ownercode
  code: '0xb2ec7ed4d464be88e004ddf45a71ddd888903fc3'
  is: contract
  says: the owner is a contract (a Safe proxy)
  for:
  - notes
- id: unpaused
  call: '0x804298f4b87b011330fb853254ebe0cb84c77a63'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: members
  selector: '0xabe5ef1bb97de86bfc6cd097573fa244bb252486'
  fn: members(address)
  says: the code keeps a member set
  for:
  - evidence-1
  - justification
  - what
- id: nonmember
  call: '0x804298f4b87b011330fb853254ebe0cb84c77a63'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  reverts_with: Invalid signer
  says: a valid ECDSA signature by a key that is not a member is refused
  for:
  - evidence-1
  - justification
  - what
- id: add-gate
  call: '0x804298f4b87b011330fb853254ebe0cb84c77a63'
  fn: addMember(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can add a member
  for:
  - action
  - evidence-1
  - justification
- id: remove-gate
  call: '0x804298f4b87b011330fb853254ebe0cb84c77a63'
  fn: removeMember(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can remove a member
  for:
  - action
  - evidence-1
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-804298f4-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KOD token proxy (implementation 0xabe5ef1b, unverified): isValidSignature recovers one ECDSA
    signature and accepts only a stored member (a non-member''s valid signature reverts ''Invalid signer''); four
    members at the block, none with code; the owner, a live Safe, swaps members with owner-only addMember and removeMember.
    Re-rated from LOW to INFORMATIONAL PQ-17. Reworked after the card check: call checks now back the member gate
    and the owner-only setters. The second refuter agreed. Holds 1.18 ETH. Stays a candidate (bytecode only).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks (ERC-1271 recovery limited to stored members, owner-only add/remove by a live Safe, not paused) and the name KOD is read from the chain; INFORMATIONAL PQ-17 with liveness impact and the rotate action follow the migration-notice rules, and the card stays a candidate with its open question."
  claims: "3fd65094d232e729b47cc94043728ac96364bc7b462486268f4309e23fed345e"
related: []
---

## What happens

This contract answers signature checks made against it (ERC-1271) by recovering one ECDSA signature and accepting it only if the signer is a stored member. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [code behind this proxy](https://etherscan.io/address/0xabe5ef1bb97de86bfc6cd097573fa244bb252486#code) has isValidSignature, which rejects a signer that is not a member, and owner-only addMember and removeMember.

## Reviewer notes

### Mechanism

Unverified implementation, read from a decompile. isValidSignature(bytes32,bytes) (0x1626ba7e) requires a 65-byte signature, recovers it with ecrecover, requires a nonzero result and members[signer] (mapping at slot 0x01fa), else reverts (the decompile shows 'Invalid signer'; that text is not in the bytecode as a plain string); on success it returns the ERC-1271 magic value. addMember (0xca6d56dc) and removeMember (0x0b1ca49a) set and clear the member flag, owner only and only while not paused. The owner at the block is a Safe proxy; the contract is not paused. Members also gate deposit().

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for members with code: isValidSignature recovers only, with no code-size branch (decompile).
- Ruled out: a fixed gas amount for the recovery: the scanner found no gas constant for this code.
- Ruled out: a paused or ownerless contract: paused() is false and owner() is a live Safe at the block.

### Questions

- Which addresses are members at the block (MemberAdded and MemberRemoved logs), and which contracts call isValidSignature on this address?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
