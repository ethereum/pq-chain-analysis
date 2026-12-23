---
id: contract-d8493105-rotate-signer-before-migrating
format: 2
title: Account's group key stops counting if its address takes code that never vouches
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key address takes code that never vouches; it can vouch and submit, or install
  a new key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8493105677edeab5166bab335f29c077c15b91b'
  code: bytecode
  code_url: https://etherscan.io/address/0xd8493105677edeab5166bab335f29c077c15b91b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the group key with the account's key setter, in an operation the current key signs, before its address
  takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd8493105677edeab5166bab335f29c077c15b91b'
  has: 6319822f7c14610079
  says: the dispatcher sends selector 0x19822f7c (validateUserOp) to offset 0x79
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xd8493105677edeab5166bab335f29c077c15b91b'
  has: 60015afa15610a7e575f516001600160a01b0316908114
  says: a STATICCALL to the ecrecover precompile (address 1) with all gas, whose returned address is compared with
    EQ to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: frost
  bytecode: '0xd8493105677edeab5166bab335f29c077c15b91b'
  has: 46524f53542d736563703235366b312d5348413235362d76316368616c
  says: the code holds the RFC 9591 challenge tag FROST-secp256k1-SHA256-v1chal
  for:
  - what
- id: signer-slot
  storage: '0xd8493105677edeab5166bab335f29c077c15b91b'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000004a779d01807b1a3f90796d2fa3fffef2f75c41da'
  says: slot 0 holds the signer address 0x4a779d01807b1a3f90796d2fa3fffef2f75c41da
  for:
  - evidence-1
  - what
- id: pubkey
  call: '0xd8493105677edeab5166bab335f29c077c15b91b'
  fn: groupPublicKey()(bytes)
  is: '0x02b285a5aa8819d8a0cbdbf4f67f01bef320ea78369eae6dcdab06f6658ddf8f73'
  says: the stored compressed group public key
  for:
  - what
- id: ep-validate
  call: '0xd8493105677edeab5166bab335f29c077c15b91b'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d8493105677edeab5166bab335f29c077c15b91b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xbd07c551'
  says: validateUserOp from any caller but the EntryPoint reverts with OnlyEntryPoint
  for:
  - evidence-1
  - what
- id: ep-validate-bad
  call: '0xd8493105677edeab5166bab335f29c077c15b91b'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d8493105677edeab5166bab335f29c077c15b91b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: from the EntryPoint, a wrong signature returns 1 (signature failure)
  for:
  - what
- id: ep-exec
  call: '0xd8493105677edeab5166bab335f29c077c15b91b'
  data: '0xb61d27f60000000000000000000000004a779d01807b1a3f90796d2fa3fffef2f75c41da000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4a779d01807b1a3f90796d2fa3fffef2f75c41da'
  reverts_with: '0xbd07c551'
  says: execute called directly by the group key's address reverts with OnlyEntryPoint
  for:
  - action
  - what
- id: set-self
  call: '0xd8493105677edeab5166bab335f29c077c15b91b'
  data: '0xaea2f2bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000210279be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000'
  from: '0xd8493105677edeab5166bab335f29c077c15b91b'
  is: 0x
  says: the key setter 0xaea2f2bb succeeds when the account calls itself with a valid compressed key
  for:
  - action
  - evidence-3
  - justification
- id: set-other
  call: '0xd8493105677edeab5166bab335f29c077c15b91b'
  data: '0xaea2f2bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000210279be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000'
  from: '0x4a779d01807b1a3f90796d2fa3fffef2f75c41da'
  reverts_with: '0x14d4a4e8'
  says: the key setter called by any other address, the group key's included, reverts with OnlySelf
  for:
  - action
  - evidence-3
- id: set-store
  bytecode: '0xd8493105677edeab5166bab335f29c077c15b91b'
  has: 5f80546001600160a01b0319166001600160a01b038316179055
  says: the setter writes the new key's address into slot 0
  for:
  - evidence-3
  - justification
- id: signer-code
  code: '0x4a779d01807b1a3f90796d2fa3fffef2f75c41da'
  is: empty
  says: the group key's address has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x4a779d01807b1a3f90796d2fa3fffef2f75c41da'
  is: 0
  says: the group key's address has sent no transaction
  for:
  - evidence-2
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xd8493105677edeab5166bab335f29c077c15b91b'
  - 0
  is: '1'
  says: the EntryPoint has run one user operation for this account
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched in the transaction
  for:
  - what
- id: ep-open
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  lines:
  - 174
  - 177
  has: ) public nonReentrant {
  says: EntryPoint v0.7 handleOps takes calls from anyone, so the key's own code can submit after vouching
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8493105, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified ERC-4337 v0.7 account: validateUserOp accepts an operation only when a FROST group signature,
    checked through ecrecover, recovers the group key''s address stored in slot 0 (0x4a779d01, no code); a self-only
    setter replaces it in an operation that key signs. PQ-17 INFORMATIONAL, covered, so no unfixed. Correction by
    the reader (the refuter agreed with the author''s no-vouch but noted EntryPoint v0.7 never reads tx.origin):
    EntryPoint v0.7 handleOps takes calls from anyone (EntryPoint.sol 174-177, check ep-open), so the key''s own
    code vouches and submits, as on this lane''s 0xc0db9318; title, justification and What happens reworded.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the ecrecover result compared with the slot-0 group key address (recover, signer-slot), a self-only key setter (set-self, set-other), and EntryPoint v0.7 handleOps open to the key's code (ep-open)"
  claims: "237e8d55bb05542c8bf094205e21c6ebef8661c8f7434b87770cf3061efde6e8"
related: []
---

## What happens

This ERC-4337 account accepts a user operation only when a FROST signature, checked through ecrecover, recovers the address of the group key it stores. If that address takes real code, its code can still vouch and submit the operation itself, since anyone may call the EntryPoint.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xd8493105677edeab5166bab335f29c077c15b91b#code) answers only the EntryPoint and passes when the recovered address equals the stored group key address.
- [The group key's address](https://etherscan.io/address/0x4a779d01807b1a3f90796d2fa3fffef2f75c41da) has no code and has sent no transaction at the block.
- [The key setter](https://etherscan.io/address/0xd8493105677edeab5166bab335f29c077c15b91b#code) installs a new group key when the account calls itself; any other caller is refused.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. The dispatcher sends 0x19822f7c (validateUserOp) to 0x79; it reverts with OnlyEntryPoint (0xbd07c551) unless the caller is EntryPoint v0.7. The routine at 0x6cb takes the userOp signature (65 bytes: two words and a parity byte) and the userOpHash, loads the signer address from slot 0 and the 33-byte compressed group key from slot 1 (groupPublicKey(), selector 0x5b0b6bac), and calls the verifier at 0x95e: it rejects a zero signer, builds the compressed nonce point, computes the RFC 9591 challenge (expand_message_xmd with SHA-256 and the tag FROST-secp256k1-SHA256-v1chal), inverts values mod n through the modexp precompile, and calls ecrecover (STATICCALL to address 1 at 0xa5a); the result is compared with EQ to the slot-0 address. A failure returns 1 (signature failure), not a revert. execute (0xb61d27f6) is EntryPoint-only too. The setter 0xaea2f2bb(bytes) requires msg.sender == address(this) (OnlySelf, 0x14d4a4e8), a 33-byte key with prefix 02 or 03 whose x is on the curve (InvalidPublicKey, 0xa2d0fee8), stores it in slot 1, writes address(keccak(x,y)) into slot 0 (0x4bf-0x4d9) and logs it. So the key can be replaced only through execute, by an operation the current key signs. Offline, keccak of the uncompressed slot-1 key gives 0x4a779d01807b1a3f90796d2fa3fffef2f75c41da, the slot-0 value. The EntryPoint nonce of key 0 is 1, so one operation has been executed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: the only signature check is the ecrecover comparison at 0xa5a-0xa6d; the code makes no other external call in validation besides the precompiles and the prefund to the EntryPoint.
- Ruled out: a direct path: execute from the group key's address reverts with OnlyEntryPoint, and the setter from that address reverts with OnlySelf.
- Ruled out: an unused address: the EntryPoint nonce for this account is 1, so it has run one user operation.
- Ruled out: a break with nobody migrating: no fixed gas is given to ecrecover (the STATICCALL forwards GAS), and no replay exists for this address.
- Ruled out: the holdings: value 0 at the block (ETH and priced tokens); other tokens were not read, so the card makes no claim that it holds nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
