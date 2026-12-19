---
id: contract-79551eec-rotate-signer-before-migrating
format: 2
title: An NFT drop's order-signing key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the stored signer moves its account to real code, and the owner can replace
  that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79551eecaa1da5f90ec85b47395cc33378b624d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x79551eecaa1da5f90ec85b47395cc33378b624d4#code
  proxy_of: '0x569cfa3869e5bfd9f32d10c3c96262333876f8bd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2c73e646b3446eee618bff1cc2ec89676f6af739'
value:
  usd: 130
  basis: held
activity: {}
impact: liveness
action: Call _changeSigner to set a new signer before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x569cfa3869e5bfd9f32d10c3c96262333876f8bd'
  has: 039060015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all available gas
  for:
  - evidence-1
  - justification
  - what
- id: signerread
  bytecode: '0x569cfa3869e5bfd9f32d10c3c96262333876f8bd'
  has: 5b6101e09060081c6101c7565b6101e09054613a94
  says: in the same code block, storage slot 0x194 is loaded and shifted right by 8 bits
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x569cfa3869e5bfd9f32d10c3c96262333876f8bd'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector is in the code
  for:
  - notes
- id: signer
  storage: '0x79551eecaa1da5f90ec85b47395cc33378b624d4'
  slot: '0x194'
  is: '0x000000000000000000000091ca4f4398c2daa16ec295eb0c13d015e905bdaa00'
  says: the stored signer is 0x91ca4f4398c2daa16ec295eb0c13d015e905bdaa, flag byte 0
  for:
  - action
  - evidence-2
  - justification
- id: signercode
  code: '0x91ca4f4398c2daa16ec295eb0c13d015e905bdaa'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: setter-gate
  bytecode: '0x569cfa3869e5bfd9f32d10c3c96262333876f8bd'
  has: 5b61021490613fd1610b30565b610214906101946120ca56
  says: selector 0x01bea1f7 (_changeSigner) jumps through the owner-check routine, then writes storage slot 0x194
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x2c73e646b3446eee618bff1cc2ec89676f6af739'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-79551eec-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The implementation behind this ERC1967 proxy packs a signer address and a one-byte flag into
    storage slot 0x194 (confirmed by storage read: byte 0 is the flag, bytes 1-20 are the address). One external
    function (selector 0xe5345f54, guarded by an ''OrderId processed'' revert) calls the ecrecover precompile (address
    1) forwarding all available gas, builds an EIP-712 digest, and in the same contiguous code block reads slot
    0x194 and shifts it right by 8 bits to recover the packed signer address, consistent with comparing the recovered
    signer against it. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and
    the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the implementation calls ecrecover with all gas, slot 0x194 holds a code-less signer, owner-gated _changeSigner (0x01bea1f7) can rotate it, name/ERC-721 confirmed on node; INFORMATIONAL PQ-17 fits and it stays a candidate with the comparison-operand question open."
  claims: "b688989290a2f33b40f7bd71d5ef0f0712ca3fbe1c9da3ffd91aa382f73cda68"
related: []
---

## What happens

This NFT contract recovers an ECDSA signature on an order-minting call and reads a stored signer address from the same storage slot. The owner can replace that stored signer through one function. Neither account has moved to real code yet; an EIP-7702 delegation would keep working too.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x569cfa3869e5bfd9f32d10c3c96262333876f8bd#code) calls the ecrecover precompile forwarding all available gas.
- The [same bytecode](https://etherscan.io/address/0x569cfa3869e5bfd9f32d10c3c96262333876f8bd#code) reads and right-shifts storage slot 0x194, which also holds the stored signer address.
- Selector 0x01bea1f7 of [the implementation](https://etherscan.io/address/0x569cfa3869e5bfd9f32d10c3c96262333876f8bd#code), _changeSigner, runs the owner check before writing that slot.

## Reviewer notes

### Mechanism

The implementation behind this ERC1967 proxy packs a signer address and a one-byte flag into storage slot 0x194 (confirmed by storage read: byte 0 is the flag, bytes 1-20 are the address). One external function (selector 0xe5345f54, guarded by an 'OrderId processed' revert) calls the ecrecover precompile (address 1) forwarding all available gas, builds an EIP-712 digest, and in the same contiguous code block reads slot 0x194 and shifts it right by 8 bits to recover the packed signer address, consistent with comparing the recovered signer against it. Selector 0x01bea1f7 (_changeSigner) runs through the same owner-check routine used by transferOwnership before writing a new value into slot 0x194 (shifted left by 8 bits), so the owner can rotate the signer. At the pinned block the stored signer (0x91ca4f4398c2daa16ec295eb0c13d015e905bdaa) and the owner (0x2c73e646b3446eee618bff1cc2ec89676f6af739) are both plain accounts with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the implementation's bytecode.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards GAS (all remaining gas), not a constant.
- Ruled out: an unset signer: slot 0x194 holds a nonzero address at the pinned block.

### Questions

- The link between the stored-signer read and the comparison against the recovered address is read from unverified, optimizer-inlined bytecode (no decompile of this function resolved cleanly); a reader with source or a trace should confirm the comparison operand.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
