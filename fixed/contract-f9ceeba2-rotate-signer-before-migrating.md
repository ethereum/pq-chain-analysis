---
id: contract-f9ceeba2-rotate-signer-before-migrating
format: 2
title: Signed mints stop accepting the owner if its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9ceeba263919024730336dbbaed0884e0a263ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87fadf44bc06a8c9ae965edfe72ee703cef703c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Transfer ownership to a key that stays an EOA before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: self-code
  code: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  is: contract
  bytes: 15623
  says: the address runs 15,623 bytes of unverified code at the block
  for:
  - notes
- id: owner
  call: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  fn: owner()(address)
  is: '0x87fadf44bc06a8c9ae965edfe72ee703cef703c5'
  says: the owner at the block is 0x87fadf44, the key recovered in 2022
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x87fadf44bc06a8c9ae965edfe72ee703cef703c5'
  is: empty
  says: the owner key holds no code at the block (an EOA)
  for:
  - evidence-2
  - justification
- id: transfer-own
  selector: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  fn: transferOwnership(address)
  says: the code has transferOwnership, which replaces the owner
  for:
  - action
  - justification
- id: owner-write
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 5b600a80546001600160a01b038381167f
  says: the ownership routine writes the new owner into slot 0x0a
  for:
  - action
  - justification
- id: recover
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers with the ECDSA precompile and forwards all gas to it
  for:
  - what
- id: cmp-a
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 612175600a546001600160a01b031690565b6001600160a01b0316816001600160a01b0316146121bf576040517f3f88fec7
  says: the SA-A mint reverts unless the recovered address equals the owner in slot 0x0a
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-h
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 6116b2600a546001600160a01b031690565b6001600160a01b0316816001600160a01b0316146116fc576040517f3f88fec7
  says: the SA-H mint reverts unless the recovered address equals the owner in slot 0x0a
  for:
  - action
  - evidence-1
  - justification
  - what
- id: flag-a
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 5b600f54610100900460ff16612200576040517f483300ee
  says: the SA-A mint reverts unless byte 1 of slot 0x0f is set
  for:
  - what
- id: flag-h
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 5b600f5460ff16611738576040517f483300ee
  says: the SA-H mint reverts unless byte 0 of slot 0x0f is set
  for:
  - what
- id: cap-h
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 5b600b54600c54611749906001613a22565b111561178157
  says: the SA-H mint needs slot 0x0c plus one to stay within slot 0x0b
  for:
  - notes
- id: set-b1
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 5b600a546001600160a01b0316331461134157
  says: an owner-only check guards the setter of byte 1 of slot 0x0f
  for:
  - what
- id: set-b0
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 5b600a546001600160a01b0316331461246857
  says: an owner-only check guards the setter of byte 0 of slot 0x0f
  for:
  - what
- id: set-reserve
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 5b600a546001600160a01b03163314611c8e57
  says: an owner-only check guards the setter that writes slot 0x0b
  for:
  - what
- id: reserve-bounds
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 5b600c54841015611ce657600080fd5b600b93909355
  says: the new reserve must be at least slot 0x0c before it is stored in slot 0x0b
  for:
  - notes
- id: no-1271
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signed-tx
  tx: '0x1e7f3c086e61fa462a3ab01059163057de2b3e7f402b8088aa0892335ad81a52'
  to: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  ok: true
  says: a 2022 SA-A mint signed by the owner key went through
  for:
  - evidence-2
- id: flags
  storage: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  slot: '0xf'
  is: '0x0000000000000000000000000000000000000000000000000000000002000000'
  says: bytes 0 and 1 of slot 0x0f are clear at the block, so both signed mints are paused
  for:
  - what
- id: supply
  call: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  fn: totalSupply()(uint256)
  is: 3106
  says: 3,106 tokens exist at the block, of a cap of 10,000
  for:
  - what
- id: reserve
  storage: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000628'
  says: the reserve (slot 0x0b) is 1,576 at the block
  for:
  - what
- id: reserve-used
  storage: '0xf9ceeba263919024730336dbbaed0884e0a263ee'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000628'
  says: 1,576 reserved tokens are minted at the block, the whole reserve
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9ceeba2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: two signed mints accept only the owner''s ECDSA signature;
    both are dormant at the block and only the owner can reopen them, and transferOwnership replaces the key. Re-rated
    from LOW to INFORMATIONAL (PQ-17), a migration notice; a candidate at bytecode level. The refuter agreed after
    one read; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signed mints compare ECDSA with the owner (cmp-a, cmp-h); flags clear and reserve used (flags, reserve-used); owner setters reopen them (set-b1, set-b0, set-reserve)"
  claims: "14ece156d96b62de6b5fc4589858ab8f086c9fea1a66b2d950c4a409b6f9d9ab"
related: []
---

## What happens

This NFT contract has two mints that accept a caller only with the owner's ECDSA signature. Both are paused at the block, and the owner can reopen them. If the owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xf9ceeba263919024730336dbbaed0884e0a263ee#code): both signed mints revert unless the recovered signer is the owner, and never ask ERC-1271.
- [A signed mint of 2022](https://etherscan.io/tx/0x1e7f3c086e61fa462a3ab01059163057de2b3e7f402b8088aa0892335ad81a52) went through; the owner key holds no code at the block.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. 0xeaa985a4(uint8 quantity, uint8 allowance, bytes sig) hashes 'SA-A', the allowance and the caller, recovers the signer with the precompile (all gas forwarded) and reverts unless it equals the owner in slot 0x0a. It then needs byte 1 of slot 0x0f set, totalSupply + quantity - slot 0x0c <= 10,000 - slot 0x0b, the caller's count within the signed allowance and the exact price. 0x8268557c(bytes sig) hashes 'SA-H', 1 and the caller, makes the same owner comparison, needs byte 0 of slot 0x0f set, slot 0x0c + 1 <= slot 0x0b and one mint per caller. At the block slot 0x0f is 0x02000000 (bytes 0 and 1 clear: both mints paused), totalSupply is 3,106 and slots 0x0b and 0x0c are both 1,576. The SA-A mint has 6,894 tokens left and the owner reopens it with 0x6083dbdb. The SA-H mint has no reserve left: the owner reopens it with 0xf69fac8c and by raising slot 0x0b through 0x9f83dd14, which accepts a value from 1,576 up to 8,469. All three setters and transferOwnership are owner-only; the owner is 0x87fadf44, an EOA at the block, recovered in every signed mint of October 2022.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good: both flags have owner setters and 6,894 tokens of the 10,000 cap are left, so the owner can reopen both mints.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
